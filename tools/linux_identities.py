"""Find cross-build procedure identities using registrations, declarations and native references."""

import argparse
import csv
import json
import re
import zlib
from collections import Counter, defaultdict
from functools import cache
from itertools import pairwise
from pathlib import Path

import capstone
import pefile
from linux_class_methods import bracketed_virtual_slots, iter_class_methods
from linux_symbols import Image
from script_callbacks import audit

UNIT = re.compile(r"^([^$]+?)(?:\$_\$|_\$\$_)")
ROUTINE = re.compile(r"@(routine|nested|end)\s+\$([a-fA-F0-9]+)(?:[ \t]+([\w.]+))?")
DEFINITION = re.compile(
    r"\s*\}\s*(?:(?://[^\n]*|\{[^}]*\})\s*)*(?:class\s+)?(function|procedure|constructor|destructor)\s+"
    r"(\w+(?:\.\w+)?)\s*(?:\(([^()]*)\))?\s*(?::\s*(\w+))?\s*;",
    re.IGNORECASE,
)
FPC_TYPE_NAMES = {
    "INTEGER": "LONGINT",
    "CARDINAL": "LONGWORD",
    "TAFFINEVECTOR": "TVECTOR3F",
    "TVECTOR": "TVECTOR4F",
}
ADDRESS = re.compile(r"\b0x[0-9a-f]{6,8}\b")
TEXT = re.compile(rb"[\x20-\x7e]{5,256}")


def overload_suffixes(declaration):
    """Encode the parameter and result types present in an FPC procedure export."""
    kind, name, parameters, result = declaration.groups()
    types = []
    for group in parameters.split(";") if parameters else ():
        group = re.sub(r"^\s*(?:const|var|out)\s+", "", group, flags=re.I).strip()
        names, colon, type_name = group.partition(":")
        if not re.fullmatch(r"\w+(?:\s*,\s*\w+)*", names.strip()):
            return ()
        type_name = type_name.strip().upper() if colon else "FORMAL"
        if not re.fullmatch(r"\w+", type_name, re.ASCII):
            return ()
        types.extend([FPC_TYPE_NAMES.get(type_name, type_name)] * len(names.split(",")))
    if kind.casefold() == "constructor":
        result = name.partition(".")[0]
    result = (result or "").upper()
    if not result.isascii():
        return ()
    result = "$$" + FPC_TYPE_NAMES.get(result, result) if result else ""
    checksum = zlib.crc32(("".join(types) + result).encode("ascii"))
    return "".join("$" + t for t in types) + result, f"$CRC{checksum:08X}"


def code_operands(decoder, code, address, mnemonic, targets, relocations):
    """Find exact procedure operands, with HIGHLOW provenance for PE."""
    ins = next(decoder.disasm(code, address, count=1))
    if mnemonic in ("mov", "push"):
        size, offset = ins.imm_size, ins.imm_offset
        values = (
            operand.imm
            for operand in ins.operands
            if operand.type == capstone.x86_const.X86_OP_IMM
        )
    else:
        size, offset = ins.disp_size, ins.disp_offset
        values = (
            operand.mem.disp
            for operand in ins.operands
            if operand.type == capstone.x86_const.X86_OP_MEM
            and not (operand.mem.segment or operand.mem.base or operand.mem.index)
        )
    if size == 4 and (relocations is None or address + offset in relocations):
        yield from (target for target in values if target in targets)


def native_evidence(ranges, read, valid_address, *, relocations=None):
    """Index direct calls, procedure operands and compiler string literals."""
    decoder = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_32)
    detail = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_32)
    detail.detail = True
    calls = defaultdict(set)
    callers = defaultdict(set)
    sequences = defaultdict(list)
    strings = defaultdict(set)
    references = defaultdict(list)

    @cache
    def literal(address):
        # Both compilers place a signed reference count and byte length before
        # an immutable AnsiString payload. Reject pointers to instruction text.
        if not valid_address(address - 8):
            return None
        try:
            prefix = read(address - 8, 8)
            if prefix[:4] != b"\xff" * 4:
                return None
            size = int.from_bytes(prefix[4:], "little")
            if not 5 <= size <= 256:
                return None
            data = read(address, size + 1)
        except ValueError:
            return None
        if data.endswith(b"\0") and TEXT.fullmatch(data[:-1]):
            return data[:-1].decode("ascii")
        return None

    for address, chunks in ranges.items():
        for start, end in chunks:
            code = read(start, end - start)
            for site, size, mnemonic, operands in decoder.disasm_lite(code, start):
                if mnemonic == "call" and operands.startswith("0x"):
                    target = int(operands, 16)
                    if target in ranges:
                        calls[address].add(target)
                        callers[target].add(address)
                        sequences[address].append(target)
                elif mnemonic in ("mov", "push", "lea"):
                    targets = set()
                    for match in ADDRESS.finditer(operands):
                        target = int(match[0], 16)
                        if target in ranges:
                            targets.add(target)
                        value = literal(target)
                        if value:
                            strings[address].add(value)
                    if targets:
                        offset = site - start
                        references[address].extend(
                            code_operands(
                                detail,
                                code[offset : offset + size],
                                site,
                                mnemonic,
                                targets,
                                relocations,
                            )
                        )
    return calls, callers, strings, sequences, references


