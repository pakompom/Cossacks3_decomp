"""Stage the shared Pascal tree and publish the unit objects that FPC finishes."""
import json
import os
import re
import shutil
import subprocess
import sys
import time
from collections import defaultdict
from pathlib import Path


def stamp(path):
    try:
        st = path.stat()
    except FileNotFoundError:
        return []
    return [st.st_ino, st.st_size, st.st_mtime_ns, st.st_ctime_ns]


def discard(path):
    try:
        path.unlink()
    except FileNotFoundError:
        pass


def publish(src, dest):
    temp = dest.with_name(dest.name + '.new')
    shutil.copy2(str(src), str(temp))
    temp.replace(dest)


def link_program(work, src, order_file, log):
    # The release ELF places the Pascal units in this order across .text, .data
    # and .bss. Let FPC choose the objects, startup files, libraries and flags.
    rank = {name: i for i, name in enumerate(order_file.read_text().split())}
    response = work/'link.res'
    lines = response.read_text().splitlines(True)
    slots = []
    for i, line in enumerate(lines):
        path = Path(line.strip().strip('"'))
        if path.suffix == '.o' and path.stem in rank:
            slots.append((rank[path.stem], i))
    ordered = [lines[i] for _, i in sorted(slots)]
    for (_, i), line in zip(slots, ordered):
        lines[i] = line
    response.write_text(''.join(lines))
    return subprocess.call(['sh', str(work/'ppas.sh')], cwd=str(src), stdout=log, stderr=subprocess.STDOUT)


def linked_library_objects(link_map, roots):
    # GNU ld lists the actual inputs it opened, including the selected LCL widgetset.
    objects = set()
    with link_map.open() as lines:
        for line in lines:
            if line.startswith('LOAD '):
                path = Path(line[5:].rstrip())
                if path.suffix == '.o' and any(root in path.parents for root in roots):
                    objects.add(path)
    if not objects:
        raise ValueError('No FPC library objects found in ' + str(link_map))
    if len({path.name for path in objects}) != len(objects):
        raise ValueError('Two linked library objects share a filename in ' + str(link_map))
    return sorted(objects)


def sources():
    paths = {'engine.dpr': Path('source/engine.dpr'), 'engine.res': Path('source/engine.res')}
    targets = {}
    for folder in ('source/framework', 'source/game', 'source/linux', 'vendor/glscene-3ds',
                   'vendor/glscene-audio', 'vendor/tregexpr'):
        for path in Path(folder).glob('*'):
            if path.suffix.lower() in ('.inc', '.pas', '.dfm', '.lfm', '.res'):
                paths[path.name.lower()] = path
                if folder.startswith('source/') and path.suffix.lower() == '.pas':
                    targets[path.stem.lower()] = path
    for pattern in ('lnet/*.pp', 'lnet/sys/*.inc'):
        for path in Path('vendor').glob(pattern):
            paths[str(path.relative_to('vendor'))] = path
    return paths, targets


COMMENT = re.compile(rb'//[^\n]*|\{(?!\$)[^}]*\}|\(\*(?!\$).*?\*\)', re.S)
USES = re.compile(rb'\s*unit\s+\w+\s*;\s*interface\s+uses\s+([\w\s,]+);', re.I)
DEP = re.compile(rb'Load from (\w+) \((?:interface|implementation)\) unit (\w+)')
DONE = re.compile(rb'Finished (compiling|loading) unit (\w+)')
IMPLEMENTATION = re.compile(rb'^\s*implementation\b', re.I | re.M)
DEPENDENCY_CLAUSES = re.compile(rb'\buses\b[^;]*;|\{\$[^}]*\}|\(\*\$.*?\*\)', re.I | re.S)
EMPTY_PROC = re.compile(rb'^\s*Options\s*:[^\n]*\bIsEmpty\b[^\n]*\n\s*Alias names\s*:\s*([^\r\n]+)', re.M)


