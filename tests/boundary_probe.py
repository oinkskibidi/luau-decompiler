import harness_r3 as H
from pathlib import Path

src = Path("builds/LuauDecompiler_v17_wip.luau").read_text()
src = src.replace("function Structurer:skippedTail(prepB, first, exit, e, ctx)", """function Structurer:skippedTail(prepB, first, exit, e, ctx)
    if self.valueTailStaging then print("SKIP", first, exit, e, ctx.brk, ctx.cont) end""")
src = src.replace("function Structurer:range(s, e, ctx)", """function Structurer:range(s, e, ctx)
    if self.valueTailStaging then print("RANGE", s, e, ctx.brk, ctx.cont) end""")
src = src.replace("function Structurer:unstructured(out, msg, pc)", """function Structurer:unstructured(out, msg, pc)
    if self.valueTailStaging then print("FAILURE", msg, pc) end""")
src = src.replace("local s = b.term.pc\n\t-- both exits", """local s = b.term.pc
    if self.valueTailStaging then
        print("COND", b.start, s, ft, other, e, ctx.elseStart, ctx.elseEnd, #ch.nodes)
    end
    -- both exits""")
src = src.replace("if retry.errors == 0 then", """
        if retry.errors > 0 then
            for _, bb in p.blocks do
                local preds, succ, ops = {}, {}, {}
                for _, pred in bb.preds do table.insert(preds, pred.start) end
                for _, dest in bb.succ do table.insert(succ, dest.start) end
                for _, i in bb.insns do table.insert(ops, (i.pseudo and "pseudo" or OPNAMES[i.op] or "?") .. (i.deinlined and "*" or "")) end
                print("BLOCK", bb.start, bb.endPc, table.concat(preds, ","), table.concat(succ, ","), #bb.stmts, table.concat(ops, ","))
            end
        end
        if retry.errors == 0 then""")
Path("probe.luau").write_text(src)
d = H.Decompiler("probe.luau")
for name, program in H.load_cases("tests/regress.luau"):
    if name.startswith(("R103_BO_V10_", "R104_GUARD_RD11_DC1_", "R112_BZG_N17_Q2_", "R112_BZG_N17_Q6_")):
        print("CASE", name, flush=True)
        ok, text, _ = d.decompile(H.compile_src(program, 2, 0))
        assert ok and "state machine" in text, text[:150]
