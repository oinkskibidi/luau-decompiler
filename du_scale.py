from pathlib import Path
import pluau
from bundle.luaubc import Chunk, compile


def varint(n):
    return bytes([n]) if n < 128 else bytes([128 | (n & 127)]) + varint(n >> 7)


def chain(bc, depth):
    chunk = Chunk(bc)
    leaf, main = chunk.protos
    assert chunk.main == 1 and not leaf.children and main.children == [0]
    assert not any(t == 'closure' for p in chunk.protos for t, _ in p.k)

    def link(p, child):
        return bc[p.start:p.child_offset] + b'\x01' + varint(child) + bc[p.child_end:p.end]

    return (bc[:chunk.count_offset] + varint(depth + 2) + bc[leaf.start:leaf.end]
            + b''.join(link(leaf, i) for i in range(depth)) + link(main, depth) + varint(depth + 1))


def runner(path):
    vm = pluau.Lua()
    vm.globals().set("DEC", vm.load_chunk(Path(path).read_text(), name="=dec")()[0])
    call = vm.load_chunk("""
        local bc, forced = ...
        collectgarbage("collect")
        local t = os.clock()
        local text = DEC.decompile(bc, {header=false, forceDispatch=forced})
        return os.clock()-t, text, DEC.lastErrorCount
    """)

    def run(bc, forced):
        dt, text, errors = call(vm.create_string(bc), forced)
        assert errors == 0, (errors, str(text)[:200])
        return dt, text.as_bytes()
    return run


base, new = map(runner, ["modsplit.luau", "builds/LuauDecompiler_v17_wip.luau"])
for n in [199, 200]:
    names = ','.join(f'a{i}' for i in range(n))
    for nested in [False, True]:
        body = 'local sum=0 for _,v in ipairs(values) do sum+=v end return sum'
        if nested:
            body = f'return function() {body} end'
        src = f'local {names}=... return function() local values={{{names}}} {body} end'
        bc = compile(src, 0, 0)
        assert max(p.nups for p in Chunk(bc).protos) == n
        for forced in [False, True]:
            assert base(bc, forced)[1] == new(bc, forced)[1]
        print('Matched threshold', n, 'nested', nested)

for name, src in [('R6_LEN', 'print(#{function() end})'),
                  ('R6_NESTED', 'local x=3 local t={a={function() return x end,5},b=2} print(#t.a,t.b,t.a[1](),t.a[2])')]:
    bc = compile(src, 0, 0)
    for depth in [8192, 16384, 32768]:
        data = chain(bc, depth)
        t0, a = base(data, False)
        t1, b = new(data, False)
        assert a == b and b'print' in a
        print(f'{name} depth={depth} base={t0:.4f}s candidate={t1:.4f}s speedup={t0/t1:.2f}x identical')
