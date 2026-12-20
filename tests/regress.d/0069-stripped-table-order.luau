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
