--== CF_dupidx_store_unmarked_ctor_dispatch_padding_dead_key
-- Passes on v17 at 788b1c8 (triage run 50634762174).
-- A repeated index store can leave a dead padding key that changes pairs order in forced mode.
local t = {pos = 0, z = 1, f = 2, x = false, b = 5, h = false, [1] = 1, off = "q"}
t[1] = 7
local r = {}
for k, v in pairs(t) do r[#r + 1] = tostring(k) .. "=" .. tostring(v) end
print(table.concat(r, ","), #t)