def dependency_source(data):
    parts = IMPLEMENTATION.split(data, maxsplit=1)
    if len(parts) == 1 or re.search(rb'\binline\s*;', parts[0], re.I):
        return data
    return parts[0], DEPENDENCY_CLAUSES.findall(parts[1])


def empty_procedures(ppu):
    dump = subprocess.check_output(['ppudump-3.0.0', str(ppu)])
    return sorted(name.decode('latin1') for name in EMPTY_PROC.findall(dump))


def build(compiler, work, out, args):
    paths, targets = sources()
    units = {Path(key).stem: key for key in paths if key.endswith(('.pas', '.pp', '.dpr'))}
    selected = args[1].lower() if args[:1] == ['--unit'] else 'engine'
    if selected not in units:
        sys.exit('Unknown Pascal unit ' + selected)
    src, obj, published, logs = work/'src', work/'units', out/'units', out/'logs'
    laz = '/usr/lib/lazarus/1.6'
    library_roots = (Path('/usr/lib/fpc/3.0.0/units/i386-linux'), Path(laz))
    link_map = work/'engine.map'
    flags = ['-XP', '-Tlinux', '-Mdelphi', '-Rintel', '-O4', '-CfX87', '-Xs-', '-Fl' + str(compiler.parent/'crt'), '-dLCL', '-dLCLgtk2',
             '-Fu' + laz + '/components/lazutils/lib/i386-linux', '-Fu' + laz + '/lcl/units/i386-linux/gtk2',
             '-Fu' + laz + '/lcl/units/i386-linux', '-Fu' + str(compiler.parent/'mouseandkeyinput'),
             '-Fu' + str(src), '-Fi' + str(src), '-Fu' + str(src/'lnet'), '-FU' + str(obj), '-FE' + str(work)]
    cache = work/'cache.json'
    order_file = Path('reference/fpc/unit-order.txt')
    recipe = [stamp(compiler), stamp(Path(__file__)), stamp(order_file), flags]
    state = json.loads(cache.read_text()) if cache.exists() else {}
    if state.get('recipe') != recipe:
        for folder in (work, published, logs):
            if folder.exists():
                shutil.rmtree(str(folder))
        discard(out/'engine')
        discard(out/'engine.unstripped')
        state = dict(recipe=recipe, inputs={}, uses={}, interface={}, status={}, outputs={}, order={}, empty_before={},
                     library_objects=[])
    for folder in (src/'lnet'/'sys', obj, published, logs):
        folder.mkdir(parents=True, exist_ok=True)

    def save():
        tmp = cache.with_suffix('.new')
        tmp.write_text(json.dumps(state))
        tmp.replace(cache)

    changed = set(state['inputs']).difference(paths)
    reset_order = bool(changed)
    for key in changed:
        discard(src/key)
        del state['inputs'][key]
        state['interface'].pop(Path(key).stem, None)
    for key, path in paths.items():
        ident = [str(path), stamp(path)]
        if state['inputs'].get(key) == ident and (src/key).is_file():
            continue
        data = path.read_bytes()
        state['inputs'][key] = ident
        previous = (src/key).read_bytes() if (src/key).is_file() else None
        if previous == data:
            continue
        if previous is None or key.endswith(('.inc', '.dpr')):
            reset_order = True
        elif key.endswith(('.pas', '.pp')) and dependency_source(previous) != dependency_source(data):
            reset_order = True
        (src/key).write_bytes(data)
        changed.add(key)
        if key.endswith('.pas'):
            match = USES.match(COMMENT.sub(b' ', data.partition(b'implementation')[0]))
            state['interface'][Path(key).stem] = re.findall(r'\w+', match.group(1).decode().lower()) if match else []

    if changed:
        dirty = {Path(key).stem for key in changed}
        if reset_order:
            state['order'] = {}
            state['empty_before'].clear()
            dirty.update(p.stem for p in obj.glob('*.ppu'))
        else:
            # A completed PPU exposes empty methods that were still declarations
            # when an earlier unit in the same dependency cycle was compiled.
            order = state['order']
            queue = [name for name in dirty if name in order]
            for name in queue:
                ppu = obj/(name + '.ppu')
                if name not in state['empty_before'] and ppu.is_file():
                    state['empty_before'][name] = empty_procedures(ppu)
            while queue:
                name = queue.pop()
                later = {dep for dep in state['uses'].get(name, [])
                         if order.get(dep, -1) > order[name]} - dirty
                dirty.update(later)
                queue.extend(later)
        for name in dirty:
            for ext in ('.ppu', '.o'):
                discard(obj/(name + ext))
        clients = defaultdict(set)
        for table in ('uses', 'interface'):
            for name, deps in state[table].items():
                for dep in deps:
                    clients[dep].add(name)
        queue = list(dirty)
        while queue:
            new = clients[queue.pop()] - dirty
            dirty.update(new)
            queue.extend(new)
        dirty.add('engine')
        for name in dirty:
            state['status'].pop(name, None)
            for ext in ('.ppu', '.o'):
                discard(published/(name + ext))
        for key in changed:
            state['uses'].pop(Path(key).stem, None)
        discard(out/'engine')
        discard(out/'engine.unstripped')
        for path in published.glob('lib.*.o'):
            discard(path)
        state['library_objects'] = []
        save()

    def output_stamp(name):
        if name == 'engine':
            objects = [Path(path) for path in state['library_objects']]
            return [stamp(out/'engine'), stamp(out/'engine.unstripped'), stamp(published/'engine.o'),
                    [[stamp(path), stamp(published/('lib.' + path.name))] for path in objects]]
        ppu = stamp(published/(name + '.ppu'))
        return [ppu, stamp(published/(name + '.o'))] if ppu else []

    def result(name):
        status = state['status'].get(name)
        if status == 'ok' and output_stamp(name) != state['outputs'][name]:
            return None
        return status

    def clear_work_units():
        for ppu in obj.glob('*.ppu'):
            discard(ppu.with_suffix('.o'))
            discard(ppu)

    def compile_one(name, retry_crash=True):
        logname = targets[name].name if name in targets else Path(units[name]).name
        logpath = logs/(logname + '.log')
        deps, finished = defaultdict(set), set()
        program = name == 'engine'
        # Loading a PPU instead of compiling its unit changes FPC 3's anonymous
        # RTTI names in dependency cycles. Rebuild project units for each link.
        if program:
            clear_work_units()
        order = {}
        error = None
        internal_failure = False
        cmd = [str(compiler)] + flags
        if program:
            discard(link_map)
            cmd.extend(['-Cn', '-k--export-dynamic', '-k-Map=' + str(link_map)])
        cmd.extend(['-vu', units[name]])
        proc = subprocess.Popen(cmd, cwd=str(src), stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
        with logpath.open('wb') as log:
            for line in proc.stdout:
                if line.startswith(b'('):
                    if b'Load from' in line:
                        match = DEP.search(line)
                        if match:
                            parent, child = (s.decode().lower() for s in match.groups())
                            if parent in units:
                                deps[parent].add(child)
                    elif b'Finished' in line:
                        match = DONE.search(line)
                        if match:
                            unit = match.group(2).decode().lower()
                            if program and match.group(1) == b'compiling' and unit in units:
                                order[unit] = len(order)
                            if match.group(1) == b'compiling' or state['status'].get(unit) != 'ok' or unit == name:
                                finished.add(unit)
                    continue
                log.write(line)
                if b'EAccessViolation:' in line or b'Fatal: Internal error' in line:
                    internal_failure = True
                if error is None and (b'Error:' in line or b'Fatal:' in line):
                    error = line.decode(errors='replace').strip()
        success = proc.wait() == 0
        if success and program:
            with logpath.open('ab') as log:
                success = link_program(work, src, order_file, log) == 0
            if not success:
                error = 'Link failed; see ' + str(logpath)
        if not success and retry_crash and (internal_failure or proc.returncode < 0):
            # FPC 3 can crash loading stale PPUs after a circular interface changes.
            # Recompile project units once, leaving the installed RTL and LCL intact.
            print('Compiler crashed while building {}. Retrying with fresh project units.'.format(name), flush=True)
            clear_work_units()
            state['order'] = {}
            return compile_one(name, retry_crash=False)
        if success and not program:
            for unit in finished.intersection(state['empty_before']):
                if empty_procedures(obj/(unit + '.ppu')) != state['empty_before'].pop(unit):
                    # FPC leaves this optimization metadata out of the interface CRC.
                    # Previously compiled callers may have elided a now nonempty body.
                    state['order'] = {}
                    return compile_one('engine')
        for parent, children in deps.items():
            if not program:
                children.update(state['uses'].get(parent, []))
            state['uses'][parent] = sorted(children)
        for unit in finished:
            if not (obj/(unit + '.ppu')).is_file():
                continue
            for ext in ('.ppu', '.o'):
                filename = unit + ext
                if (obj/filename).is_file():
                    publish(obj/filename, published/filename)
                else:
                    discard(published/filename)
            state['status'][unit] = 'ok'
            state['outputs'][unit] = output_stamp(unit)
        if success and program:
            objects = linked_library_objects(link_map, library_roots)
            state['library_objects'] = [str(path) for path in objects]
            for path in objects:
                publish(path, published/('lib.' + path.name))
            selected_files = {'lib.' + path.name for path in objects}
            for path in published.glob('lib.*.o'):
                if path.name not in selected_files:
                    discard(path)
            state['order'] = order
            state['empty_before'].clear()
            publish(obj/'engine.o', published/'engine.o')
            # Keep the local symbols for relocation proofs alongside the stripped release.
            publish(work/'engine', out/'engine.unstripped')
            stripped = out/'engine.new'
            subprocess.check_call(['strip', '--strip-all', '-o', str(stripped), str(work/'engine')])
            stripped.replace(out/'engine')
            state['outputs'][name] = output_stamp(name)
        state['status'][name] = 'ok' if success else error or 'FPC failed; see ' + str(logpath)
        return state['status'][name]

    if args != ['--units']:
        if selected != 'engine' and result(selected) is None and result('engine') is None:
            order = state['order']
            if not order or (selected in order and
                    any(unit != selected and not (obj/(unit + '.ppu')).is_file() for unit in order)):
                compile_one('engine')
        status = result(selected) or compile_one(selected)
        save()
        if status != 'ok':
            sys.exit(status)
        print(str(out/'engine') if selected == 'engine' else str(published/(selected + '.ppu')))
        return

    def interface_error(unit, seen):
        if unit in seen:
            return None
        seen.add(unit)
        status = result(unit)
        if status is not None:
            return None if status == 'ok' else status
        for dep in state['interface'].get(unit, []):
            error = interface_error(dep, seen)
            if error:
                return error
        return None

    calls = 0
    last = time.monotonic()
    for idx, name in enumerate(['engine'] + sorted(targets)):
        if result(name) is None:
            blocked = None if (obj/(name + '.ppu')).exists() else interface_error(name, set())
            if blocked:
                (logs/(targets[name].name + '.log')).write_text('Blocked by dependency: ' + blocked + '\n')
            else:
                compile_one(name)
                calls += 1
        if time.monotonic() - last > 2:
            print('Checked {}/{} units ({})'.format(idx, len(targets), name), flush=True)
            last = time.monotonic()
    save()
    print('Program: ' + state['status']['engine'])
    compiled = sum(result(name) == 'ok' for name in targets)
    print('{}/{} units compiled; {} compiler invocations.'.format(compiled, len(targets), calls))


if __name__ == '__main__':
    build(*(list(map(Path, sys.argv[1:4])) + [sys.argv[4:]]))
