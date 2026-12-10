"""Pair Delphi and FPC class methods using the linked RTTI and VMTs."""

import re
import struct
from collections import Counter, defaultdict, deque
from collections.abc import Iterator
from dataclasses import dataclass
from pathlib import Path

import pefile
from linux_symbols import Image

_ROLES = ("read", "write", "stored")
_NO_INDEX = -(1 << 31)
_TYPE_ALIASES = {"longint": "integer", "longword": "cardinal"}
_CLASS_DECLARATION = re.compile(
    r"^[ \t]*(\w+)[ \t]*=[ \t]*class[ \t]*\([ \t]*(\w+)[ \t]*\)"
    r"[ \t]*//[^\n]*?@size[ \t]+\$([a-f0-9]+)(.*?)^[ \t]*end;",
    re.IGNORECASE | re.MULTILINE | re.DOTALL,
)
_NATIVE_ADDRESS = re.compile(r"@addr[ \t]+\$([a-f0-9]+)", re.IGNORECASE)
_IMPLEMENTATION = re.compile(r"^[ \t]*implementation\b", re.IGNORECASE | re.MULTILINE)


@dataclass(frozen=True)
class _Property:
    name: str
    type_name: str
    index: int | None
    methods: tuple[int, int, int]


@dataclass(frozen=True)
class VirtualOrder:
    label: str
    windows: tuple[tuple[int, int, bool], ...]
    linux: tuple[int, ...]
    linux_owned: frozenset[int]


def bracketed_virtual_slots(layouts, forward, backward):
    """Find one class-owned slot between two independently paired roles."""
    for layout in layouts:
        native = {offset: address for offset, address, _ in layout.windows}
        windows_counts = Counter(native.values())
        linux_counts = Counter(layout.linux)
        positions = {
            address: position
            for position, address in enumerate(layout.linux)
            if address and linux_counts[address] == 1
        }
        for offset, target, inherited in layout.windows:
            if inherited or target in forward or windows_counts[target] != 1:
                continue
            before, after = native.get(offset - 4), native.get(offset + 4)
            if windows_counts[before] != 1 or windows_counts[after] != 1:
                continue
            first = positions.get(forward.get(before))
            last = positions.get(forward.get(after))
            if first is None or last != first + 2:
                continue
            linked = layout.linux[first + 1]
            if (
                linked in backward
                or linked not in layout.linux_owned
                or linux_counts[linked] != 1
            ):
                continue
            yield target, linked, f"{layout.label} neighbors {before:#x}, {after:#x}"


class _WindowsImage:
    def __init__(self, path: Path):
        with pefile.PE(str(path), fast_load=True) as image:
            if (
                image.FILE_HEADER.Machine != 0x14C
                or image.OPTIONAL_HEADER.Magic != 0x10B
            ):
                raise ValueError("expected a 32-bit x86 PE")
            self.base = image.OPTIONAL_HEADER.ImageBase
            self.data = image.get_memory_mapped_image()
            self.code = [
                (
                    self.base + section.VirtualAddress,
                    self.base + section.VirtualAddress + section.SizeOfRawData,
                )
                for section in image.sections
                if section.Characteristics & 0x20000000
            ]

    def read(self, address: int, size: int) -> bytes:
        offset = address - self.base
        if not 0 <= offset <= offset + size <= len(self.data):
            raise ValueError(f"unmapped Windows address 0x{address:08X}")
        return self.data[offset : offset + size]

    def is_code(self, address: int) -> bool:
        return any(start <= address < end for start, end in self.code)


def _read(fmt, read, address):
    return struct.unpack(fmt, read(address, struct.calcsize(fmt)))


def _short_string(read, address):
    length = read(address, 1)[0]
    return read(address + 1, length).decode("latin-1"), address + 1 + length


def _type_name(name):
    folded = name.casefold()
    return _TYPE_ALIASES.get(folded, folded)


def _windows_rtti(image, address):
    if image.read(address, 1) != b"\x07":
        raise ValueError("expected Delphi class RTTI")
    name, data = _short_string(image.read, address + 1)
    vmt, _, total = _read("<IIH", image.read, data)
    unit, props = _short_string(image.read, data + 10)
    return unit, name, vmt, total, props


