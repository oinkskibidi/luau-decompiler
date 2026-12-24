--== DW_RDFE04_degenerate_break_routes
-- Both outcomes can reach one exit while calls and the outer continuation remain observable.
local trace = {}
local function t(k, value)
    if k < 0 then return t(-k, value) end
    trace[#trace + 1] = tostring(k)
    return value
end
for m = 0, 7 do
    trace = {}
    local n = 0
    repeat
        n += 1
        if (t(1, bit32.band(m, 1) ~= 0) or t(2, bit32.band(m, 2) ~= 0)) and
            t(3, bit32.band(m, 4) ~= 0) then
            break
        else
            break
        end
    until n > 2
    trace[#trace + 1] = "tail"
    print(m, n, table.concat(trace, ":"))
end
