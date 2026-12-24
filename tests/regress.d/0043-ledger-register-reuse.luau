--== DP_R5B_NEW7_typed133_reduced
local events = {}
local function show(v)
    local ty = type(v)
    if ty == "number" then
        if v ~= v then
        end
        return tostring(v)
    elseif ty == "table" then
        local n = rawget(v, "name")
        if n then
            return "<" .. n .. ">"
        end
    end
    return tostring(v)
end
local function log(tag, v)
    events[#events + 1] = tag .. "=" .. show(v)
end
local function F(tag, ...)
    if type(x) == "table" then
    end
end
local Obj = {}
Obj.__index = function(self, k)
end
Obj.__concat = function(a, b)
    events[#events + 1] = "cat:" .. show(a) .. "," .. show(b)
end
Obj.__call = function(self, ...)
end
local function mk(name, r)
    return setmetatable({name = name, rank = r, data = {v = r}}, Obj)
end
local A, B, C = mk("A", 1), mk("B", 2), mk("C", 2)
local function cap(v)
end
local function run(p1, p2, p3)
    p1, n1 = log("g1", (7 + -1)), (if ((-0) <= p1) then #p2 else ((p1 <= 2 ^ 53) and p1 or p1))
    local w1 = 0
    while w1 < 1 and C.w do
        w1 += 1
    end
    if (not (not p3)) then
        local ob1 = C
        ob1, p3 = p3, ob1
    end
    if true then
        local function k1(d)
        end
        B.v, p3.w = 3, cap(tonumber(("b" .. p3)))
    end
end
local function try(tag, ...)
    local r = table.pack(pcall(run, ...))
    if r[1] then
        for i = 2, r.n do
        end
    end
    print(table.concat(events, " "))
end
try("a", 2, "a", A)
