"""decompile_r1.py BUILD INPUT [OUTPUT] [--opts 'k=v, k=v'] -- decompile one bytecode file (default options, header
on) and optionally write the source. Reports lastInfo, line count, state-machine fallbacks and whether the output
recompiles with pluau's compiler at O1g1 (syntax/compile check only; v14 Roblox bytecode cannot be executed)."""
import sys, pluau, harness_r3 as H
args = sys.argv[1:]
opts = ""
if "--opts" in args:
    i = args.index("--opts"); opts = args[i + 1]; del args[i:i + 2]
build, inp = args[0], args[1]
out = args[2] if len(args) > 2 else None
L = pluau.Lua()
L.globals().set("DEC", L.load_chunk(open(build).read(), name="=dec")()[0])
f = L.load_chunk("""local bc = ... local ok, r = pcall(DEC.decompile, bc, {%s})
local i = DEC.lastInfo or {}
return ok, tostring(r), tostring(i.detection), tostring(i.opcodeKey), tostring(i.trailingBytes), tostring(i.ms)""" % opts)
s = lambda x: x.as_bytes().decode(errors="replace") if hasattr(x, "as_bytes") else str(x)
ok, text, det, key, trail, ms = (s(x) if not isinstance(x, bool) else x for x in f(L.create_string(open(inp, "rb").read())))
if not ok:
    print("DECOMPILE ERROR:", text[:500]); sys.exit(1)
if out:
    open(out, "w").write(text)
rc = H.compile_src(text, 1, 1)
print(f"detection={det} opcodeKey={key} trailingBytes={trail} ms={ms} lines={text.count(chr(10))} "
      f"state_machines={text.count('state machine')} _pc_refs={text.count('_pc')} "
      f"recompiles={'yes' if rc[:1] != b'\\x00' else 'NO: ' + rc[1:200].decode(errors='replace')}")