def select_unique(edges):
    """Keep only one-to-one pairs in this evidence class."""
    forward = defaultdict(set)
    backward = defaultdict(set)
    for win, lin, _ in edges:
        forward[win].add(lin)
        backward[lin].add(win)
    return {
        (win, lin): why
        for win, lin, why in edges
        if len(forward[win]) == len(backward[lin]) == 1
    }


def corroborating_calls(windows, linux, forward, backward):
    """Find a single unmatched target within a paired caller's direct calls."""
    windows_targets, linux_targets = set(windows), set(linux)
    common = {
        address for address in windows_targets if forward.get(address) in linux_targets
    }
    if len(common) < 2:
        return

    windows_unmatched = windows_targets - forward.keys()
    linux_unmatched = linux_targets - backward.keys()
    if (
        len(windows_unmatched) == len(linux_unmatched) == 1
        and len(windows_targets) == len(linux_targets) == len(common) + 1
    ):
        yield (
            next(iter(windows_unmatched)),
            next(iter(linux_unmatched)),
            "isolated call",
        )

    windows_counts, linux_counts = Counter(windows), Counter(linux)
    windows_positions = {
        address: index
        for index, address in enumerate(windows)
        if address in common
        and windows_counts[address] == linux_counts[forward[address]] == 1
    }
    linux_positions = {
        backward[address]: index
        for index, address in enumerate(linux)
        if backward.get(address) in windows_positions
    }
    for first, last in pairwise(windows_positions):
        w_low, w_high = windows_positions[first], windows_positions[last]
        l_low, l_high = linux_positions[first], linux_positions[last]
        if not (1 < w_high - w_low <= 12 and 1 < l_high - l_low <= 12):
            continue
        w_gap, l_gap = set(windows[w_low + 1 : w_high]), set(linux[l_low + 1 : l_high])
        if len(w_gap) == len(l_gap) == 1:
            w_target, l_target = next(iter(w_gap)), next(iter(l_gap))
            if w_target not in forward and l_target not in backward:
                yield w_target, l_target, "bounded call"


def unambiguous_best(scores):
    """Require a lead over the next candidate at both endpoints."""
    forward, backward = defaultdict(list), defaultdict(list)
    for (win, lin), score in scores.items():
        forward[win].append(score)
        backward[lin].append(score)
    for candidates in (forward, backward):
        for values in candidates.values():
            values.append(0)
            values.sort(reverse=True)
    return {
        (win, lin)
        for (win, lin), score in scores.items()
        if score >= max(forward[win][1], backward[lin][1]) + 2
    }