def _windows_properties(image, vmt, total, address):
    (count,) = _read("<H", image.read, address)
    if count > total:
        raise ValueError("Delphi local property count exceeds the class total")
    props = {}
    address += 2
    for _ in range(count):
        type_ref, getter, setter, stored, index = _read("<IIIIi", image.read, address)
        name, next_address = _short_string(image.read, address + 26)
        (type_info,) = _read("<I", image.read, type_ref)
        type_name, _ = _short_string(image.read, type_info + 1)
        methods = []
        for value in (getter, setter, stored):
            if value >> 24 == 0xFE:
                # TypInfo sign-extends the low word for a VMT reference.
                (offset,) = struct.unpack("<h", (value & 0xFFFF).to_bytes(2, "little"))
                (value,) = _read("<I", image.read, vmt + offset)
            methods.append(value if image.is_code(value) else 0)
        props[name.casefold()] = _Property(
            name,
            _type_name(type_name),
            None if index == _NO_INDEX else index,
            tuple(methods),
        )
        address = next_address
    return props


def _linux_properties(image, vmt, slots):
    type_info = slots[7]
    if not type_info:
        return {}
    records = [
        symbol
        for symbol in image.by_address[type_info]
        if symbol.name.startswith("RTTI_$") and symbol.size
    ]
    if len(records) != 1 or image.read(type_info, 1) != b"\x0f":
        return {}
    _, data = _short_string(image.read, type_info + 1)
    owner, _, total = _read("<IIH", image.read, data)
    _, address = _short_string(image.read, data + 10)
    (count,) = _read("<H", image.read, address)
    if owner != vmt or count > total:
        return {}
    address += 2
    end = type_info + records[0].size
    props = {}
    for _ in range(count):
        type_info, getter, setter, stored, index, _, _, flags = _read(
            "<IIIIiiHB", image.read, address
        )
        name, address = _short_string(image.read, address + 27)
        if address > end:
            raise ValueError("FPC property record exceeds the RTTI extent")
        methods = []
        for role, value in enumerate((getter, setter, stored)):
            mode = (flags >> (2 * role)) & 3
            if mode == 2 and value % 4 == 0 and 48 <= value < (len(slots) - 1) * 4:
                value = slots[value // 4]
            elif mode != 1:
                value = 0
            methods.append(value)
        props[name.casefold()] = _Property(
            name,
            _type_name(image.string_at(type_info + 1)),
            index if flags & 64 else None,
            tuple(methods),
        )
    return props


def _windows_published_methods(image, address):
    if not address:
        return
    (count,) = _read("<H", image.read, address)
    address += 2
    for _ in range(count):
        length, target = _read("<HI", image.read, address)
        name, end = _short_string(image.read, address + 6)
        if end > address + length:
            raise ValueError("Delphi published method name exceeds its record")
        if image.is_code(target):
            yield target, name.casefold()
        address += length


def _linux_method_name(symbol):
    owner, separator, method = symbol.partition("_$__$$_")
    if separator:
        unit, separator, cls = owner.partition("$_$")
        if separator:
            return (unit.casefold(), cls.casefold()), method.split("$", 1)[0].casefold()
    return None


def _windows_slot_name(cls, slot):
    if slot.get("role"):
        return slot["role"].casefold()
    name = slot["name"].casefold()
    for separator in "_.":
        prefix = cls + separator
        if name.startswith(prefix):
            return name[len(prefix) :]
    return ""


def _declared_class_owners(source, win_classes, linux_vmt, modules):
    """Corroborate source ownership against the Windows and Linux class records."""
    by_name = defaultdict(list)
    for cls in win_classes.values():
        by_name[cls["name"].casefold()].append(cls)
    units = {unit.casefold(): unit for unit in modules}
    owners = defaultdict(set)
    for path in sorted(source.rglob("*.pas")):
        unit = units.get(path.stem.casefold())
        if not unit:
            continue
        interface = _IMPLEMENTATION.split(path.read_text(), maxsplit=1)[0]
        for name, parent, size, body in _CLASS_DECLARATION.findall(interface):
            classes = by_name[name.casefold()]
            if len(classes) != 1 or (unit.casefold(), name.casefold()) not in linux_vmt:
                continue
            (cls,) = classes
            native_parent = win_classes.get(cls["parent"])
            if (
                cls["size"] != int(size, 16)
                or not native_parent
                or native_parent["name"].casefold() != parent.casefold()
            ):
                continue
            methods = {
                slot["address"]
                for slot in cls["virtual_methods"] + cls["runtime_methods"]
                if not slot["inherited"]
            }
            if any(int(addr, 16) in methods for addr in _NATIVE_ADDRESS.findall(body)):
                owners[cls["vmt"]].add(unit)
    return {vmt: next(iter(units)) for vmt, units in owners.items() if len(units) == 1}


def _unique_pairs(candidates):
    by_windows = defaultdict(set)
    by_linux = defaultdict(set)
    for windows, linux in candidates:
        by_windows[windows].add(linux)
        by_linux[linux].add(windows)
    return {
        windows: linux
        for windows, linux in candidates
        if len(by_windows[windows]) == len(by_linux[linux]) == 1
    }


def _unique_slot(slots, target):
    if target and slots[12:-1].count(target) == 1:
        return slots.index(target, 12)
    return None


def _bracketed_slot(offset, parent_virtual, parent_slots, pairs):
    before = parent_virtual.get(offset - 4)
    after = parent_virtual.get(offset + 4)
    if before and after:
        first = _unique_slot(parent_slots, pairs.get(before["address"]))
        last = _unique_slot(parent_slots, pairs.get(after["address"]))
        if first is not None and last == first + 2:
            return first + 1
    return None


def _related_slots(win_classes, pairs, known):
    """Carry paired slot roles through ancestry verified in both images."""
    windows_slots = {
        vmt: {row["offset"]: row for row in win_classes[vmt]["virtual_methods"]}
        for vmt in pairs
    }
    relatives = defaultdict(set)
    positions = defaultdict(set)
    pending = deque()
    for vmt, (_, linux_slots, _, _) in pairs.items():
        parent = win_classes[vmt].get("parent")
        if parent in pairs and pairs[parent][0] == linux_slots[2]:
            relatives[parent].add(vmt)
            relatives[vmt].add(parent)
        addresses = [row["address"] for row in windows_slots[vmt].values()]
        for offset, row in windows_slots[vmt].items():
            target = row["address"]
            if target not in known or addresses.count(target) != 1:
                continue
            position = _unique_slot(linux_slots, known[target])
            if position is not None:
                positions[vmt, offset].add(position)
                pending.append((vmt, offset, position))

    while pending:
        vmt, offset, position = pending.popleft()
        for relative in relatives[vmt]:
            if (
                offset not in windows_slots[relative]
                or position >= len(pairs[relative][1]) - 1
            ):
                continue
            supported = positions[relative, offset]
            if position not in supported:
                supported.add(position)
                pending.append((relative, offset, position))

    for vmt, (_, linux_slots, _, _) in pairs.items():
        by_position = defaultdict(set)
        for offset in windows_slots[vmt]:
            for position in positions[vmt, offset]:
                by_position[position].add(offset)
        for offset, row in windows_slots[vmt].items():
            supported = positions[vmt, offset]
            if row["inherited"] or len(supported) != 1:
                continue
            position = next(iter(supported))
            if len(by_position[position]) == 1:
                yield vmt, offset, position, row["address"], linux_slots[position]


def _windows_dynamic_methods(image, cls):
    address = cls["header"]["DynamicTable"]
    if not address:
        return {}
    (count,) = _read("<H", image.read, address)
    if count != len(cls["dynamic_methods"]):
        return {}
    selectors = _read(f"<{count}h", image.read, address + 2)
    targets = _read(f"<{count}I", image.read, address + 2 + count * 2)
    if list(targets) != cls["dynamic_methods"]:
        return {}
    # Delphi allocates dynamic selectors down from -1. VCL message IDs also
    # occupy the table, including CM_* and CN_* in the unsigned 0xB000 range.
    return {
        selector: target
        for selector, target in zip(selectors, targets, strict=True)
        if -0x1000 < selector < 0
    }


def _dynamic_pairs(image, snapshot, win_classes, pairs, linux_names):
    """Use named Delphi dynamic roles to identify FPC virtual overrides."""
    fn_names = {row["ea"]: row["name"].casefold() for row in snapshot["functions"]}
    uses = Counter(
        target for cls in win_classes.values() for target in cls["dynamic_methods"]
    )
    tables = {}
    roles = {}
    for vmt, (_, slots, identity, label) in pairs.items():
        try:
            table = _windows_dynamic_methods(image, win_classes[vmt])
        except ValueError:
            continue
        tables[vmt] = table
        prefix = r"(?:^|_)" + re.escape(identity[1]) + r"[_.](\w+)$"
        for selector, target in table.items():
            match = re.search(prefix, fn_names.get(target, ""))
            if uses[target] != 1 or not match:
                continue
            method = match[1]
            possible = (
                linux_names[identity].get(method, set()).intersection(slots[12:-1])
            )
            if len(possible) != 1:
                continue
            other = next(iter(possible))
            position = _unique_slot(slots, other)
            if position is not None:
                roles[vmt, selector] = method, position
                yield (
                    target,
                    other,
                    f"{label}.{method} dynamic role ({selector}, {position * 4:#x})",
                )

    for vmt, table in tables.items():
        _, slots, identity, label = pairs[vmt]
        parent = win_classes[vmt].get("parent")
        if parent not in pairs or pairs[parent][0] != slots[2]:
            continue
        parent_slots = pairs[parent][1]
        for selector, target in table.items():
            if uses[target] != 1 or (vmt, selector) in roles:
                continue
            ancestor = parent
            while True:
                role = roles.get((ancestor, selector))
                if role:
                    break
                previous = win_classes[ancestor].get("parent")
                if previous not in pairs or pairs[previous][0] != pairs[ancestor][1][2]:
                    break
                ancestor = previous
            if not role:
                continue
            method, position = role
            if position >= min(len(slots), len(parent_slots)) - 1:
                continue
            other = slots[position]
            if (
                other != parent_slots[position]
                and _unique_slot(slots, other) == position
                and other in linux_names[identity].get(method, ())
            ):
                yield (
                    target,
                    other,
                    f"{label} overrides paired dynamic role {method} ({selector}, {position * 4:#x})",
                )


def iter_class_methods(
    windows: Path,
    linux: Image,
    ownership: dict,
    snapshot: dict,
    *,
    source: Path | None = None,
    virtual_orders: list[VirtualOrder] | None = None,
) -> Iterator[tuple[int, int, str]]:
    """Yield uniquely paired Windows and Linux VAs with their class evidence.

    The ownership catalog supplies detached Delphi RTTI and class unit names.
    Pass the coverage snapshot from the native index as `snapshot`.
    When `source` is set, class declarations can establish unit ownership
    after their layout and methods agree with the Windows native metadata.
    """
    image = _WindowsImage(windows)
    win_classes = {row["vmt"]: row for row in snapshot["classes"]}
    win_owners = {
        int(row["vmt_header_va"], 16) + 76: row["unit"] for row in ownership["classes"]
    }
    win_rtti = defaultdict(set)
    for address in {
        int(row["typeinfo_va"], 16)
        for row in ownership["types"]
        if row["kind"] == "Class"
    } | {
        row["header"]["TypeInfo"]
        for row in win_classes.values()
        if row["header"]["TypeInfo"]
    }:
        try:
            unit, name, vmt, count, props = _windows_rtti(image, address)
        except ValueError:
            continue
        if vmt in win_classes and win_classes[vmt]["name"] == name:
            win_rtti[vmt].add((unit, count, props))

    linux_vmt = defaultdict(set)
    linux_names = defaultdict(lambda: defaultdict(set))
    for symbol in linux.symbols:
        if symbol.name.startswith("VMT_$") and "_$$_" in symbol.name:
            unit, cls = symbol.name[5:].split("_$$_", 1)
            linux_vmt[unit.casefold(), cls.casefold()].add(symbol)
        if symbol.kind == "STT_FUNC":
            identity = _linux_method_name(symbol.name)
            if identity:
                owner, method = identity
                linux_names[owner][method].add(symbol.address)

    source_owners = (
        _declared_class_owners(source, win_classes, linux_vmt, ownership["modules"])
        if source is not None
        else {}
    )
    pairs = {}
    candidates = {}
    for vmt, cls in win_classes.items():
        name = cls["name"]
        rtti = win_rtti.get(vmt, ())
        if len(rtti) > 1:
            continue
        unit = win_owners.get(vmt)
        if rtti:
            rtti_unit, count, address = next(iter(rtti))
            if unit and unit.casefold() != rtti_unit.casefold():
                continue
            unit = rtti_unit
        elif not unit:
            unit = source_owners.get(vmt)
        if not unit:
            continue
        identity = unit.casefold(), name.casefold()
        exported = linux_vmt.get(identity, ())
        if len(exported) != 1:
            continue
        sibling = next(iter(exported))
        try:
            slots = linux.slots(sibling)
            if len(slots) < 14 or linux.string_at(slots[3]).casefold() != identity[1]:
                continue
        except ValueError:
            continue
        label = f"{unit}.{name}"
        pairs[vmt] = sibling.address, slots, identity, label
        if rtti:
            try:
                win_props = _windows_properties(image, vmt, count, address)
                lin_props = _linux_properties(linux, sibling.address, slots)
            except ValueError:
                win_props, lin_props = {}, {}
            for prop, win in win_props.items():
                other = lin_props.get(prop)
                if not other or (win.type_name, win.index) != (
                    other.type_name,
                    other.index,
                ):
                    continue
                for role, win_target, lin_target in zip(
                    _ROLES, win.methods, other.methods
                ):
                    if (
                        win_target
                        and lin_target
                        and any(
                            sym.kind == "STT_FUNC"
                            for sym in linux.by_address.get(lin_target, ())
                        )
                    ):
                        candidates.setdefault(
                            (win_target, lin_target),
                            f"{label}.{win.name} {role} property",
                        )

        names = linux_names[identity]
        if virtual_orders is not None:
            virtual_orders.append(
                VirtualOrder(
                    label,
                    tuple(
                        (slot["offset"], slot["address"], slot["inherited"])
                        for slot in cls["virtual_methods"]
                    ),
                    tuple(slots[12:-1]),
                    frozenset().union(*names.values()),
                )
            )
        try:
            for win_target, method in _windows_published_methods(
                image, cls["header"]["MethodTable"]
            ):
                lin_targets = names.get(method, ())
                if len(lin_targets) == 1:
                    candidates.setdefault(
                        (win_target, next(iter(lin_targets))),
                        f"{label}.{method} published method",
                    )
        except ValueError:
            pass
        for slot in cls["virtual_methods"] + cls["runtime_methods"]:
            if slot["inherited"]:
                continue
            method = _windows_slot_name(identity[1], slot)
            lin_targets = names.get(method, set()).intersection(slots[12:-1])
            if len(lin_targets) == 1:
                candidates.setdefault(
                    (slot["address"], next(iter(lin_targets))),
                    f"{label}.{method} named VMT method",
                )

    # An anchored parent VMT method fixes the role of the inherited slot in
    # each executable independently, even if the compilers order slots differently.
    while True:
        previous = _unique_pairs(candidates)
        added = {}
        for vmt, (_, slots, identity, label) in pairs.items():
            cls = win_classes[vmt]
            parent = cls.get("parent")
            parent_pair = pairs.get(parent)
            if not parent_pair or parent_pair[0] != slots[2]:
                continue
            _, parent_slots, parent_identity, _ = parent_pair
            parent_virtual = {
                slot["offset"]: slot for slot in win_classes[parent]["virtual_methods"]
            }
            parent_addresses = [slot["address"] for slot in parent_virtual.values()]
            child_names = linux_names[identity]
            own_methods = set().union(*child_names.values())
            for slot in cls["virtual_methods"]:
                win_target = slot["address"]
                if slot["inherited"] or win_target in previous:
                    continue
                parent_slot = parent_virtual.get(slot["offset"])
                if (
                    not parent_slot
                    or parent_addresses.count(parent_slot["address"]) != 1
                ):
                    continue
                lin_parent_target = previous.get(parent_slot["address"])
                position = _unique_slot(parent_slots, lin_parent_target)
                targets = own_methods
                if position is None:
                    # FPC can replace an empty base implementation by a shared
                    # VMT stub. Require the subclass name and both adjacent roles.
                    method = _windows_slot_name(parent_identity[1], parent_slot)
                    if len(linux_names[parent_identity].get(method, ())) != 1:
                        continue
                    targets = child_names.get(method, ())
                    position = _bracketed_slot(
                        slot["offset"], parent_virtual, parent_slots, previous
                    )
                if position is None or position >= len(slots) - 1:
                    continue
                lin_target = slots[position]
                key = win_target, lin_target
                if (
                    key not in candidates
                    and lin_target != parent_slots[position]
                    and lin_target in targets
                ):
                    added[key] = (
                        f"{label} overrides paired parent slot ({slot['offset']:#x}, {position * 4:#x})"
                    )
        if not added:
            break
        candidates.update(added)

    known = _unique_pairs(candidates)
    known_linux = set(known.values())
    # A known override can identify an otherwise shared abstract or empty
    # slot in the base VMT and its other descendants.
    for vmt, offset, position, win_target, lin_target in _related_slots(
        win_classes, pairs, known
    ):
        if win_target in known or lin_target in known_linux:
            continue
        _, _, identity, label = pairs[vmt]
        if any(lin_target in targets for targets in linux_names[identity].values()):
            candidates.setdefault(
                (win_target, lin_target),
                f"{label} overrides paired hierarchy slot ({offset:#x}, {position * 4:#x})",
            )

    for win_target, lin_target, evidence in _dynamic_pairs(
        image, snapshot, win_classes, pairs, linux_names
    ):
        candidates.setdefault((win_target, lin_target), evidence)

    for win_target, lin_target in sorted(_unique_pairs(candidates).items()):
        yield win_target, lin_target, candidates[win_target, lin_target]
