--== DG_STRIPPED_TWINS
-- Without local lifetimes, splitting the first declaration enables prediction
-- for both tables. Only the O0 trace is common to both declaration shapes.
local z, t = 0, {}
t.c = "w"
t.on = "w"
t.name = 27
for k in pairs(t) do print(z, k) end
local x = 0
local u = {}
u.c = "w"
u.on = "w"
u.name = 27
for k in pairs(u) do print(x, k) end

--== DG_CG1C_MV_SETMT_LEDGER
-- multi-variable local: Luau's TableShape predicts only `local t = <hint>` with ONE var and ONE value -> never sized
-- (O1/O2: NEWTABLE B=0); at O0g2 m1's debug local starts right after the CALL, like a fresh single local's
local MTN = {__newindex = function(s, k, v) rawset(s, k, v) end}
local z, m1 = 0, setmetatable({}, MTN)
m1.c = "w"
m1.on = "w"
m1.name = 27
local r = {} for k in pairs(m1) do r[#r + 1] = k end print(z, table.concat(r, ","))

--== DG_CG1C_MV_TABLE_LEDGER
local z, t = 0, {}
t.c = "w"
t.on = "w"
t.name = 27
local r = {} for k in pairs(t) do r[#r + 1] = k end print(z, table.concat(r, ","))

--== DG_CG1C_MV_TABLE_FIRST_LEDGER
-- the table is the FIRST of two values: its local starts after the second value's code (no CG1c proof either way)
local t, z = {}, 0
t.c = "w"
t.on = "w"
t.name = 27
local r = {} for k in pairs(t) do r[#r + 1] = k end print(z, table.concat(r, ","))