def compare(root, linux_path, holdout, holdout_fold=0):
    inventory = json.loads((root / "reference/native_ranges.json").read_text())
    index = {int(a): r for a, r in inventory["ranges"].items()}
    ownership = json.loads((root / "reference/unit_ownership.json").read_text())
    windows = {
        a: [(c["start"], c["end"]) for c in r["chunks"]] for a, r in index.items()
    }
    units = {name.upper() for name in ownership["unit_categories"]}
    pe = pefile.PE(str(root / "game/cossacks.exe"), fast_load=True)
    base = pe.OPTIONAL_HEADER.ImageBase
    mapped = pe.get_memory_mapped_image()
    pe.parse_data_directories(
        directories=[pefile.DIRECTORY_ENTRY["IMAGE_DIRECTORY_ENTRY_BASERELOC"]]
    )
    relocations = {
        base + row.rva
        for block in getattr(pe, "DIRECTORY_ENTRY_BASERELOC", ())
        for row in block.entries
        if row.type == pefile.RELOCATION_TYPE["IMAGE_REL_BASED_HIGHLOW"]
    }
    pe.close()
    with linux_path.open("rb") as f:
        image = Image(f)
    symbols = defaultdict(list)
    by_name = defaultdict(set)
    by_marker = defaultdict(set)
    scoped_names = defaultdict(set)
    linux = {}
    for symbol in image.symbols:
        unit = UNIT.match(symbol.name)
        if symbol.kind != "STT_FUNC" or not unit or unit[1] not in units:
            continue
        symbols[symbol.address].append(symbol)
        if symbol.size:
            linux[symbol.address] = [(symbol.address, symbol.address + symbol.size)]
        name = re.split(r"\(|:| \[signature", symbol.display, maxsplit=1)[0].upper()
        module, _, routine = name.partition(".")
        by_name[module, routine].add(symbol.address)
        by_marker[module, routine.replace(".", "_")].add(symbol.address)
        scope, separator, procedure = symbol.name.rpartition("_$$_")
        if separator:
            scoped_names[scope, procedure.split("$", 1)[0].upper()].add(symbol.address)

    names = []
    nested_methods = []
    win_units = {}
    for path in (root / "source").rglob("*.pas"):
        unit = path.stem.upper()
        if unit not in units:
            continue
        source = path.read_text()
        parent = None
        for marker in ROUTINE.finditer(source):
            kind, hex_address, label = marker.groups()
            if kind == "end":
                parent = None
                continue
            address = int(hex_address, 16)
            win_units[address] = unit
            if kind == "nested":
                if parent is not None and label:
                    nested_methods.append((parent, address, label.upper()))
                continue
            parent = address
            if address not in windows:
                continue
            declaration = DEFINITION.match(source, marker.end())
            if declaration:
                name = declaration[2].upper()
                candidates = by_name.get((unit, name), ())
            elif label:
                name = label.upper()
                candidates = by_marker.get((unit, name), ())
            else:
                continue
            reason = "declared unit and procedure name"
            if len(candidates) > 1 and declaration:
                method = name.rsplit(".", 1)[-1].upper()
                signatures = {method + suffix for suffix in overload_suffixes(declaration)}
                candidates = {
                    target for target in candidates
                    if any(
                        s.name.rpartition("_$$_")[2].upper() in signatures
                        for s in symbols[target]
                    )
                }
                reason = "declared unit, overload name and signature"
            if len(candidates) == 1:
                names.append((address, next(iter(candidates)), reason))
    pairs, _, _ = audit(root, linux_path)
    sites = [
        (
            p.windows.target.address,
            p.linux.target.address,
            "registration " + p.windows.public_name,
        )
        for p in pairs
        if p.windows and p.linux and p.windows.signature == p.linux.signature
    ]
    # Registrar arguments and RTTI property roles take precedence over inferred Pascal names.
    anchors = select_unique(sites)
    virtual_orders = []
    classes = iter_class_methods(
        root / "game/cossacks.exe",
        image,
        ownership,
        inventory["snapshot"],
        source=root / "source",
        virtual_orders=virtual_orders,
    )

    def add_anchors(tier):
        anchored_win = {w for w, _ in anchors}
        anchored_lin = {l for _, l in anchors}
        for (w, l), reason in select_unique(tier).items():
            if (
                w in windows
                and l in linux
                and w not in anchored_win
                and l not in anchored_lin
            ):
                anchors[w, l] = reason

    add_anchors([(w, l, "class metadata: " + why) for w, l, why in classes])
    add_anchors(names)

    def is_withheld(address):
        return holdout and (address // 4) % 7 == holdout_fold

    parents = {w: l for w, l in anchors if not is_withheld(w)}
    nested = []
    for parent, address, label in nested_methods:
        if parent not in parents:
            continue
        for symbol in symbols[parents[parent]]:
            # A local export includes the enclosing FPC procedure's full signature.
            scope, separator, procedure = symbol.name.rpartition("_$$_")
            if separator:
                join = "" if scope.endswith("_$_") else "$_$"
                for target in scoped_names.get((scope + join + procedure, label), ()):
                    nested.append((address, target, "declared enclosing procedure and nested name"))
    add_anchors(nested)
    verified = {(w, l) for w, l in anchors if is_withheld(w)}
    used = {w: l for w, l in anchors if (w, l) not in verified}
    inverse = {l: w for w, l in used.items()}

    def win_read(address, size):
        return mapped[address - base : address - base + size]

    wc, wi, ws, wseq, wr = native_evidence(
        windows,
        win_read,
        lambda a: base <= a < base + len(mapped),
        relocations=relocations,
    )
    lc, li, ls, lseq, lr = native_evidence(
        linux,
        image.read,
        lambda a: any(v <= a < v + len(data) for v, data in image.segments),
    )
    suggestions = defaultdict(lambda: defaultdict(set))
    lin_units = {
        l: {UNIT.match(s.name)[1] for s in group} for l, group in symbols.items()
    }

    def vote(w, l, clue):
        if (
            w not in used
            and l not in inverse
            and (w not in win_units or win_units[w] in lin_units[l])
        ):
            suggestions[w][l].add(clue)

    for w, l in used.items():
        for role, wins, lins in (("callee", wi[w], li[l]), ("caller", wc[w], lc[l])):
            if len(wins) * len(lins) <= 256:
                for x in wins:
                    for y in lins:
                        vote(x, y, (role, w))
        for x, y, kind in corroborating_calls(wseq[w], lseq[l], used, inverse):
            vote(x, y, (kind, w))
    wstrings, lstrings = defaultdict(set), defaultdict(set)
    for addr, values in ws.items():
        for value in values:
            wstrings[value].add(addr)
    for addr, values in ls.items():
        for value in values:
            lstrings[value].add(addr)
    for value in wstrings.keys() & lstrings.keys():
        if len(wstrings[value]) == len(lstrings[value]) == 1:
            vote(
                next(iter(wstrings[value])),
                next(iter(lstrings[value])),
                ("literal", value),
            )

    # FPC can link methods that DCC32 discarded. Only compare equal-length
    # spans bounded by the same two known procedures in the same Linux unit.
    win_order, lin_order = sorted(windows), sorted(linux)
    wi_pos = {address: i for i, address in enumerate(win_order)}
    li_pos = {address: i for i, address in enumerate(lin_order)}
    anchors_in_order = sorted(used)
    for first, last in pairwise(anchors_in_order):
        lo, hi = wi_pos[first], wi_pos[last]
        l_lo, l_hi = li_pos[used[first]], li_pos[used[last]]
        if not 1 < hi - lo <= 32 or hi - lo != l_hi - l_lo:
            continue
        owner = lin_units[used[first]]
        if len(owner) != 1 or any(
            lin_units[a] != owner for a in lin_order[l_lo : l_hi + 1]
        ):
            continue
        for offset in range(1, hi - lo):
            vote(
                win_order[lo + offset],
                lin_order[l_lo + offset],
                ("order", f"{hex(first)}..{hex(last)}"),
            )
    # Require uniqueness from both directions. Keep inferred links out of the
    # anchor pool: a mistaken choice must not generate downstream matches.
    ranked = {}
    for w, options in suggestions.items():
        for l, clues in options.items():
            bounded = {anchor for kind, anchor in clues if kind == "bounded call"}
            score = sum(
                3
                if kind == "order"
                else 2
                if kind in ("literal", "bounded call")
                else 1
                for kind, anchor in clues
                if kind != "isolated call" or anchor not in bounded
            )
            ranked[w, l] = score
    proposed = {}
    for w, l in unambiguous_best(ranked):
        clues = suggestions[w][l]
        independent = {
            anchor for kind, anchor in clues if kind not in ("order", "literal")
        }
        non_call = sum(kind in ("order", "literal") for kind, _ in clues)
        if len(independent) + non_call < 2 or ranked[w, l] < 3:
            continue
        detail = ", ".join(
            f"{k} {hex(v) if isinstance(v, int) else v}" for k, v in sorted(clues)
        )
        proposed[w, l] = detail

    # Serializers often share every key individually with other routines.
    # Their whole key set can still identify one routine on each side.
    used_win = used.keys() | {w for w, _ in proposed}
    used_lin = inverse.keys() | {l for _, l in proposed}
    literal_groups = {}
    for w, values in ws.items():
        if w in used_win or len(values) < 3:
            continue
        targets = Counter(
            l
            for value in values
            for l in lstrings[value]
            if l not in used_lin
            and (w not in win_units or win_units[w] in lin_units[l])
        )
        called = {used[a] for a in wc[w] if a in used}
        calling = {used[a] for a in wi[w] if a in used}
        for l, count in targets.items():
            if count < 3:
                continue
            shared_callees, shared_callers = called & lc[l], calling & li[l]
            shared_calls = shared_callees | shared_callers
            if not shared_callees or len(shared_calls) < 2:
                continue
            common = values & ls[l]
            if len(set.intersection(*(wstrings[s] for s in common))) != 1:
                continue
            if len(set.intersection(*(lstrings[s] for s in common))) != 1:
                continue
            literal_groups[w, l] = count, shared_calls
    for w, l in unambiguous_best(
        {pair: n + len(calls) for pair, (n, calls) in literal_groups.items()}
    ):
        count, calls = literal_groups[w, l]
        sites = ", ".join(hex(inverse[addr]) for addr in sorted(calls))
        proposed[w, l] = (
            f"unique set of {count} shared literals with paired call edges {sites}"
        )

    occupied_win = used.keys() | {w for w, _ in proposed}
    occupied_lin = inverse.keys() | {l for _, l in proposed}
    order_clues = defaultdict(set)

    def order_vote(w, l, kind, witness):
        if (
            w in windows
            and l in linux
            and w not in occupied_win
            and l not in occupied_lin
            and (w not in win_units or win_units[w] in lin_units[l])
        ):
            order_clues[w, l].add((kind, witness))

    for w, l, witness in bracketed_virtual_slots(virtual_orders, used, inverse):
        order_vote(w, l, "VMT bracket", witness)
    for first, last in pairwise(anchors_in_order):
        lo, hi = wi_pos[first], wi_pos[last]
        l_lo, l_hi = li_pos[used[first]], li_pos[used[last]]
        w_gap, l_gap = hi - lo - 1, l_hi - l_lo - 1
        if not (
            1 <= w_gap <= 12
            and 1 <= l_gap <= 16
            and 0 < abs(w_gap - l_gap) <= 4
        ):
            continue
        owner = lin_units[used[first]]
        middle = lin_order[l_lo + 1 : l_hi]
        if len(owner) != 1 or lin_units[used[last]] != owner or any(
            l in inverse or lin_units[l] != owner for l in middle
        ):
            continue
        for w in win_order[lo + 1 : hi]:
            for l in middle:
                order_vote(w, l, "unequal order bracket", (first, last))

    order_scores = {}
    order_context = {}
    for (w, l), clues in order_clues.items():
        outgoing = {a for a in wc[w] if used.get(a) in lc[l]}
        incoming = {a for a in wi[w] if used.get(a) in li[l]}
        literal = {
            value
            for value in ws[w] & ls[l]
            if len(wstrings[value]) == len(lstrings[value]) == 1
        }
        calls = outgoing | incoming
        own_slot = any(kind == "VMT bracket" for kind, _ in clues)
        win_sequence = [used[a] for a in wseq[w] if a in used]
        lin_sequence = [a for a in lseq[l] if a in inverse]
        same_calls = (
            len(outgoing) >= 2
            and (incoming or len(outgoing) >= 3)
            and win_sequence == lin_sequence
        )
        if not ((own_slot and (literal or calls)) or (literal and calls) or same_calls):
            continue
        order_scores[w, l] = (
            4 * len(literal) + 2 * len(outgoing) + len(incoming) + 3 * own_slot
        )
        order_context[w, l] = calls, literal

    winners = unambiguous_best(order_scores)
    by_bracket = defaultdict(list)
    for pair in winners:
        for kind, witness in order_clues[pair]:
            if kind == "unequal order bracket":
                by_bracket[witness].append(pair)
    crossed = set()
    for group in by_bracket.values():
        for i, (w1, l1) in enumerate(group):
            for w2, l2 in group[i + 1 :]:
                if (w1 < w2) != (l1 < l2):
                    crossed.update(((w1, l1), (w2, l2)))
    for w, l in winners - crossed:
        calls, literal = order_context[w, l]
        descriptions = []
        for kind, witness in sorted(order_clues[w, l]):
            if kind == "unequal order bracket":
                first, last = witness
                witness = f"{first:#x}..{last:#x}"
            descriptions.append(f"{kind} {witness}")
        descriptions.extend(f"paired call {a:#x}" for a in sorted(calls))
        descriptions.extend(f"unique literal {value}" for value in sorted(literal))
        proposed[w, l] = ", ".join(descriptions)

    occupied_win.update(w for w, _ in proposed)
    occupied_lin.update(l for _, l in proposed)
    # Event handlers can appear as code/data method pointers without direct calls.
    code_clues = defaultdict(set)
    for w, l in used.items():
        windows_refs, linux_refs = wr.get(w, ()), lr.get(l, ())
        if len(windows_refs) == len(linux_refs) == 1:
            potential = [(windows_refs[0], linux_refs[0], "sole code pointer")]
        else:
            potential = [
                (x, y, kind.replace("call", "code pointer"))
                for x, y, kind in corroborating_calls(
                    windows_refs, linux_refs, used, inverse
                )
            ]
        for x, y, clue in potential:
            if (
                x not in occupied_win
                and y not in occupied_lin
                and (x not in win_units or win_units[x] in lin_units[y])
            ):
                code_clues[x, y].add((w, clue))
    code_scores = {}
    code_details = {}
    for (w, l), clues in code_clues.items():
        owners = {addr for addr, _ in clues}
        outgoing = {a for a in wc[w] if used.get(a) in lc[l]}
        incoming = {a for a in wi[w] if used.get(a) in li[l]} - owners
        unique_literals = {
            value
            for value in ws[w] & ls[l]
            if len(wstrings[value]) == len(lstrings[value]) == 1
        }
        if len(owners) < 2 and not (outgoing or incoming or unique_literals):
            continue
        code_scores[w, l] = (
            2 * len(owners)
            + 2 * len(outgoing)
            + len(incoming)
            + 4 * len(unique_literals)
        )
        code_details[w, l] = (
            [f"{clue} in {addr:#x}" for addr, clue in sorted(clues)]
            + [f"paired call {a:#x}" for a in sorted(incoming | outgoing)]
            + [f"unique literal {value}" for value in sorted(unique_literals)]
        )
    for pair in unambiguous_best(code_scores):
        proposed[pair] = ", ".join(code_details[pair])
    return anchors, proposed, verified, symbols, index


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--root", type=Path, default=Path(__file__).resolve().parents[1]
    )
    parser.add_argument("--linux", type=Path, help="override game/linux/cossacks")
    parser.add_argument(
        "--output", type=Path, help="write address pairs, ELF names and evidence as TSV"
    )
    parser.add_argument(
        "--holdout",
        action="store_true",
        help="withhold one seventh of known pairs to check inference",
    )
    parser.add_argument(
        "--holdout-fold",
        type=int,
        choices=range(7),
        help="select which seventh of known pairs to withhold",
    )
    args = parser.parse_args()
    anchors, proposals, held, symbols, index = compare(
        args.root,
        args.linux or args.root / "game/linux/cossacks",
        args.holdout or args.holdout_fold is not None,
        args.holdout_fold or 0,
    )
    print(
        f"{len(anchors):,} anchored Windows/Linux pairs; {len(proposals):,} inferred pairs"
    )
    print(
        ", ".join(
            f"{k}: {v:,}"
            for k, v in Counter(
                why.split()[0] for why in anchors.values()
            ).most_common()
        )
    )
    if held:
        expected = dict(held)
        reverse = {l: w for w, l in held}
        contradictions = {
            (w, l)
            for w, l in proposals
            if (w in expected and expected[w] != l)
            or (l in reverse and reverse[l] != w)
        }
        print(
            f"Recovered {len(proposals.keys() & held)}/{len(held)} withheld anchors; "
            f"{len(contradictions)} contradictory Windows or Linux endpoints"
        )
    if args.output:
        with args.output.open("w", newline="") as out:
            writer = csv.writer(out, delimiter="\t")
            writer.writerow(
                (
                    "windows_va",
                    "linux_va",
                    "windows_name",
                    "linux_symbol",
                    "basis",
                    "evidence",
                )
            )
            for table, kind in ((anchors, "anchor"), (proposals, "candidate")):
                for (w, l), why in sorted(table.items()):
                    for sym in symbols.get(l, ()):
                        writer.writerow(
                            (
                                f"0x{w:08X}",
                                f"0x{l:08X}",
                                index[w]["name"],
                                sym.name,
                                kind,
                                why,
                            )
                        )


if __name__ == "__main__":
    main()
