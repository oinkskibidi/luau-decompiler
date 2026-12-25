-- Remaining fuzz_r5 table constructor cases for #8: split SETLIST array growth and leading array padding.

--== BT_R5_SPLIT_TAIL_AFTER_STRING_KEYS
-- Hand-written for #8 (r5 residuals): string-keyed items, an integer key that overwrites a positional slot and a
-- branch-valued positional tail with nil holes. Cut constructors replay the tail as table.move into the printed
-- prefix; the replay must grow the array part like SETLIST does, or #t and pairs order change.
local count = 0
local function tick(v)
    count += 1
    return v
end
local function show(tag, t)
    local keys = {}
    for k, v in pairs(t) do
        local ty = type(v)
        keys[#keys + 1] = tostring(k) .. "=" .. (if ty == "table" or ty == "function" then ty else tostring(v))
    end
    local n = 0
    for _ in ipairs(t) do
        n += 1
    end
    print(tag, #t, n, tostring((next(t))), table.concat(keys, ","), count)
end
local function make(flag)
    local t = {a = tick(1), b = if flag then 2 else {id = 2}, c = tick(3), [1] = count, tick(nil), if flag then 1 else {id = 1}, nil, 4}
    return t
end
show("s1", make(false))
show("s2", make(true))

--== BT_R5_SPLIT_TAIL_HASH_REHASH
-- Hand-written for #8 (r5 residuals): computed string and integer keys before a positional tail cut by a
-- branch-valued item. Inserting them can rehash the table (an integer key outside the array part recomputes the array
-- size and can shrink it), so the replayed tail must grow the array part like SETLIST.
local count = 0
local function tick(v)
    count += 1
    return v
end
local function show(tag, t)
    local keys = {}
    for k, v in pairs(t) do
        local ty = type(v)
        keys[#keys + 1] = tostring(k) .. "=" .. (if ty == "table" or ty == "function" then ty else tostring(v))
    end
    local n = 0
    for _ in ipairs(t) do
        n += 1
    end
    print(tag, #t, n, tostring((next(t))), table.concat(keys, ","), count)
end
local function key(k)
    return k
end
local function make(flag)
    local t = {[key("p")] = tick(0), [key("q")] = 1, [key(9)] = 2, tick(nil), if flag then 2 else {id = 2}, nil, tick(4)}
    t.x = 1
    t.y = count
    t.z = flag
    return t
end
show("h1", make(false))
show("h2", make(true))
