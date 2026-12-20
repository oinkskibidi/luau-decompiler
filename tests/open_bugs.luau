--== AO_WIP_FLAG_PRESSURE_16
-- Ledger row AO, instance AO-a (lead 2026-11-03 00:00; owner fix_p, next scope): rev_wip R3, a k3/s22 regression on
-- generic-loop pressure cases (the stable build's output runs). Source: rev_wip, branch archived-review commit
-- 1a95b3f209, tasks/rev_wip/out/pressure_regress.luau. Normal mode: the printed source exceeds the compiler limits.
-- Actual generic-for skipped-tail flag pressure with late matching string tokens.
function read(x) return x end
function total(...) local s = 0 for _, n in {...} do s += n end return s end
function marker(s) print(#s) end
local live1 = read(1)
local live2 = read(2)
local live3 = read(3)
local live4 = read(4)
local live5 = read(5)
local live6 = read(6)
local live7 = read(7)
local live8 = read(8)
local live9 = read(9)
local live10 = read(10)
local live11 = read(11)
local live12 = read(12)
local live13 = read(13)
local live14 = read(14)
local live15 = read(15)
local live16 = read(16)
local live17 = read(17)
local live18 = read(18)
local live19 = read(19)
local live20 = read(20)
local live21 = read(21)
local live22 = read(22)
local live23 = read(23)
local live24 = read(24)
local live25 = read(25)
local live26 = read(26)
local live27 = read(27)
local live28 = read(28)
local live29 = read(29)
local live30 = read(30)
local live31 = read(31)
local live32 = read(32)
local live33 = read(33)
local live34 = read(34)
local live35 = read(35)
local live36 = read(36)
local live37 = read(37)
local live38 = read(38)
local live39 = read(39)
local live40 = read(40)
local live41 = read(41)
local live42 = read(42)
local live43 = read(43)
local live44 = read(44)
local live45 = read(45)
local live46 = read(46)
local live47 = read(47)
local live48 = read(48)
local live49 = read(49)
local live50 = read(50)
local live51 = read(51)
local live52 = read(52)
local live53 = read(53)
local live54 = read(54)
local live55 = read(55)
local live56 = read(56)
local live57 = read(57)
local live58 = read(58)
local live59 = read(59)
local live60 = read(60)
local live61 = read(61)
local live62 = read(62)
local live63 = read(63)
local live64 = read(64)
local live65 = read(65)
local live66 = read(66)
local live67 = read(67)
local live68 = read(68)
local live69 = read(69)
local live70 = read(70)
local live71 = read(71)
local live72 = read(72)
local live73 = read(73)
local live74 = read(74)
local live75 = read(75)
local live76 = read(76)
local live77 = read(77)
local live78 = read(78)
local live79 = read(79)
local live80 = read(80)
local live81 = read(81)
local live82 = read(82)
local live83 = read(83)
local live84 = read(84)
local live85 = read(85)
local live86 = read(86)
local live87 = read(87)
local live88 = read(88)
local live89 = read(89)
local live90 = read(90)
local live91 = read(91)
local live92 = read(92)
local live93 = read(93)
local live94 = read(94)
local live95 = read(95)
local function lookup(tree, path)
    local cursor = tree
    for _, key in path do
        if type(cursor) ~= 'table' then return -77 end
        cursor = cursor[key]
    end
    return cursor
end
local tree = {a = {b = 42}}
local sum = 0
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print('sum', sum)
marker("exited exited2 exited3 exited4 exited5 exited6 exited7 exited8 exited9 exited10 exited11 exited12 exited13 exited14 exited15 exited16 exited17 exited18 exited19 exited20 exited21 exited22 exited23 exited24 exited25 exited26 exited27 exited28 exited29 exited30 exited31 exited32 exited33 exited34 exited35 exited36 exited37 exited38 exited39 exited40 exited41 exited42 exited43 exited44 exited45 exited46 exited47 exited48 exited49 exited50 exited51 exited52 exited53 exited54 exited55 exited56 exited57 exited58 exited59 exited60 exited61 exited62 exited63 exited64 exited65 exited66 exited67 exited68 exited69 exited70 exited71 exited72 exited73 exited74 exited75 exited76 exited77 exited78 exited79 exited80 exited81 exited82 exited83 exited84 exited85 exited86 exited87 exited88 exited89 exited90 exited91 exited92 exited93 exited94 exited95 exited96 exited97 exited98 exited99 exited100 exited101 exited102 exited103 exited104 exited105 exited106 exited107 exited108 exited109 exited110 exited111 exited112 exited113 exited114 exited115 exited116 exited117 exited118 exited119 exited120 exited121 exited122 exited123 exited124 exited125 exited126 exited127 exited128 exited129 exited130 exited131 exited132 exited133 exited134 exited135 exited136 exited137 exited138 exited139 exited140 exited141 exited142 exited143 exited144 exited145 exited146 exited147 exited148 exited149 exited150 exited151 exited152 exited153 exited154 exited155 exited156 exited157 exited158 exited159 exited160 exited161 exited162 exited163 exited164 exited165 exited166 exited167 exited168 exited169 exited170 exited171 exited172 exited173 exited174 exited175 exited176 exited177 exited178 exited179 exited180 exited181 exited182 exited183 exited184 exited185 exited186 exited187 exited188 exited189 exited190 exited191 exited192 exited193 exited194 exited195 exited196 exited197 exited198 exited199 exited200")
print('live', total(live1, live2, live3, live4, live5, live6, live7, live8, live9, live10, live11, live12, live13, live14, live15, live16, live17, live18, live19, live20, live21, live22, live23, live24, live25, live26, live27, live28, live29, live30, live31, live32, live33, live34, live35, live36, live37, live38, live39, live40, live41, live42, live43, live44, live45, live46, live47, live48, live49, live50, live51, live52, live53, live54, live55, live56, live57, live58, live59, live60, live61, live62, live63, live64, live65, live66, live67, live68, live69, live70, live71, live72, live73, live74, live75, live76, live77, live78, live79, live80, live81, live82, live83, live84, live85, live86, live87, live88, live89, live90, live91, live92, live93, live94, live95))

--== AO_WIP_FLAG_PRESSURE_16_no_tokens
-- Ledger row AO, instance AO-a (lead 2026-11-03 00:00; owner fix_p, next scope): rev_wip R3, a k3/s22 regression on
-- generic-loop pressure cases (the stable build's output runs). Source: rev_wip, branch archived-review commit
-- 1a95b3f209, tasks/rev_wip/out/pressure_regress.luau. Normal mode: the printed source exceeds the compiler limits.
-- Control: only the late string tokens change.
-- Actual generic-for skipped-tail flag pressure with late matching string tokens.
function read(x) return x end
function total(...) local s = 0 for _, n in {...} do s += n end return s end
function marker(s) print(#s) end
local live1 = read(1)
local live2 = read(2)
local live3 = read(3)
local live4 = read(4)
local live5 = read(5)
local live6 = read(6)
local live7 = read(7)
local live8 = read(8)
local live9 = read(9)
local live10 = read(10)
local live11 = read(11)
local live12 = read(12)
local live13 = read(13)
local live14 = read(14)
local live15 = read(15)
local live16 = read(16)
local live17 = read(17)
local live18 = read(18)
local live19 = read(19)
local live20 = read(20)
local live21 = read(21)
local live22 = read(22)
local live23 = read(23)
local live24 = read(24)
local live25 = read(25)
local live26 = read(26)
local live27 = read(27)
local live28 = read(28)
local live29 = read(29)
local live30 = read(30)
local live31 = read(31)
local live32 = read(32)
local live33 = read(33)
local live34 = read(34)
local live35 = read(35)
local live36 = read(36)
local live37 = read(37)
local live38 = read(38)
local live39 = read(39)
local live40 = read(40)
local live41 = read(41)
local live42 = read(42)
local live43 = read(43)
local live44 = read(44)
local live45 = read(45)
local live46 = read(46)
local live47 = read(47)
local live48 = read(48)
local live49 = read(49)
local live50 = read(50)
local live51 = read(51)
local live52 = read(52)
local live53 = read(53)
local live54 = read(54)
local live55 = read(55)
local live56 = read(56)
local live57 = read(57)
local live58 = read(58)
local live59 = read(59)
local live60 = read(60)
local live61 = read(61)
local live62 = read(62)
local live63 = read(63)
local live64 = read(64)
local live65 = read(65)
local live66 = read(66)
local live67 = read(67)
local live68 = read(68)
local live69 = read(69)
local live70 = read(70)
local live71 = read(71)
local live72 = read(72)
local live73 = read(73)
local live74 = read(74)
local live75 = read(75)
local live76 = read(76)
local live77 = read(77)
local live78 = read(78)
local live79 = read(79)
local live80 = read(80)
local live81 = read(81)
local live82 = read(82)
local live83 = read(83)
local live84 = read(84)
local live85 = read(85)
local live86 = read(86)
local live87 = read(87)
local live88 = read(88)
local live89 = read(89)
local live90 = read(90)
local live91 = read(91)
local live92 = read(92)
local live93 = read(93)
local live94 = read(94)
local live95 = read(95)
local function lookup(tree, path)
    local cursor = tree
    for _, key in path do
        if type(cursor) ~= 'table' then return -77 end
        cursor = cursor[key]
    end
    return cursor
end
local tree = {a = {b = 42}}
local sum = 0
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print('sum', sum)
marker("ordinary")
print('live', total(live1, live2, live3, live4, live5, live6, live7, live8, live9, live10, live11, live12, live13, live14, live15, live16, live17, live18, live19, live20, live21, live22, live23, live24, live25, live26, live27, live28, live29, live30, live31, live32, live33, live34, live35, live36, live37, live38, live39, live40, live41, live42, live43, live44, live45, live46, live47, live48, live49, live50, live51, live52, live53, live54, live55, live56, live57, live58, live59, live60, live61, live62, live63, live64, live65, live66, live67, live68, live69, live70, live71, live72, live73, live74, live75, live76, live77, live78, live79, live80, live81, live82, live83, live84, live85, live86, live87, live88, live89, live90, live91, live92, live93, live94, live95))

--== AO_WIP_FLAG_PRESSURE_16_split_call
-- Ledger row AO, instance AO-a (lead 2026-11-03 00:00; owner fix_p, next scope): rev_wip R3, a k3/s22 regression on
-- generic-loop pressure cases (the stable build's output runs). Source: rev_wip, branch archived-review commit
-- 1a95b3f209, tasks/rev_wip/out/pressure_regress.luau. Normal mode: the printed source exceeds the compiler limits.
-- Control: same final sum, but two narrower argument lists.
-- Actual generic-for skipped-tail flag pressure with late matching string tokens.
function read(x) return x end
function total(...) local s = 0 for _, n in {...} do s += n end return s end
function marker(s) print(#s) end
local live1 = read(1)
local live2 = read(2)
local live3 = read(3)
local live4 = read(4)
local live5 = read(5)
local live6 = read(6)
local live7 = read(7)
local live8 = read(8)
local live9 = read(9)
local live10 = read(10)
local live11 = read(11)
local live12 = read(12)
local live13 = read(13)
local live14 = read(14)
local live15 = read(15)
local live16 = read(16)
local live17 = read(17)
local live18 = read(18)
local live19 = read(19)
local live20 = read(20)
local live21 = read(21)
local live22 = read(22)
local live23 = read(23)
local live24 = read(24)
local live25 = read(25)
local live26 = read(26)
local live27 = read(27)
local live28 = read(28)
local live29 = read(29)
local live30 = read(30)
local live31 = read(31)
local live32 = read(32)
local live33 = read(33)
local live34 = read(34)
local live35 = read(35)
local live36 = read(36)
local live37 = read(37)
local live38 = read(38)
local live39 = read(39)
local live40 = read(40)
local live41 = read(41)
local live42 = read(42)
local live43 = read(43)
local live44 = read(44)
local live45 = read(45)
local live46 = read(46)
local live47 = read(47)
local live48 = read(48)
local live49 = read(49)
local live50 = read(50)
local live51 = read(51)
local live52 = read(52)
local live53 = read(53)
local live54 = read(54)
local live55 = read(55)
local live56 = read(56)
local live57 = read(57)
local live58 = read(58)
local live59 = read(59)
local live60 = read(60)
local live61 = read(61)
local live62 = read(62)
local live63 = read(63)
local live64 = read(64)
local live65 = read(65)
local live66 = read(66)
local live67 = read(67)
local live68 = read(68)
local live69 = read(69)
local live70 = read(70)
local live71 = read(71)
local live72 = read(72)
local live73 = read(73)
local live74 = read(74)
local live75 = read(75)
local live76 = read(76)
local live77 = read(77)
local live78 = read(78)
local live79 = read(79)
local live80 = read(80)
local live81 = read(81)
local live82 = read(82)
local live83 = read(83)
local live84 = read(84)
local live85 = read(85)
local live86 = read(86)
local live87 = read(87)
local live88 = read(88)
local live89 = read(89)
local live90 = read(90)
local live91 = read(91)
local live92 = read(92)
local live93 = read(93)
local live94 = read(94)
local live95 = read(95)
local function lookup(tree, path)
    local cursor = tree
    for _, key in path do
        if type(cursor) ~= 'table' then return -77 end
        cursor = cursor[key]
    end
    return cursor
end
local tree = {a = {b = 42}}
local sum = 0
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print('sum', sum)
marker("exited exited2 exited3 exited4 exited5 exited6 exited7 exited8 exited9 exited10 exited11 exited12 exited13 exited14 exited15 exited16 exited17 exited18 exited19 exited20 exited21 exited22 exited23 exited24 exited25 exited26 exited27 exited28 exited29 exited30 exited31 exited32 exited33 exited34 exited35 exited36 exited37 exited38 exited39 exited40 exited41 exited42 exited43 exited44 exited45 exited46 exited47 exited48 exited49 exited50 exited51 exited52 exited53 exited54 exited55 exited56 exited57 exited58 exited59 exited60 exited61 exited62 exited63 exited64 exited65 exited66 exited67 exited68 exited69 exited70 exited71 exited72 exited73 exited74 exited75 exited76 exited77 exited78 exited79 exited80 exited81 exited82 exited83 exited84 exited85 exited86 exited87 exited88 exited89 exited90 exited91 exited92 exited93 exited94 exited95 exited96 exited97 exited98 exited99 exited100 exited101 exited102 exited103 exited104 exited105 exited106 exited107 exited108 exited109 exited110 exited111 exited112 exited113 exited114 exited115 exited116 exited117 exited118 exited119 exited120 exited121 exited122 exited123 exited124 exited125 exited126 exited127 exited128 exited129 exited130 exited131 exited132 exited133 exited134 exited135 exited136 exited137 exited138 exited139 exited140 exited141 exited142 exited143 exited144 exited145 exited146 exited147 exited148 exited149 exited150 exited151 exited152 exited153 exited154 exited155 exited156 exited157 exited158 exited159 exited160 exited161 exited162 exited163 exited164 exited165 exited166 exited167 exited168 exited169 exited170 exited171 exited172 exited173 exited174 exited175 exited176 exited177 exited178 exited179 exited180 exited181 exited182 exited183 exited184 exited185 exited186 exited187 exited188 exited189 exited190 exited191 exited192 exited193 exited194 exited195 exited196 exited197 exited198 exited199 exited200")
print('live', total(live1, live2, live3, live4, live5, live6, live7, live8, live9, live10, live11, live12, live13, live14, live15, live16, live17, live18, live19, live20, live21, live22, live23, live24, live25, live26, live27, live28, live29, live30, live31, live32, live33, live34, live35, live36, live37, live38, live39, live40, live41, live42, live43, live44, live45, live46, live47) + total(live48, live49, live50, live51, live52, live53, live54, live55, live56, live57, live58, live59, live60, live61, live62, live63, live64, live65, live66, live67, live68, live69, live70, live71, live72, live73, live74, live75, live76, live77, live78, live79, live80, live81, live82, live83, live84, live85, live86, live87, live88, live89, live90, live91, live92, live93, live94, live95))

--== AO_WIP_FLAG_PRESSURE_32
-- Ledger row AO, instance AO-a (lead 2026-11-03 00:00; owner fix_p, next scope): rev_wip R3, a k3/s22 regression on
-- generic-loop pressure cases (the stable build's output runs). Source: rev_wip, branch archived-review commit
-- 1a95b3f209, tasks/rev_wip/out/pressure_regress.luau. Normal mode: the printed source exceeds the compiler limits.
-- Actual generic-for skipped-tail flag pressure with late matching string tokens.
function read(x) return x end
function total(...) local s = 0 for _, n in {...} do s += n end return s end
function marker(s) print(#s) end
local live1 = read(1)
local live2 = read(2)
local live3 = read(3)
local live4 = read(4)
local live5 = read(5)
local live6 = read(6)
local live7 = read(7)
local live8 = read(8)
local live9 = read(9)
local live10 = read(10)
local live11 = read(11)
local live12 = read(12)
local live13 = read(13)
local live14 = read(14)
local live15 = read(15)
local live16 = read(16)
local live17 = read(17)
local live18 = read(18)
local live19 = read(19)
local live20 = read(20)
local live21 = read(21)
local live22 = read(22)
local live23 = read(23)
local live24 = read(24)
local live25 = read(25)
local live26 = read(26)
local live27 = read(27)
local live28 = read(28)
local live29 = read(29)
local live30 = read(30)
local live31 = read(31)
local live32 = read(32)
local live33 = read(33)
local live34 = read(34)
local live35 = read(35)
local live36 = read(36)
local live37 = read(37)
local live38 = read(38)
local live39 = read(39)
local live40 = read(40)
local live41 = read(41)
local live42 = read(42)
local live43 = read(43)
local live44 = read(44)
local live45 = read(45)
local live46 = read(46)
local live47 = read(47)
local live48 = read(48)
local live49 = read(49)
local live50 = read(50)
local live51 = read(51)
local live52 = read(52)
local live53 = read(53)
local live54 = read(54)
local live55 = read(55)
local live56 = read(56)
local live57 = read(57)
local live58 = read(58)
local live59 = read(59)
local live60 = read(60)
local live61 = read(61)
local live62 = read(62)
local live63 = read(63)
local live64 = read(64)
local live65 = read(65)
local live66 = read(66)
local live67 = read(67)
local live68 = read(68)
local live69 = read(69)
local live70 = read(70)
local live71 = read(71)
local live72 = read(72)
local live73 = read(73)
local live74 = read(74)
local live75 = read(75)
local live76 = read(76)
local live77 = read(77)
local live78 = read(78)
local live79 = read(79)
local live80 = read(80)
local live81 = read(81)
local live82 = read(82)
local live83 = read(83)
local live84 = read(84)
local live85 = read(85)
local live86 = read(86)
local live87 = read(87)
local live88 = read(88)
local live89 = read(89)
local live90 = read(90)
local live91 = read(91)
local live92 = read(92)
local live93 = read(93)
local live94 = read(94)
local live95 = read(95)
local function lookup(tree, path)
    local cursor = tree
    for _, key in path do
        if type(cursor) ~= 'table' then return -77 end
        cursor = cursor[key]
    end
    return cursor
end
local tree = {a = {b = 42}}
local sum = 0
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print('sum', sum)
marker("exited exited2 exited3 exited4 exited5 exited6 exited7 exited8 exited9 exited10 exited11 exited12 exited13 exited14 exited15 exited16 exited17 exited18 exited19 exited20 exited21 exited22 exited23 exited24 exited25 exited26 exited27 exited28 exited29 exited30 exited31 exited32 exited33 exited34 exited35 exited36 exited37 exited38 exited39 exited40 exited41 exited42 exited43 exited44 exited45 exited46 exited47 exited48 exited49 exited50 exited51 exited52 exited53 exited54 exited55 exited56 exited57 exited58 exited59 exited60 exited61 exited62 exited63 exited64 exited65 exited66 exited67 exited68 exited69 exited70 exited71 exited72 exited73 exited74 exited75 exited76 exited77 exited78 exited79 exited80 exited81 exited82 exited83 exited84 exited85 exited86 exited87 exited88 exited89 exited90 exited91 exited92 exited93 exited94 exited95 exited96 exited97 exited98 exited99 exited100 exited101 exited102 exited103 exited104 exited105 exited106 exited107 exited108 exited109 exited110 exited111 exited112 exited113 exited114 exited115 exited116 exited117 exited118 exited119 exited120 exited121 exited122 exited123 exited124 exited125 exited126 exited127 exited128 exited129 exited130 exited131 exited132 exited133 exited134 exited135 exited136 exited137 exited138 exited139 exited140 exited141 exited142 exited143 exited144 exited145 exited146 exited147 exited148 exited149 exited150 exited151 exited152 exited153 exited154 exited155 exited156 exited157 exited158 exited159 exited160 exited161 exited162 exited163 exited164 exited165 exited166 exited167 exited168 exited169 exited170 exited171 exited172 exited173 exited174 exited175 exited176 exited177 exited178 exited179 exited180 exited181 exited182 exited183 exited184 exited185 exited186 exited187 exited188 exited189 exited190 exited191 exited192 exited193 exited194 exited195 exited196 exited197 exited198 exited199 exited200")
print('live', total(live1, live2, live3, live4, live5, live6, live7, live8, live9, live10, live11, live12, live13, live14, live15, live16, live17, live18, live19, live20, live21, live22, live23, live24, live25, live26, live27, live28, live29, live30, live31, live32, live33, live34, live35, live36, live37, live38, live39, live40, live41, live42, live43, live44, live45, live46, live47, live48, live49, live50, live51, live52, live53, live54, live55, live56, live57, live58, live59, live60, live61, live62, live63, live64, live65, live66, live67, live68, live69, live70, live71, live72, live73, live74, live75, live76, live77, live78, live79, live80, live81, live82, live83, live84, live85, live86, live87, live88, live89, live90, live91, live92, live93, live94, live95))

--== AO_WIP_FLAG_PRESSURE_32_no_tokens
-- Ledger row AO, instance AO-a (lead 2026-11-03 00:00; owner fix_p, next scope): rev_wip R3, a k3/s22 regression on
-- generic-loop pressure cases (the stable build's output runs). Source: rev_wip, branch archived-review commit
-- 1a95b3f209, tasks/rev_wip/out/pressure_regress.luau. Normal mode: the printed source exceeds the compiler limits.
-- Control: only the late string tokens change.
-- Actual generic-for skipped-tail flag pressure with late matching string tokens.
function read(x) return x end
function total(...) local s = 0 for _, n in {...} do s += n end return s end
function marker(s) print(#s) end
local live1 = read(1)
local live2 = read(2)
local live3 = read(3)
local live4 = read(4)
local live5 = read(5)
local live6 = read(6)
local live7 = read(7)
local live8 = read(8)
local live9 = read(9)
local live10 = read(10)
local live11 = read(11)
local live12 = read(12)
local live13 = read(13)
local live14 = read(14)
local live15 = read(15)
local live16 = read(16)
local live17 = read(17)
local live18 = read(18)
local live19 = read(19)
local live20 = read(20)
local live21 = read(21)
local live22 = read(22)
local live23 = read(23)
local live24 = read(24)
local live25 = read(25)
local live26 = read(26)
local live27 = read(27)
local live28 = read(28)
local live29 = read(29)
local live30 = read(30)
local live31 = read(31)
local live32 = read(32)
local live33 = read(33)
local live34 = read(34)
local live35 = read(35)
local live36 = read(36)
local live37 = read(37)
local live38 = read(38)
local live39 = read(39)
local live40 = read(40)
local live41 = read(41)
local live42 = read(42)
local live43 = read(43)
local live44 = read(44)
local live45 = read(45)
local live46 = read(46)
local live47 = read(47)
local live48 = read(48)
local live49 = read(49)
local live50 = read(50)
local live51 = read(51)
local live52 = read(52)
local live53 = read(53)
local live54 = read(54)
local live55 = read(55)
local live56 = read(56)
local live57 = read(57)
local live58 = read(58)
local live59 = read(59)
local live60 = read(60)
local live61 = read(61)
local live62 = read(62)
local live63 = read(63)
local live64 = read(64)
local live65 = read(65)
local live66 = read(66)
local live67 = read(67)
local live68 = read(68)
local live69 = read(69)
local live70 = read(70)
local live71 = read(71)
local live72 = read(72)
local live73 = read(73)
local live74 = read(74)
local live75 = read(75)
local live76 = read(76)
local live77 = read(77)
local live78 = read(78)
local live79 = read(79)
local live80 = read(80)
local live81 = read(81)
local live82 = read(82)
local live83 = read(83)
local live84 = read(84)
local live85 = read(85)
local live86 = read(86)
local live87 = read(87)
local live88 = read(88)
local live89 = read(89)
local live90 = read(90)
local live91 = read(91)
local live92 = read(92)
local live93 = read(93)
local live94 = read(94)
local live95 = read(95)
local function lookup(tree, path)
    local cursor = tree
    for _, key in path do
        if type(cursor) ~= 'table' then return -77 end
        cursor = cursor[key]
    end
    return cursor
end
local tree = {a = {b = 42}}
local sum = 0
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print('sum', sum)
marker("ordinary")
print('live', total(live1, live2, live3, live4, live5, live6, live7, live8, live9, live10, live11, live12, live13, live14, live15, live16, live17, live18, live19, live20, live21, live22, live23, live24, live25, live26, live27, live28, live29, live30, live31, live32, live33, live34, live35, live36, live37, live38, live39, live40, live41, live42, live43, live44, live45, live46, live47, live48, live49, live50, live51, live52, live53, live54, live55, live56, live57, live58, live59, live60, live61, live62, live63, live64, live65, live66, live67, live68, live69, live70, live71, live72, live73, live74, live75, live76, live77, live78, live79, live80, live81, live82, live83, live84, live85, live86, live87, live88, live89, live90, live91, live92, live93, live94, live95))

--== AO_WIP_FLAG_PRESSURE_32_split_call
-- Ledger row AO, instance AO-a (lead 2026-11-03 00:00; owner fix_p, next scope): rev_wip R3, a k3/s22 regression on
-- generic-loop pressure cases (the stable build's output runs). Source: rev_wip, branch archived-review commit
-- 1a95b3f209, tasks/rev_wip/out/pressure_regress.luau. Normal mode: the printed source exceeds the compiler limits.
-- Control: same final sum, but two narrower argument lists.
-- Actual generic-for skipped-tail flag pressure with late matching string tokens.
function read(x) return x end
function total(...) local s = 0 for _, n in {...} do s += n end return s end
function marker(s) print(#s) end
local live1 = read(1)
local live2 = read(2)
local live3 = read(3)
local live4 = read(4)
local live5 = read(5)
local live6 = read(6)
local live7 = read(7)
local live8 = read(8)
local live9 = read(9)
local live10 = read(10)
local live11 = read(11)
local live12 = read(12)
local live13 = read(13)
local live14 = read(14)
local live15 = read(15)
local live16 = read(16)
local live17 = read(17)
local live18 = read(18)
local live19 = read(19)
local live20 = read(20)
local live21 = read(21)
local live22 = read(22)
local live23 = read(23)
local live24 = read(24)
local live25 = read(25)
local live26 = read(26)
local live27 = read(27)
local live28 = read(28)
local live29 = read(29)
local live30 = read(30)
local live31 = read(31)
local live32 = read(32)
local live33 = read(33)
local live34 = read(34)
local live35 = read(35)
local live36 = read(36)
local live37 = read(37)
local live38 = read(38)
local live39 = read(39)
local live40 = read(40)
local live41 = read(41)
local live42 = read(42)
local live43 = read(43)
local live44 = read(44)
local live45 = read(45)
local live46 = read(46)
local live47 = read(47)
local live48 = read(48)
local live49 = read(49)
local live50 = read(50)
local live51 = read(51)
local live52 = read(52)
local live53 = read(53)
local live54 = read(54)
local live55 = read(55)
local live56 = read(56)
local live57 = read(57)
local live58 = read(58)
local live59 = read(59)
local live60 = read(60)
local live61 = read(61)
local live62 = read(62)
local live63 = read(63)
local live64 = read(64)
local live65 = read(65)
local live66 = read(66)
local live67 = read(67)
local live68 = read(68)
local live69 = read(69)
local live70 = read(70)
local live71 = read(71)
local live72 = read(72)
local live73 = read(73)
local live74 = read(74)
local live75 = read(75)
local live76 = read(76)
local live77 = read(77)
local live78 = read(78)
local live79 = read(79)
local live80 = read(80)
local live81 = read(81)
local live82 = read(82)
local live83 = read(83)
local live84 = read(84)
local live85 = read(85)
local live86 = read(86)
local live87 = read(87)
local live88 = read(88)
local live89 = read(89)
local live90 = read(90)
local live91 = read(91)
local live92 = read(92)
local live93 = read(93)
local live94 = read(94)
local live95 = read(95)
local function lookup(tree, path)
    local cursor = tree
    for _, key in path do
        if type(cursor) ~= 'table' then return -77 end
        cursor = cursor[key]
    end
    return cursor
end
local tree = {a = {b = 42}}
local sum = 0
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print(lookup(tree, {"a", "b"}))
print('sum', sum)
marker("exited exited2 exited3 exited4 exited5 exited6 exited7 exited8 exited9 exited10 exited11 exited12 exited13 exited14 exited15 exited16 exited17 exited18 exited19 exited20 exited21 exited22 exited23 exited24 exited25 exited26 exited27 exited28 exited29 exited30 exited31 exited32 exited33 exited34 exited35 exited36 exited37 exited38 exited39 exited40 exited41 exited42 exited43 exited44 exited45 exited46 exited47 exited48 exited49 exited50 exited51 exited52 exited53 exited54 exited55 exited56 exited57 exited58 exited59 exited60 exited61 exited62 exited63 exited64 exited65 exited66 exited67 exited68 exited69 exited70 exited71 exited72 exited73 exited74 exited75 exited76 exited77 exited78 exited79 exited80 exited81 exited82 exited83 exited84 exited85 exited86 exited87 exited88 exited89 exited90 exited91 exited92 exited93 exited94 exited95 exited96 exited97 exited98 exited99 exited100 exited101 exited102 exited103 exited104 exited105 exited106 exited107 exited108 exited109 exited110 exited111 exited112 exited113 exited114 exited115 exited116 exited117 exited118 exited119 exited120 exited121 exited122 exited123 exited124 exited125 exited126 exited127 exited128 exited129 exited130 exited131 exited132 exited133 exited134 exited135 exited136 exited137 exited138 exited139 exited140 exited141 exited142 exited143 exited144 exited145 exited146 exited147 exited148 exited149 exited150 exited151 exited152 exited153 exited154 exited155 exited156 exited157 exited158 exited159 exited160 exited161 exited162 exited163 exited164 exited165 exited166 exited167 exited168 exited169 exited170 exited171 exited172 exited173 exited174 exited175 exited176 exited177 exited178 exited179 exited180 exited181 exited182 exited183 exited184 exited185 exited186 exited187 exited188 exited189 exited190 exited191 exited192 exited193 exited194 exited195 exited196 exited197 exited198 exited199 exited200")
print('live', total(live1, live2, live3, live4, live5, live6, live7, live8, live9, live10, live11, live12, live13, live14, live15, live16, live17, live18, live19, live20, live21, live22, live23, live24, live25, live26, live27, live28, live29, live30, live31, live32, live33, live34, live35, live36, live37, live38, live39, live40, live41, live42, live43, live44, live45, live46, live47) + total(live48, live49, live50, live51, live52, live53, live54, live55, live56, live57, live58, live59, live60, live61, live62, live63, live64, live65, live66, live67, live68, live69, live70, live71, live72, live73, live74, live75, live76, live77, live78, live79, live80, live81, live82, live83, live84, live85, live86, live87, live88, live89, live90, live91, live92, live93, live94, live95))

--== AO_RV_T17_200_params_while_trigger
-- Ledger row AO, instance AO-b (lead 2026-11-03 00:00; owner fix_p, next scope): rev_fix_p PRE2 -- `local cond` /
-- `local v3` added at 199-200 locals. Source: rev_fix_p, branch archived-review commit 5d60f5e,
-- tasks/rev_fix_p/out/review_tests.luau.
-- 200 parameters (the local limit): no other local fits; P trigger in a while loop; params captured and written
local function g(n)
	return n // 7
end
local Iter = setmetatable({}, {__iter = function(t)
	local i = 0
	return function()
		i += 1
		if i <= 3 then
			return i, i * i
		end
	end
end})
local fs = {}
local big
big = function(p0, p1, p2, p3, p4, p5, p6, p7, p8, p9, p10, p11, p12, p13, p14, p15, p16, p17, p18, p19, p20, p21, p22, p23, p24, p25, p26, p27, p28, p29, p30, p31, p32, p33, p34, p35, p36, p37, p38, p39, p40, p41, p42, p43, p44, p45, p46, p47, p48, p49, p50, p51, p52, p53, p54, p55, p56, p57, p58, p59, p60, p61, p62, p63, p64, p65, p66, p67, p68, p69, p70, p71, p72, p73, p74, p75, p76, p77, p78, p79, p80, p81, p82, p83, p84, p85, p86, p87, p88, p89, p90, p91, p92, p93, p94, p95, p96, p97, p98, p99, p100, p101, p102, p103, p104, p105, p106, p107, p108, p109, p110, p111, p112, p113, p114, p115, p116, p117, p118, p119, p120, p121, p122, p123, p124, p125, p126, p127, p128, p129, p130, p131, p132, p133, p134, p135, p136, p137, p138, p139, p140, p141, p142, p143, p144, p145, p146, p147, p148, p149, p150, p151, p152, p153, p154, p155, p156, p157, p158, p159, p160, p161, p162, p163, p164, p165, p166, p167, p168, p169, p170, p171, p172, p173, p174, p175, p176, p177, p178, p179, p180, p181, p182, p183, p184, p185, p186, p187, p188, p189, p190, p191, p192, p193, p194, p195, p196, p197, p198, p199)
	p0 = 0
	while p0 < 4 do
		p0 += 1
		if p0 == 9 or (if p3 ~= p0 then p0 else p5) > g(20) then
			print("then", p0)
			fs[#fs + 1] = function()
				return p199 + p0
			end
		elseif p0 == 2 then
			print("elseif", p0)
		end
		print("after", p0, p1 + p198)
	end
	p1 = p1 + 1000
	return p0, p1, p199, fs[1] and fs[1]()
end
print(pcall(big, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198, 199))
print(fs[1] and fs[1](), #fs)

--== AO_RV_T18_199_params_numeric_and_generic_for
-- Ledger row AO, instance AO-b (lead 2026-11-03 00:00; owner fix_p, next scope): rev_fix_p PRE2 -- `local cond` /
-- `local v3` added at 199-200 locals. Source: rev_fix_p, branch archived-review commit 5d60f5e,
-- tasks/rev_fix_p/out/review_tests.luau.
-- 199 parameters + one loop variable at a time: numeric for with string/variable bounds and a generic for over __iter
local function g(n)
	return n // 7
end
local Iter = setmetatable({}, {__iter = function(t)
	local i = 0
	return function()
		i += 1
		if i <= 3 then
			return i, i * i
		end
	end
end})
local big
big = function(p0, p1, p2, p3, p4, p5, p6, p7, p8, p9, p10, p11, p12, p13, p14, p15, p16, p17, p18, p19, p20, p21, p22, p23, p24, p25, p26, p27, p28, p29, p30, p31, p32, p33, p34, p35, p36, p37, p38, p39, p40, p41, p42, p43, p44, p45, p46, p47, p48, p49, p50, p51, p52, p53, p54, p55, p56, p57, p58, p59, p60, p61, p62, p63, p64, p65, p66, p67, p68, p69, p70, p71, p72, p73, p74, p75, p76, p77, p78, p79, p80, p81, p82, p83, p84, p85, p86, p87, p88, p89, p90, p91, p92, p93, p94, p95, p96, p97, p98, p99, p100, p101, p102, p103, p104, p105, p106, p107, p108, p109, p110, p111, p112, p113, p114, p115, p116, p117, p118, p119, p120, p121, p122, p123, p124, p125, p126, p127, p128, p129, p130, p131, p132, p133, p134, p135, p136, p137, p138, p139, p140, p141, p142, p143, p144, p145, p146, p147, p148, p149, p150, p151, p152, p153, p154, p155, p156, p157, p158, p159, p160, p161, p162, p163, p164, p165, p166, p167, p168, p169, p170, p171, p172, p173, p174, p175, p176, p177, p178, p179, p180, p181, p182, p183, p184, p185, p186, p187, p188, p189, p190, p191, p192, p193, p194, p195, p196, p197, p198)
	for k = p1, p4 do
		if k == 9 or (if p3 ~= k then k else p5) > g(20) then
			print("then", k)
		elseif k == 2 then
			print("elseif", k)
		end
		print("after", k)
	end
	for i in Iter do
		p0 += i * 2
	end
	for k = p7, p2, -p1 do
		p0 += k
	end
	return p0, p198
end
print(pcall(big, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198))
print(pcall(big, 0, "1", 2, 2, "4", 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198))

--== AO_RV_T19_199_params_vararg
-- Ledger row AO, instance AO-b (lead 2026-11-03 00:00; owner fix_p, next scope): rev_fix_p PRE2 -- `local cond` /
-- `local v3` added at 199-200 locals. Source: rev_fix_p, branch archived-review commit 5d60f5e,
-- tasks/rev_fix_p/out/review_tests.luau.
-- 199 named parameters plus `...`: select("#", ...) and ... must see only the extra arguments
local function g(n)
	return n // 7
end
local Iter = setmetatable({}, {__iter = function(t)
	local i = 0
	return function()
		i += 1
		if i <= 3 then
			return i, i * i
		end
	end
end})
local big
big = function(p0, p1, p2, p3, p4, p5, p6, p7, p8, p9, p10, p11, p12, p13, p14, p15, p16, p17, p18, p19, p20, p21, p22, p23, p24, p25, p26, p27, p28, p29, p30, p31, p32, p33, p34, p35, p36, p37, p38, p39, p40, p41, p42, p43, p44, p45, p46, p47, p48, p49, p50, p51, p52, p53, p54, p55, p56, p57, p58, p59, p60, p61, p62, p63, p64, p65, p66, p67, p68, p69, p70, p71, p72, p73, p74, p75, p76, p77, p78, p79, p80, p81, p82, p83, p84, p85, p86, p87, p88, p89, p90, p91, p92, p93, p94, p95, p96, p97, p98, p99, p100, p101, p102, p103, p104, p105, p106, p107, p108, p109, p110, p111, p112, p113, p114, p115, p116, p117, p118, p119, p120, p121, p122, p123, p124, p125, p126, p127, p128, p129, p130, p131, p132, p133, p134, p135, p136, p137, p138, p139, p140, p141, p142, p143, p144, p145, p146, p147, p148, p149, p150, p151, p152, p153, p154, p155, p156, p157, p158, p159, p160, p161, p162, p163, p164, p165, p166, p167, p168, p169, p170, p171, p172, p173, p174, p175, p176, p177, p178, p179, p180, p181, p182, p183, p184, p185, p186, p187, p188, p189, p190, p191, p192, p193, p194, p195, p196, p197, p198, ...)
	p0 = 0
	while p0 < 4 do
		p0 += 1
		if p0 == 9 or (if p3 ~= p0 then p0 else p5) > g(20) then
			print("then", p0, select("#", ...))
		elseif p0 == 2 then
			print("elseif", p0)
		end
		print("after", p0, ...)
	end
	return select("#", ...), ...
end
print(big(0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198, "a", nil, "c", nil))
print(big(0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198))

--== AO_RV_PRE4_pressure_202_block_local_kept_live
-- Ledger row AO, instance AO-c (lead 2026-11-03 00:00; owner fix_p, next scope): rev_fix_p PRE4 -- a dropped
-- `do local t = {...} end` scope keeps t live and overflows 255 registers (gen_pressure seeds 200-999: k5 fails 120/2400).
-- Source: rev_fix_p, branch archived-review commit 5d60f5e, tasks/rev_fix_p/out/review_tests.luau.
-- pre-existing (k5 NORMAL mode, O0g0/O1g1/O2g2): the structured print drops `do local t = {...} ... end`, t stays live through a CONCAT chain at the register limit -> recompile `Out of registers` (gen_pressure seed 202)
local function g(n)
	return n // 7
end
local function cnt(...)
	local s = 0
	for i = 1, select("#", ...) do
		local v = select(i, ...)
		s += type(v) == "number" and v or #tostring(v)
	end
	return select("#", ...), s
end
local M = {}
M.__index = M
function M:sum(...)
	return select("#", ...) + (self.base or 0)
end
local big
big = function(a, b)
	local x0, x1, x2, x3, x4, x5, x6, x7, x8, x9 = a + 0, a + 1, a + 2, tonumber("2"), a + 4, tonumber("5"), a + 6, a + 7, a + 8, a + 9
	local x10, x11, x12, x13, x14, x15, x16, x17, x18, x19 = a + 10, a + 11, a + 12, a + 13, a + 14, a + 15, a + 16, a + 17, a + 18, a + 19
	local x20, x21, x22, x23, x24, x25, x26, x27, x28, x29 = a + 20, a + 21, a + 22, a + 23, a + 24, a + 25, a + 26, a + 27, a + 28, a + 29
	local x30, x31, x32, x33, x34, x35, x36, x37, x38, x39 = a + 30, a + 31, a + 32, a + 33, a + 34, a + 35, a + 36, a + 37, a + 38, a + 39
	local x40, x41, x42, x43, x44, x45, x46, x47, x48, x49 = a + 40, a + 41, a + 42, a + 43, a + 44, a + 45, a + 46, a + 47, a + 48, a + 49
	local x50, x51, x52, x53, x54, x55, x56, x57, x58, x59 = a + 50, a + 51, a + 52, a + 53, a + 54, a + 55, a + 56, a + 57, a + 58, a + 59
	local x60, x61, x62, x63, x64, x65, x66, x67, x68, x69 = a + 60, a + 61, a + 62, a + 63, a + 64, a + 65, a + 66, a + 67, a + 68, a + 69
	local x70, x71, x72, x73, x74, x75, x76, x77, x78, x79 = a + 70, a + 71, a + 72, a + 73, a + 74, a + 75, a + 76, a + 77, a + 78, a + 79
	local x80, x81, x82, x83, x84, x85, x86, x87, x88, x89 = a + 80, a + 81, a + 82, a + 83, a + 84, a + 85, a + 86, a + 87, a + 88, a + 89
	local x90, x91, x92, x93, x94, x95, x96, x97, x98, x99 = a + 90, a + 91, a + 92, a + 93, a + 94, a + 95, a + 96, a + 97, a + 98, a + 99
	local x100, x101, x102, x103, x104, x105, x106, x107, x108, x109 = a + 100, a + 101, a + 102, a + 103, a + 104, a + 105, a + 106, a + 107, a + 108, a + 109
	local x110, x111, x112, x113, x114, x115, x116, x117, x118, x119 = a + 110, a + 111, a + 112, a + 113, a + 114, a + 115, a + 116, a + 117, a + 118, a + 119
	local x120, x121, x122, x123, x124, x125, x126, x127, x128, x129 = a + 120, a + 121, a + 122, a + 123, a + 124, a + 125, a + 126, a + 127, a + 128, a + 129
	local x130, x131, x132, x133, x134, x135, x136, x137 = a + 130, a + 131, a + 132, a + 133, a + 134, a + 135, a + 136, a + 137
	local obj = setmetatable({base = x1}, M)
	local acc = 0
	for k = 1, 3 do
		acc += obj:sum(x50, g(x113), g(x135), g(x60), g(x49), x83, x108, g(x63), g(x120), x69, g(x9), x66, x54, x91, x50, x78, g(x74), g(x62), g(x49), g(x133), x89, g(x89), g(x50), g(x20), g(x26), g(x64))
		obj.f0, obj.f1, obj.f2, obj.f3, obj.f4, obj.f5, obj.f6, obj.f7, obj.f8, obj.f9, obj.f10, obj.f11, obj.f12, obj.f13, obj.f14, obj.f15, obj.f16, obj.f17, obj.f18, obj.f19, obj.f20, obj.f21, obj.f22, obj.f23, obj.f24, obj.f25, obj.f26, obj.f27, obj.f28, obj.f29, obj.f30, obj.f31, obj.f32, obj.f33, obj.f34, obj.f35, obj.f36, obj.f37, obj.f38, obj.f39, obj.f40, obj.f41, obj.f42, obj.f43, obj.f44, obj.f45, obj.f46, obj.f47, obj.f48, obj.f49, obj.f50, obj.f51, obj.f52, obj.f53, obj.f54, obj.f55, obj.f56, obj.f57, obj.f58, obj.f59 = g(x47), x34, g(x44), x113, x6, x48, g(x22), g(x1), x49, g(x105), g(x65), x127, x120, g(x116), x59, g(x10), g(x80), g(x124), x79, g(x25), x126, g(x62), g(x30), g(x94), x119, g(x121), x87, g(x21), x65, x77, x113, g(x73), x51, x101, g(x77), x81, g(x12), g(x32), g(x109), g(x48), g(x105), g(x60), g(x0), x55, x88, x16, x85, x93, g(x97), g(x97), x136, x22, x56, g(x107), x124, g(x23), g(x13), g(x87), x52, x93
		acc += obj.f0 + obj.f59
		do
			local t = {g(x133), g(x92), [x60 + 1000] = g(x111), g(x93), [x53 + 1000] = g(x90), [x132 + 1000] = g(x134), [x61 + 1000] = g(x32), x70, g(x107), x59, [x97 + 1000] = g(x74), x131, x4, g(x1), k14 = x100, x40, k16 = x102, x34, x112, [x37 + 1000] = g(x79), [x110 + 1000] = g(x29), g(x108), k22 = x117, [x87 + 1000] = g(x47), x29, [x103 + 1000] = g(x57), g(x43), [x135 + 1000] = g(x108), [x66 + 1000] = g(x121), x0, x101, x125, [x10 + 1000] = g(x62), g(x82), [x93 + 1000] = g(x42), x107, x104, g(x85), k38 = x57, x131, x79, k41 = x71, [x77 + 1000] = g(x55), x82}
			acc += #t + (t.k1 or 0)
		end
		acc += #(tostring(g(x2)) .. x120 .. "s" .. x19 .. "s" .. x48 .. x7 .. "s" .. "s" .. x30 .. tostring(g(x26)) .. "s" .. x37 .. "s" .. "s" .. x92 .. tostring(g(x13)) .. tostring(g(x108)) .. tostring(g(x78)) .. "s" .. tostring(g(x121)) .. x0 .. x7 .. "s" .. "s" .. "s" .. tostring(g(x110)) .. "s" .. tostring(g(x114)) .. x32 .. tostring(g(x45)) .. x130 .. "s" .. tostring(g(x38)) .. "s" .. "s" .. "s" .. tostring(g(x0)) .. tostring(g(x50)) .. "s" .. "s" .. tostring(g(x137)) .. "s" .. "s" .. "s" .. x45 .. x119 .. x85 .. tostring(g(x71)) .. tostring(g(x110)) .. tostring(g(x103)) .. tostring(g(x73)) .. x73 .. tostring(g(x8)) .. x77 .. "s" .. x31 .. "s" .. tostring(g(x60)) .. tostring(g(x99)) .. tostring(g(x111)) .. "s" .. tostring(g(x126)) .. tostring(g(x24)) .. "s" .. x91 .. tostring(g(x125)) .. "s" .. x7 .. "s" .. x118 .. "s" .. tostring(g(x90)) .. "s" .. tostring(g(x99)) .. "s" .. x135 .. "s" .. "s" .. "s" .. x21)
		acc += obj:sum(g(x47), x93, g(x52), g(x104), x71, x93, g(x51), x71, x7, x47, g(x88), x111, x94, g(x25), g(x61), x24, x119, x64, x109, g(x70), g(x127), x28, g(x102), g(x114), x98, x30, g(x104), g(x76), g(x35), g(x59), g(x17), g(x76), x47, x11, g(x77), g(x128), g(x4), g(x9), x117, x105, g(x81), x129, x69, x100, x32, g(x28), x65, g(x133), g(x42), g(x23), x105, g(x27), g(x27), g(x111), g(x40), g(x103), g(x50), x33, g(x0), x26, g(x135), x111, x37, x123, x86, x0, x113, g(x55), x0, g(x11), x100, x92, g(x47), g(x2), x102, x0, g(x17), x20, g(x75), x18, g(x46), g(x133), x105, x111, x57, x89, x123, g(x53), x84, g(x85), g(x111), g(x134), x137, g(x130), x136, x118, g(x116), x2, x117, g(x0), x120, x65, g(x41), x33)
		if k == 9 or (if x3 ~= k then k else x5) > g(20) then
			print("then", k)
		elseif k == 2 then
			print("elseif", k)
		end
		print("after", k, acc)
	end
	return acc, x0, x137
end
print(pcall(big, 0, 1))

--== AO-g_BND_S200_199_same_scope_K194_W2
-- limit guard boundary: base form 199 active locals at the peak, CO form 200 (1 same-scope split(s))
local function f(n)
	local a1 = {n + 1}
	local a2 = {n + 2}
	local a3 = {n + 3}
	local a4 = {n + 4}
	local a5 = {n + 5}
	local a6 = {n + 6}
	local a7 = {n + 7}
	local a8 = {n + 8}
	local a9 = {n + 9}
	local a10 = {n + 10}
	local a11 = {n + 11}
	local a12 = {n + 12}
	local a13 = {n + 13}
	local a14 = {n + 14}
	local a15 = {n + 15}
	local a16 = {n + 16}
	local a17 = {n + 17}
	local a18 = {n + 18}
	local a19 = {n + 19}
	local a20 = {n + 20}
	local a21 = {n + 21}
	local a22 = {n + 22}
	local a23 = {n + 23}
	local a24 = {n + 24}
	local a25 = {n + 25}
	local a26 = {n + 26}
	local a27 = {n + 27}
	local a28 = {n + 28}
	local a29 = {n + 29}
	local a30 = {n + 30}
	local a31 = {n + 31}
	local a32 = {n + 32}
	local a33 = {n + 33}
	local a34 = {n + 34}
	local a35 = {n + 35}
	local a36 = {n + 36}
	local a37 = {n + 37}
	local a38 = {n + 38}
	local a39 = {n + 39}
	local a40 = {n + 40}
	local a41 = {n + 41}
	local a42 = {n + 42}
	local a43 = {n + 43}
	local a44 = {n + 44}
	local a45 = {n + 45}
	local a46 = {n + 46}
	local a47 = {n + 47}
	local a48 = {n + 48}
	local a49 = {n + 49}
	local a50 = {n + 50}
	local a51 = {n + 51}
	local a52 = {n + 52}
	local a53 = {n + 53}
	local a54 = {n + 54}
	local a55 = {n + 55}
	local a56 = {n + 56}
	local a57 = {n + 57}
	local a58 = {n + 58}
	local a59 = {n + 59}
	local a60 = {n + 60}
	local a61 = {n + 61}
	local a62 = {n + 62}
	local a63 = {n + 63}
	local a64 = {n + 64}
	local a65 = {n + 65}
	local a66 = {n + 66}
	local a67 = {n + 67}
	local a68 = {n + 68}
	local a69 = {n + 69}
	local a70 = {n + 70}
	local a71 = {n + 71}
	local a72 = {n + 72}
	local a73 = {n + 73}
	local a74 = {n + 74}
	local a75 = {n + 75}
	local a76 = {n + 76}
	local a77 = {n + 77}
	local a78 = {n + 78}
	local a79 = {n + 79}
	local a80 = {n + 80}
	local a81 = {n + 81}
	local a82 = {n + 82}
	local a83 = {n + 83}
	local a84 = {n + 84}
	local a85 = {n + 85}
	local a86 = {n + 86}
	local a87 = {n + 87}
	local a88 = {n + 88}
	local a89 = {n + 89}
	local a90 = {n + 90}
	local a91 = {n + 91}
	local a92 = {n + 92}
	local a93 = {n + 93}
	local a94 = {n + 94}
	local a95 = {n + 95}
	local a96 = {n + 96}
	local a97 = {n + 97}
	local a98 = {n + 98}
	local a99 = {n + 99}
	local a100 = {n + 100}
	local a101 = {n + 101}
	local a102 = {n + 102}
	local a103 = {n + 103}
	local a104 = {n + 104}
	local a105 = {n + 105}
	local a106 = {n + 106}
	local a107 = {n + 107}
	local a108 = {n + 108}
	local a109 = {n + 109}
	local a110 = {n + 110}
	local a111 = {n + 111}
	local a112 = {n + 112}
	local a113 = {n + 113}
	local a114 = {n + 114}
	local a115 = {n + 115}
	local a116 = {n + 116}
	local a117 = {n + 117}
	local a118 = {n + 118}
	local a119 = {n + 119}
	local a120 = {n + 120}
	local a121 = {n + 121}
	local a122 = {n + 122}
	local a123 = {n + 123}
	local a124 = {n + 124}
	local a125 = {n + 125}
	local a126 = {n + 126}
	local a127 = {n + 127}
	local a128 = {n + 128}
	local a129 = {n + 129}
	local a130 = {n + 130}
	local a131 = {n + 131}
	local a132 = {n + 132}
	local a133 = {n + 133}
	local a134 = {n + 134}
	local a135 = {n + 135}
	local a136 = {n + 136}
	local a137 = {n + 137}
	local a138 = {n + 138}
	local a139 = {n + 139}
	local a140 = {n + 140}
	local a141 = {n + 141}
	local a142 = {n + 142}
	local a143 = {n + 143}
	local a144 = {n + 144}
	local a145 = {n + 145}
	local a146 = {n + 146}
	local a147 = {n + 147}
	local a148 = {n + 148}
	local a149 = {n + 149}
	local a150 = {n + 150}
	local a151 = {n + 151}
	local a152 = {n + 152}
	local a153 = {n + 153}
	local a154 = {n + 154}
	local a155 = {n + 155}
	local a156 = {n + 156}
	local a157 = {n + 157}
	local a158 = {n + 158}
	local a159 = {n + 159}
	local a160 = {n + 160}
	local a161 = {n + 161}
	local a162 = {n + 162}
	local a163 = {n + 163}
	local a164 = {n + 164}
	local a165 = {n + 165}
	local a166 = {n + 166}
	local a167 = {n + 167}
	local a168 = {n + 168}
	local a169 = {n + 169}
	local a170 = {n + 170}
	local a171 = {n + 171}
	local a172 = {n + 172}
	local a173 = {n + 173}
	local a174 = {n + 174}
	local a175 = {n + 175}
	local a176 = {n + 176}
	local a177 = {n + 177}
	local a178 = {n + 178}
	local a179 = {n + 179}
	local a180 = {n + 180}
	local a181 = {n + 181}
	local a182 = {n + 182}
	local a183 = {n + 183}
	local a184 = {n + 184}
	local a185 = {n + 185}
	local a186 = {n + 186}
	local a187 = {n + 187}
	local a188 = {n + 188}
	local a189 = {n + 189}
	local a190 = {n + 190}
	local a191 = {n + 191}
	local a192 = {n + 192}
	local a193 = {n + 193}
	local a194 = {n + 194}
	local t = {}
	t.x = n
	local b1 = {}
	b1.y = t.x + 1
	t = {}
	t.x = n * 2
	local function set(v) t = v end
	set({x = t.x + 1})
	local s = b1.y + t.x + (if set then 0 else 1)
	s += a1[1]
	s += a2[1]
	s += a3[1]
	s += a4[1]
	s += a5[1]
	s += a6[1]
	s += a7[1]
	s += a8[1]
	s += a9[1]
	s += a10[1]
	s += a11[1]
	s += a12[1]
	s += a13[1]
	s += a14[1]
	s += a15[1]
	s += a16[1]
	s += a17[1]
	s += a18[1]
	s += a19[1]
	s += a20[1]
	s += a21[1]
	s += a22[1]
	s += a23[1]
	s += a24[1]
	s += a25[1]
	s += a26[1]
	s += a27[1]
	s += a28[1]
	s += a29[1]
	s += a30[1]
	s += a31[1]
	s += a32[1]
	s += a33[1]
	s += a34[1]
	s += a35[1]
	s += a36[1]
	s += a37[1]
	s += a38[1]
	s += a39[1]
	s += a40[1]
	s += a41[1]
	s += a42[1]
	s += a43[1]
	s += a44[1]
	s += a45[1]
	s += a46[1]
	s += a47[1]
	s += a48[1]
	s += a49[1]
	s += a50[1]
	s += a51[1]
	s += a52[1]
	s += a53[1]
	s += a54[1]
	s += a55[1]
	s += a56[1]
	s += a57[1]
	s += a58[1]
	s += a59[1]
	s += a60[1]
	s += a61[1]
	s += a62[1]
	s += a63[1]
	s += a64[1]
	s += a65[1]
	s += a66[1]
	s += a67[1]
	s += a68[1]
	s += a69[1]
	s += a70[1]
	s += a71[1]
	s += a72[1]
	s += a73[1]
	s += a74[1]
	s += a75[1]
	s += a76[1]
	s += a77[1]
	s += a78[1]
	s += a79[1]
	s += a80[1]
	s += a81[1]
	s += a82[1]
	s += a83[1]
	s += a84[1]
	s += a85[1]
	s += a86[1]
	s += a87[1]
	s += a88[1]
	s += a89[1]
	s += a90[1]
	s += a91[1]
	s += a92[1]
	s += a93[1]
	s += a94[1]
	s += a95[1]
	s += a96[1]
	s += a97[1]
	s += a98[1]
	s += a99[1]
	s += a100[1]
	s += a101[1]
	s += a102[1]
	s += a103[1]
	s += a104[1]
	s += a105[1]
	s += a106[1]
	s += a107[1]
	s += a108[1]
	s += a109[1]
	s += a110[1]
	s += a111[1]
	s += a112[1]
	s += a113[1]
	s += a114[1]
	s += a115[1]
	s += a116[1]
	s += a117[1]
	s += a118[1]
	s += a119[1]
	s += a120[1]
	s += a121[1]
	s += a122[1]
	s += a123[1]
	s += a124[1]
	s += a125[1]
	s += a126[1]
	s += a127[1]
	s += a128[1]
	s += a129[1]
	s += a130[1]
	s += a131[1]
	s += a132[1]
	s += a133[1]
	s += a134[1]
	s += a135[1]
	s += a136[1]
	s += a137[1]
	s += a138[1]
	s += a139[1]
	s += a140[1]
	s += a141[1]
	s += a142[1]
	s += a143[1]
	s += a144[1]
	s += a145[1]
	s += a146[1]
	s += a147[1]
	s += a148[1]
	s += a149[1]
	s += a150[1]
	s += a151[1]
	s += a152[1]
	s += a153[1]
	s += a154[1]
	s += a155[1]
	s += a156[1]
	s += a157[1]
	s += a158[1]
	s += a159[1]
	s += a160[1]
	s += a161[1]
	s += a162[1]
	s += a163[1]
	s += a164[1]
	s += a165[1]
	s += a166[1]
	s += a167[1]
	s += a168[1]
	s += a169[1]
	s += a170[1]
	s += a171[1]
	s += a172[1]
	s += a173[1]
	s += a174[1]
	s += a175[1]
	s += a176[1]
	s += a177[1]
	s += a178[1]
	s += a179[1]
	s += a180[1]
	s += a181[1]
	s += a182[1]
	s += a183[1]
	s += a184[1]
	s += a185[1]
	s += a186[1]
	s += a187[1]
	s += a188[1]
	s += a189[1]
	s += a190[1]
	s += a191[1]
	s += a192[1]
	s += a193[1]
	s += a194[1]
	return s
end
print(f(3))
print(f(10))

--== AO-g_BND_S201_200_same_scope_K195_W2
-- limit guard boundary: base form 200 active locals at the peak, CO form 201 (1 same-scope split(s))
local function f(n)
	local a1 = {n + 1}
	local a2 = {n + 2}
	local a3 = {n + 3}
	local a4 = {n + 4}
	local a5 = {n + 5}
	local a6 = {n + 6}
	local a7 = {n + 7}
	local a8 = {n + 8}
	local a9 = {n + 9}
	local a10 = {n + 10}
	local a11 = {n + 11}
	local a12 = {n + 12}
	local a13 = {n + 13}
	local a14 = {n + 14}
	local a15 = {n + 15}
	local a16 = {n + 16}
	local a17 = {n + 17}
	local a18 = {n + 18}
	local a19 = {n + 19}
	local a20 = {n + 20}
	local a21 = {n + 21}
	local a22 = {n + 22}
	local a23 = {n + 23}
	local a24 = {n + 24}
	local a25 = {n + 25}
	local a26 = {n + 26}
	local a27 = {n + 27}
	local a28 = {n + 28}
	local a29 = {n + 29}
	local a30 = {n + 30}
	local a31 = {n + 31}
	local a32 = {n + 32}
	local a33 = {n + 33}
	local a34 = {n + 34}
	local a35 = {n + 35}
	local a36 = {n + 36}
	local a37 = {n + 37}
	local a38 = {n + 38}
	local a39 = {n + 39}
	local a40 = {n + 40}
	local a41 = {n + 41}
	local a42 = {n + 42}
	local a43 = {n + 43}
	local a44 = {n + 44}
	local a45 = {n + 45}
	local a46 = {n + 46}
	local a47 = {n + 47}
	local a48 = {n + 48}
	local a49 = {n + 49}
	local a50 = {n + 50}
	local a51 = {n + 51}
	local a52 = {n + 52}
	local a53 = {n + 53}
	local a54 = {n + 54}
	local a55 = {n + 55}
	local a56 = {n + 56}
	local a57 = {n + 57}
	local a58 = {n + 58}
	local a59 = {n + 59}
	local a60 = {n + 60}
	local a61 = {n + 61}
	local a62 = {n + 62}
	local a63 = {n + 63}
	local a64 = {n + 64}
	local a65 = {n + 65}
	local a66 = {n + 66}
	local a67 = {n + 67}
	local a68 = {n + 68}
	local a69 = {n + 69}
	local a70 = {n + 70}
	local a71 = {n + 71}
	local a72 = {n + 72}
	local a73 = {n + 73}
	local a74 = {n + 74}
	local a75 = {n + 75}
	local a76 = {n + 76}
	local a77 = {n + 77}
	local a78 = {n + 78}
	local a79 = {n + 79}
	local a80 = {n + 80}
	local a81 = {n + 81}
	local a82 = {n + 82}
	local a83 = {n + 83}
	local a84 = {n + 84}
	local a85 = {n + 85}
	local a86 = {n + 86}
	local a87 = {n + 87}
	local a88 = {n + 88}
	local a89 = {n + 89}
	local a90 = {n + 90}
	local a91 = {n + 91}
	local a92 = {n + 92}
	local a93 = {n + 93}
	local a94 = {n + 94}
	local a95 = {n + 95}
	local a96 = {n + 96}
	local a97 = {n + 97}
	local a98 = {n + 98}
	local a99 = {n + 99}
	local a100 = {n + 100}
	local a101 = {n + 101}
	local a102 = {n + 102}
	local a103 = {n + 103}
	local a104 = {n + 104}
	local a105 = {n + 105}
	local a106 = {n + 106}
	local a107 = {n + 107}
	local a108 = {n + 108}
	local a109 = {n + 109}
	local a110 = {n + 110}
	local a111 = {n + 111}
	local a112 = {n + 112}
	local a113 = {n + 113}
	local a114 = {n + 114}
	local a115 = {n + 115}
	local a116 = {n + 116}
	local a117 = {n + 117}
	local a118 = {n + 118}
	local a119 = {n + 119}
	local a120 = {n + 120}
	local a121 = {n + 121}
	local a122 = {n + 122}
	local a123 = {n + 123}
	local a124 = {n + 124}
	local a125 = {n + 125}
	local a126 = {n + 126}
	local a127 = {n + 127}
	local a128 = {n + 128}
	local a129 = {n + 129}
	local a130 = {n + 130}
	local a131 = {n + 131}
	local a132 = {n + 132}
	local a133 = {n + 133}
	local a134 = {n + 134}
	local a135 = {n + 135}
	local a136 = {n + 136}
	local a137 = {n + 137}
	local a138 = {n + 138}
	local a139 = {n + 139}
	local a140 = {n + 140}
	local a141 = {n + 141}
	local a142 = {n + 142}
	local a143 = {n + 143}
	local a144 = {n + 144}
	local a145 = {n + 145}
	local a146 = {n + 146}
	local a147 = {n + 147}
	local a148 = {n + 148}
	local a149 = {n + 149}
	local a150 = {n + 150}
	local a151 = {n + 151}
	local a152 = {n + 152}
	local a153 = {n + 153}
	local a154 = {n + 154}
	local a155 = {n + 155}
	local a156 = {n + 156}
	local a157 = {n + 157}
	local a158 = {n + 158}
	local a159 = {n + 159}
	local a160 = {n + 160}
	local a161 = {n + 161}
	local a162 = {n + 162}
	local a163 = {n + 163}
	local a164 = {n + 164}
	local a165 = {n + 165}
	local a166 = {n + 166}
	local a167 = {n + 167}
	local a168 = {n + 168}
	local a169 = {n + 169}
	local a170 = {n + 170}
	local a171 = {n + 171}
	local a172 = {n + 172}
	local a173 = {n + 173}
	local a174 = {n + 174}
	local a175 = {n + 175}
	local a176 = {n + 176}
	local a177 = {n + 177}
	local a178 = {n + 178}
	local a179 = {n + 179}
	local a180 = {n + 180}
	local a181 = {n + 181}
	local a182 = {n + 182}
	local a183 = {n + 183}
	local a184 = {n + 184}
	local a185 = {n + 185}
	local a186 = {n + 186}
	local a187 = {n + 187}
	local a188 = {n + 188}
	local a189 = {n + 189}
	local a190 = {n + 190}
	local a191 = {n + 191}
	local a192 = {n + 192}
	local a193 = {n + 193}
	local a194 = {n + 194}
	local a195 = {n + 195}
	local t = {}
	t.x = n
	local b1 = {}
	b1.y = t.x + 1
	t = {}
	t.x = n * 2
	local function set(v) t = v end
	set({x = t.x + 1})
	local s = b1.y + t.x + (if set then 0 else 1)
	s += a1[1]
	s += a2[1]
	s += a3[1]
	s += a4[1]
	s += a5[1]
	s += a6[1]
	s += a7[1]
	s += a8[1]
	s += a9[1]
	s += a10[1]
	s += a11[1]
	s += a12[1]
	s += a13[1]
	s += a14[1]
	s += a15[1]
	s += a16[1]
	s += a17[1]
	s += a18[1]
	s += a19[1]
	s += a20[1]
	s += a21[1]
	s += a22[1]
	s += a23[1]
	s += a24[1]
	s += a25[1]
	s += a26[1]
	s += a27[1]
	s += a28[1]
	s += a29[1]
	s += a30[1]
	s += a31[1]
	s += a32[1]
	s += a33[1]
	s += a34[1]
	s += a35[1]
	s += a36[1]
	s += a37[1]
	s += a38[1]
	s += a39[1]
	s += a40[1]
	s += a41[1]
	s += a42[1]
	s += a43[1]
	s += a44[1]
	s += a45[1]
	s += a46[1]
	s += a47[1]
	s += a48[1]
	s += a49[1]
	s += a50[1]
	s += a51[1]
	s += a52[1]
	s += a53[1]
	s += a54[1]
	s += a55[1]
	s += a56[1]
	s += a57[1]
	s += a58[1]
	s += a59[1]
	s += a60[1]
	s += a61[1]
	s += a62[1]
	s += a63[1]
	s += a64[1]
	s += a65[1]
	s += a66[1]
	s += a67[1]
	s += a68[1]
	s += a69[1]
	s += a70[1]
	s += a71[1]
	s += a72[1]
	s += a73[1]
	s += a74[1]
	s += a75[1]
	s += a76[1]
	s += a77[1]
	s += a78[1]
	s += a79[1]
	s += a80[1]
	s += a81[1]
	s += a82[1]
	s += a83[1]
	s += a84[1]
	s += a85[1]
	s += a86[1]
	s += a87[1]
	s += a88[1]
	s += a89[1]
	s += a90[1]
	s += a91[1]
	s += a92[1]
	s += a93[1]
	s += a94[1]
	s += a95[1]
	s += a96[1]
	s += a97[1]
	s += a98[1]
	s += a99[1]
	s += a100[1]
	s += a101[1]
	s += a102[1]
	s += a103[1]
	s += a104[1]
	s += a105[1]
	s += a106[1]
	s += a107[1]
	s += a108[1]
	s += a109[1]
	s += a110[1]
	s += a111[1]
	s += a112[1]
	s += a113[1]
	s += a114[1]
	s += a115[1]
	s += a116[1]
	s += a117[1]
	s += a118[1]
	s += a119[1]
	s += a120[1]
	s += a121[1]
	s += a122[1]
	s += a123[1]
	s += a124[1]
	s += a125[1]
	s += a126[1]
	s += a127[1]
	s += a128[1]
	s += a129[1]
	s += a130[1]
	s += a131[1]
	s += a132[1]
	s += a133[1]
	s += a134[1]
	s += a135[1]
	s += a136[1]
	s += a137[1]
	s += a138[1]
	s += a139[1]
	s += a140[1]
	s += a141[1]
	s += a142[1]
	s += a143[1]
	s += a144[1]
	s += a145[1]
	s += a146[1]
	s += a147[1]
	s += a148[1]
	s += a149[1]
	s += a150[1]
	s += a151[1]
	s += a152[1]
	s += a153[1]
	s += a154[1]
	s += a155[1]
	s += a156[1]
	s += a157[1]
	s += a158[1]
	s += a159[1]
	s += a160[1]
	s += a161[1]
	s += a162[1]
	s += a163[1]
	s += a164[1]
	s += a165[1]
	s += a166[1]
	s += a167[1]
	s += a168[1]
	s += a169[1]
	s += a170[1]
	s += a171[1]
	s += a172[1]
	s += a173[1]
	s += a174[1]
	s += a175[1]
	s += a176[1]
	s += a177[1]
	s += a178[1]
	s += a179[1]
	s += a180[1]
	s += a181[1]
	s += a182[1]
	s += a183[1]
	s += a184[1]
	s += a185[1]
	s += a186[1]
	s += a187[1]
	s += a188[1]
	s += a189[1]
	s += a190[1]
	s += a191[1]
	s += a192[1]
	s += a193[1]
	s += a194[1]
	s += a195[1]
	return s
end
print(f(3))
print(f(10))

--== AO-g_BND_S202_200_same_scope_K194_W3
-- limit guard boundary: base form 200 active locals at the peak, CO form 202 (2 same-scope split(s))
local function f(n)
	local a1 = {n + 1}
	local a2 = {n + 2}
	local a3 = {n + 3}
	local a4 = {n + 4}
	local a5 = {n + 5}
	local a6 = {n + 6}
	local a7 = {n + 7}
	local a8 = {n + 8}
	local a9 = {n + 9}
	local a10 = {n + 10}
	local a11 = {n + 11}
	local a12 = {n + 12}
	local a13 = {n + 13}
	local a14 = {n + 14}
	local a15 = {n + 15}
	local a16 = {n + 16}
	local a17 = {n + 17}
	local a18 = {n + 18}
	local a19 = {n + 19}
	local a20 = {n + 20}
	local a21 = {n + 21}
	local a22 = {n + 22}
	local a23 = {n + 23}
	local a24 = {n + 24}
	local a25 = {n + 25}
	local a26 = {n + 26}
	local a27 = {n + 27}
	local a28 = {n + 28}
	local a29 = {n + 29}
	local a30 = {n + 30}
	local a31 = {n + 31}
	local a32 = {n + 32}
	local a33 = {n + 33}
	local a34 = {n + 34}
	local a35 = {n + 35}
	local a36 = {n + 36}
	local a37 = {n + 37}
	local a38 = {n + 38}
	local a39 = {n + 39}
	local a40 = {n + 40}
	local a41 = {n + 41}
	local a42 = {n + 42}
	local a43 = {n + 43}
	local a44 = {n + 44}
	local a45 = {n + 45}
	local a46 = {n + 46}
	local a47 = {n + 47}
	local a48 = {n + 48}
	local a49 = {n + 49}
	local a50 = {n + 50}
	local a51 = {n + 51}
	local a52 = {n + 52}
	local a53 = {n + 53}
	local a54 = {n + 54}
	local a55 = {n + 55}
	local a56 = {n + 56}
	local a57 = {n + 57}
	local a58 = {n + 58}
	local a59 = {n + 59}
	local a60 = {n + 60}
	local a61 = {n + 61}
	local a62 = {n + 62}
	local a63 = {n + 63}
	local a64 = {n + 64}
	local a65 = {n + 65}
	local a66 = {n + 66}
	local a67 = {n + 67}
	local a68 = {n + 68}
	local a69 = {n + 69}
	local a70 = {n + 70}
	local a71 = {n + 71}
	local a72 = {n + 72}
	local a73 = {n + 73}
	local a74 = {n + 74}
	local a75 = {n + 75}
	local a76 = {n + 76}
	local a77 = {n + 77}
	local a78 = {n + 78}
	local a79 = {n + 79}
	local a80 = {n + 80}
	local a81 = {n + 81}
	local a82 = {n + 82}
	local a83 = {n + 83}
	local a84 = {n + 84}
	local a85 = {n + 85}
	local a86 = {n + 86}
	local a87 = {n + 87}
	local a88 = {n + 88}
	local a89 = {n + 89}
	local a90 = {n + 90}
	local a91 = {n + 91}
	local a92 = {n + 92}
	local a93 = {n + 93}
	local a94 = {n + 94}
	local a95 = {n + 95}
	local a96 = {n + 96}
	local a97 = {n + 97}
	local a98 = {n + 98}
	local a99 = {n + 99}
	local a100 = {n + 100}
	local a101 = {n + 101}
	local a102 = {n + 102}
	local a103 = {n + 103}
	local a104 = {n + 104}
	local a105 = {n + 105}
	local a106 = {n + 106}
	local a107 = {n + 107}
	local a108 = {n + 108}
	local a109 = {n + 109}
	local a110 = {n + 110}
	local a111 = {n + 111}
	local a112 = {n + 112}
	local a113 = {n + 113}
	local a114 = {n + 114}
	local a115 = {n + 115}
	local a116 = {n + 116}
	local a117 = {n + 117}
	local a118 = {n + 118}
	local a119 = {n + 119}
	local a120 = {n + 120}
	local a121 = {n + 121}
	local a122 = {n + 122}
	local a123 = {n + 123}
	local a124 = {n + 124}
	local a125 = {n + 125}
	local a126 = {n + 126}
	local a127 = {n + 127}
	local a128 = {n + 128}
	local a129 = {n + 129}
	local a130 = {n + 130}
	local a131 = {n + 131}
	local a132 = {n + 132}
	local a133 = {n + 133}
	local a134 = {n + 134}
	local a135 = {n + 135}
	local a136 = {n + 136}
	local a137 = {n + 137}
	local a138 = {n + 138}
	local a139 = {n + 139}
	local a140 = {n + 140}
	local a141 = {n + 141}
	local a142 = {n + 142}
	local a143 = {n + 143}
	local a144 = {n + 144}
	local a145 = {n + 145}
	local a146 = {n + 146}
	local a147 = {n + 147}
	local a148 = {n + 148}
	local a149 = {n + 149}
	local a150 = {n + 150}
	local a151 = {n + 151}
	local a152 = {n + 152}
	local a153 = {n + 153}
	local a154 = {n + 154}
	local a155 = {n + 155}
	local a156 = {n + 156}
	local a157 = {n + 157}
	local a158 = {n + 158}
	local a159 = {n + 159}
	local a160 = {n + 160}
	local a161 = {n + 161}
	local a162 = {n + 162}
	local a163 = {n + 163}
	local a164 = {n + 164}
	local a165 = {n + 165}
	local a166 = {n + 166}
	local a167 = {n + 167}
	local a168 = {n + 168}
	local a169 = {n + 169}
	local a170 = {n + 170}
	local a171 = {n + 171}
	local a172 = {n + 172}
	local a173 = {n + 173}
	local a174 = {n + 174}
	local a175 = {n + 175}
	local a176 = {n + 176}
	local a177 = {n + 177}
	local a178 = {n + 178}
	local a179 = {n + 179}
	local a180 = {n + 180}
	local a181 = {n + 181}
	local a182 = {n + 182}
	local a183 = {n + 183}
	local a184 = {n + 184}
	local a185 = {n + 185}
	local a186 = {n + 186}
	local a187 = {n + 187}
	local a188 = {n + 188}
	local a189 = {n + 189}
	local a190 = {n + 190}
	local a191 = {n + 191}
	local a192 = {n + 192}
	local a193 = {n + 193}
	local a194 = {n + 194}
	local t = {}
	t.x = n
	local b1 = {}
	b1.y = t.x + 1
	t = {}
	t.x = n * 2
	local b2 = {}
	b2.y = t.x + 2
	t = {}
	t.x = n * 3
	local function set(v) t = v end
	set({x = t.x + 1})
	local s = b1.y + b2.y + t.x + (if set then 0 else 1)
	s += a1[1]
	s += a2[1]
	s += a3[1]
	s += a4[1]
	s += a5[1]
	s += a6[1]
	s += a7[1]
	s += a8[1]
	s += a9[1]
	s += a10[1]
	s += a11[1]
	s += a12[1]
	s += a13[1]
	s += a14[1]
	s += a15[1]
	s += a16[1]
	s += a17[1]
	s += a18[1]
	s += a19[1]
	s += a20[1]
	s += a21[1]
	s += a22[1]
	s += a23[1]
	s += a24[1]
	s += a25[1]
	s += a26[1]
	s += a27[1]
	s += a28[1]
	s += a29[1]
	s += a30[1]
	s += a31[1]
	s += a32[1]
	s += a33[1]
	s += a34[1]
	s += a35[1]
	s += a36[1]
	s += a37[1]
	s += a38[1]
	s += a39[1]
	s += a40[1]
	s += a41[1]
	s += a42[1]
	s += a43[1]
	s += a44[1]
	s += a45[1]
	s += a46[1]
	s += a47[1]
	s += a48[1]
	s += a49[1]
	s += a50[1]
	s += a51[1]
	s += a52[1]
	s += a53[1]
	s += a54[1]
	s += a55[1]
	s += a56[1]
	s += a57[1]
	s += a58[1]
	s += a59[1]
	s += a60[1]
	s += a61[1]
	s += a62[1]
	s += a63[1]
	s += a64[1]
	s += a65[1]
	s += a66[1]
	s += a67[1]
	s += a68[1]
	s += a69[1]
	s += a70[1]
	s += a71[1]
	s += a72[1]
	s += a73[1]
	s += a74[1]
	s += a75[1]
	s += a76[1]
	s += a77[1]
	s += a78[1]
	s += a79[1]
	s += a80[1]
	s += a81[1]
	s += a82[1]
	s += a83[1]
	s += a84[1]
	s += a85[1]
	s += a86[1]
	s += a87[1]
	s += a88[1]
	s += a89[1]
	s += a90[1]
	s += a91[1]
	s += a92[1]
	s += a93[1]
	s += a94[1]
	s += a95[1]
	s += a96[1]
	s += a97[1]
	s += a98[1]
	s += a99[1]
	s += a100[1]
	s += a101[1]
	s += a102[1]
	s += a103[1]
	s += a104[1]
	s += a105[1]
	s += a106[1]
	s += a107[1]
	s += a108[1]
	s += a109[1]
	s += a110[1]
	s += a111[1]
	s += a112[1]
	s += a113[1]
	s += a114[1]
	s += a115[1]
	s += a116[1]
	s += a117[1]
	s += a118[1]
	s += a119[1]
	s += a120[1]
	s += a121[1]
	s += a122[1]
	s += a123[1]
	s += a124[1]
	s += a125[1]
	s += a126[1]
	s += a127[1]
	s += a128[1]
	s += a129[1]
	s += a130[1]
	s += a131[1]
	s += a132[1]
	s += a133[1]
	s += a134[1]
	s += a135[1]
	s += a136[1]
	s += a137[1]
	s += a138[1]
	s += a139[1]
	s += a140[1]
	s += a141[1]
	s += a142[1]
	s += a143[1]
	s += a144[1]
	s += a145[1]
	s += a146[1]
	s += a147[1]
	s += a148[1]
	s += a149[1]
	s += a150[1]
	s += a151[1]
	s += a152[1]
	s += a153[1]
	s += a154[1]
	s += a155[1]
	s += a156[1]
	s += a157[1]
	s += a158[1]
	s += a159[1]
	s += a160[1]
	s += a161[1]
	s += a162[1]
	s += a163[1]
	s += a164[1]
	s += a165[1]
	s += a166[1]
	s += a167[1]
	s += a168[1]
	s += a169[1]
	s += a170[1]
	s += a171[1]
	s += a172[1]
	s += a173[1]
	s += a174[1]
	s += a175[1]
	s += a176[1]
	s += a177[1]
	s += a178[1]
	s += a179[1]
	s += a180[1]
	s += a181[1]
	s += a182[1]
	s += a183[1]
	s += a184[1]
	s += a185[1]
	s += a186[1]
	s += a187[1]
	s += a188[1]
	s += a189[1]
	s += a190[1]
	s += a191[1]
	s += a192[1]
	s += a193[1]
	s += a194[1]
	return s
end
print(f(3))
print(f(10))

--== AO-g_BND_S201_199_same_scope_K193_W3
-- limit guard boundary: base form 199 active locals at the peak, CO form 201 (2 same-scope split(s))
local function f(n)
	local a1 = {n + 1}
	local a2 = {n + 2}
	local a3 = {n + 3}
	local a4 = {n + 4}
	local a5 = {n + 5}
	local a6 = {n + 6}
	local a7 = {n + 7}
	local a8 = {n + 8}
	local a9 = {n + 9}
	local a10 = {n + 10}
	local a11 = {n + 11}
	local a12 = {n + 12}
	local a13 = {n + 13}
	local a14 = {n + 14}
	local a15 = {n + 15}
	local a16 = {n + 16}
	local a17 = {n + 17}
	local a18 = {n + 18}
	local a19 = {n + 19}
	local a20 = {n + 20}
	local a21 = {n + 21}
	local a22 = {n + 22}
	local a23 = {n + 23}
	local a24 = {n + 24}
	local a25 = {n + 25}
	local a26 = {n + 26}
	local a27 = {n + 27}
	local a28 = {n + 28}
	local a29 = {n + 29}
	local a30 = {n + 30}
	local a31 = {n + 31}
	local a32 = {n + 32}
	local a33 = {n + 33}
	local a34 = {n + 34}
	local a35 = {n + 35}
	local a36 = {n + 36}
	local a37 = {n + 37}
	local a38 = {n + 38}
	local a39 = {n + 39}
	local a40 = {n + 40}
	local a41 = {n + 41}
	local a42 = {n + 42}
	local a43 = {n + 43}
	local a44 = {n + 44}
	local a45 = {n + 45}
	local a46 = {n + 46}
	local a47 = {n + 47}
	local a48 = {n + 48}
	local a49 = {n + 49}
	local a50 = {n + 50}
	local a51 = {n + 51}
	local a52 = {n + 52}
	local a53 = {n + 53}
	local a54 = {n + 54}
	local a55 = {n + 55}
	local a56 = {n + 56}
	local a57 = {n + 57}
	local a58 = {n + 58}
	local a59 = {n + 59}
	local a60 = {n + 60}
	local a61 = {n + 61}
	local a62 = {n + 62}
	local a63 = {n + 63}
	local a64 = {n + 64}
	local a65 = {n + 65}
	local a66 = {n + 66}
	local a67 = {n + 67}
	local a68 = {n + 68}
	local a69 = {n + 69}
	local a70 = {n + 70}
	local a71 = {n + 71}
	local a72 = {n + 72}
	local a73 = {n + 73}
	local a74 = {n + 74}
	local a75 = {n + 75}
	local a76 = {n + 76}
	local a77 = {n + 77}
	local a78 = {n + 78}
	local a79 = {n + 79}
	local a80 = {n + 80}
	local a81 = {n + 81}
	local a82 = {n + 82}
	local a83 = {n + 83}
	local a84 = {n + 84}
	local a85 = {n + 85}
	local a86 = {n + 86}
	local a87 = {n + 87}
	local a88 = {n + 88}
	local a89 = {n + 89}
	local a90 = {n + 90}
	local a91 = {n + 91}
	local a92 = {n + 92}
	local a93 = {n + 93}
	local a94 = {n + 94}
	local a95 = {n + 95}
	local a96 = {n + 96}
	local a97 = {n + 97}
	local a98 = {n + 98}
	local a99 = {n + 99}
	local a100 = {n + 100}
	local a101 = {n + 101}
	local a102 = {n + 102}
	local a103 = {n + 103}
	local a104 = {n + 104}
	local a105 = {n + 105}
	local a106 = {n + 106}
	local a107 = {n + 107}
	local a108 = {n + 108}
	local a109 = {n + 109}
	local a110 = {n + 110}
	local a111 = {n + 111}
	local a112 = {n + 112}
	local a113 = {n + 113}
	local a114 = {n + 114}
	local a115 = {n + 115}
	local a116 = {n + 116}
	local a117 = {n + 117}
	local a118 = {n + 118}
	local a119 = {n + 119}
	local a120 = {n + 120}
	local a121 = {n + 121}
	local a122 = {n + 122}
	local a123 = {n + 123}
	local a124 = {n + 124}
	local a125 = {n + 125}
	local a126 = {n + 126}
	local a127 = {n + 127}
	local a128 = {n + 128}
	local a129 = {n + 129}
	local a130 = {n + 130}
	local a131 = {n + 131}
	local a132 = {n + 132}
	local a133 = {n + 133}
	local a134 = {n + 134}
	local a135 = {n + 135}
	local a136 = {n + 136}
	local a137 = {n + 137}
	local a138 = {n + 138}
	local a139 = {n + 139}
	local a140 = {n + 140}
	local a141 = {n + 141}
	local a142 = {n + 142}
	local a143 = {n + 143}
	local a144 = {n + 144}
	local a145 = {n + 145}
	local a146 = {n + 146}
	local a147 = {n + 147}
	local a148 = {n + 148}
	local a149 = {n + 149}
	local a150 = {n + 150}
	local a151 = {n + 151}
	local a152 = {n + 152}
	local a153 = {n + 153}
	local a154 = {n + 154}
	local a155 = {n + 155}
	local a156 = {n + 156}
	local a157 = {n + 157}
	local a158 = {n + 158}
	local a159 = {n + 159}
	local a160 = {n + 160}
	local a161 = {n + 161}
	local a162 = {n + 162}
	local a163 = {n + 163}
	local a164 = {n + 164}
	local a165 = {n + 165}
	local a166 = {n + 166}
	local a167 = {n + 167}
	local a168 = {n + 168}
	local a169 = {n + 169}
	local a170 = {n + 170}
	local a171 = {n + 171}
	local a172 = {n + 172}
	local a173 = {n + 173}
	local a174 = {n + 174}
	local a175 = {n + 175}
	local a176 = {n + 176}
	local a177 = {n + 177}
	local a178 = {n + 178}
	local a179 = {n + 179}
	local a180 = {n + 180}
	local a181 = {n + 181}
	local a182 = {n + 182}
	local a183 = {n + 183}
	local a184 = {n + 184}
	local a185 = {n + 185}
	local a186 = {n + 186}
	local a187 = {n + 187}
	local a188 = {n + 188}
	local a189 = {n + 189}
	local a190 = {n + 190}
	local a191 = {n + 191}
	local a192 = {n + 192}
	local a193 = {n + 193}
	local t = {}
	t.x = n
	local b1 = {}
	b1.y = t.x + 1
	t = {}
	t.x = n * 2
	local b2 = {}
	b2.y = t.x + 2
	t = {}
	t.x = n * 3
	local function set(v) t = v end
	set({x = t.x + 1})
	local s = b1.y + b2.y + t.x + (if set then 0 else 1)
	s += a1[1]
	s += a2[1]
	s += a3[1]
	s += a4[1]
	s += a5[1]
	s += a6[1]
	s += a7[1]
	s += a8[1]
	s += a9[1]
	s += a10[1]
	s += a11[1]
	s += a12[1]
	s += a13[1]
	s += a14[1]
	s += a15[1]
	s += a16[1]
	s += a17[1]
	s += a18[1]
	s += a19[1]
	s += a20[1]
	s += a21[1]
	s += a22[1]
	s += a23[1]
	s += a24[1]
	s += a25[1]
	s += a26[1]
	s += a27[1]
	s += a28[1]
	s += a29[1]
	s += a30[1]
	s += a31[1]
	s += a32[1]
	s += a33[1]
	s += a34[1]
	s += a35[1]
	s += a36[1]
	s += a37[1]
	s += a38[1]
	s += a39[1]
	s += a40[1]
	s += a41[1]
	s += a42[1]
	s += a43[1]
	s += a44[1]
	s += a45[1]
	s += a46[1]
	s += a47[1]
	s += a48[1]
	s += a49[1]
	s += a50[1]
	s += a51[1]
	s += a52[1]
	s += a53[1]
	s += a54[1]
	s += a55[1]
	s += a56[1]
	s += a57[1]
	s += a58[1]
	s += a59[1]
	s += a60[1]
	s += a61[1]
	s += a62[1]
	s += a63[1]
	s += a64[1]
	s += a65[1]
	s += a66[1]
	s += a67[1]
	s += a68[1]
	s += a69[1]
	s += a70[1]
	s += a71[1]
	s += a72[1]
	s += a73[1]
	s += a74[1]
	s += a75[1]
	s += a76[1]
	s += a77[1]
	s += a78[1]
	s += a79[1]
	s += a80[1]
	s += a81[1]
	s += a82[1]
	s += a83[1]
	s += a84[1]
	s += a85[1]
	s += a86[1]
	s += a87[1]
	s += a88[1]
	s += a89[1]
	s += a90[1]
	s += a91[1]
	s += a92[1]
	s += a93[1]
	s += a94[1]
	s += a95[1]
	s += a96[1]
	s += a97[1]
	s += a98[1]
	s += a99[1]
	s += a100[1]
	s += a101[1]
	s += a102[1]
	s += a103[1]
	s += a104[1]
	s += a105[1]
	s += a106[1]
	s += a107[1]
	s += a108[1]
	s += a109[1]
	s += a110[1]
	s += a111[1]
	s += a112[1]
	s += a113[1]
	s += a114[1]
	s += a115[1]
	s += a116[1]
	s += a117[1]
	s += a118[1]
	s += a119[1]
	s += a120[1]
	s += a121[1]
	s += a122[1]
	s += a123[1]
	s += a124[1]
	s += a125[1]
	s += a126[1]
	s += a127[1]
	s += a128[1]
	s += a129[1]
	s += a130[1]
	s += a131[1]
	s += a132[1]
	s += a133[1]
	s += a134[1]
	s += a135[1]
	s += a136[1]
	s += a137[1]
	s += a138[1]
	s += a139[1]
	s += a140[1]
	s += a141[1]
	s += a142[1]
	s += a143[1]
	s += a144[1]
	s += a145[1]
	s += a146[1]
	s += a147[1]
	s += a148[1]
	s += a149[1]
	s += a150[1]
	s += a151[1]
	s += a152[1]
	s += a153[1]
	s += a154[1]
	s += a155[1]
	s += a156[1]
	s += a157[1]
	s += a158[1]
	s += a159[1]
	s += a160[1]
	s += a161[1]
	s += a162[1]
	s += a163[1]
	s += a164[1]
	s += a165[1]
	s += a166[1]
	s += a167[1]
	s += a168[1]
	s += a169[1]
	s += a170[1]
	s += a171[1]
	s += a172[1]
	s += a173[1]
	s += a174[1]
	s += a175[1]
	s += a176[1]
	s += a177[1]
	s += a178[1]
	s += a179[1]
	s += a180[1]
	s += a181[1]
	s += a182[1]
	s += a183[1]
	s += a184[1]
	s += a185[1]
	s += a186[1]
	s += a187[1]
	s += a188[1]
	s += a189[1]
	s += a190[1]
	s += a191[1]
	s += a192[1]
	s += a193[1]
	return s
end
print(f(3))
print(f(10))

--== AO-g_BND_N200_199_nested_K194
-- limit guard boundary: base form 199 active locals at the peak (in the loop body), CO form 200 (one nested split)
local function f(n)
	local a1 = {n + 1}
	local a2 = {n + 2}
	local a3 = {n + 3}
	local a4 = {n + 4}
	local a5 = {n + 5}
	local a6 = {n + 6}
	local a7 = {n + 7}
	local a8 = {n + 8}
	local a9 = {n + 9}
	local a10 = {n + 10}
	local a11 = {n + 11}
	local a12 = {n + 12}
	local a13 = {n + 13}
	local a14 = {n + 14}
	local a15 = {n + 15}
	local a16 = {n + 16}
	local a17 = {n + 17}
	local a18 = {n + 18}
	local a19 = {n + 19}
	local a20 = {n + 20}
	local a21 = {n + 21}
	local a22 = {n + 22}
	local a23 = {n + 23}
	local a24 = {n + 24}
	local a25 = {n + 25}
	local a26 = {n + 26}
	local a27 = {n + 27}
	local a28 = {n + 28}
	local a29 = {n + 29}
	local a30 = {n + 30}
	local a31 = {n + 31}
	local a32 = {n + 32}
	local a33 = {n + 33}
	local a34 = {n + 34}
	local a35 = {n + 35}
	local a36 = {n + 36}
	local a37 = {n + 37}
	local a38 = {n + 38}
	local a39 = {n + 39}
	local a40 = {n + 40}
	local a41 = {n + 41}
	local a42 = {n + 42}
	local a43 = {n + 43}
	local a44 = {n + 44}
	local a45 = {n + 45}
	local a46 = {n + 46}
	local a47 = {n + 47}
	local a48 = {n + 48}
	local a49 = {n + 49}
	local a50 = {n + 50}
	local a51 = {n + 51}
	local a52 = {n + 52}
	local a53 = {n + 53}
	local a54 = {n + 54}
	local a55 = {n + 55}
	local a56 = {n + 56}
	local a57 = {n + 57}
	local a58 = {n + 58}
	local a59 = {n + 59}
	local a60 = {n + 60}
	local a61 = {n + 61}
	local a62 = {n + 62}
	local a63 = {n + 63}
	local a64 = {n + 64}
	local a65 = {n + 65}
	local a66 = {n + 66}
	local a67 = {n + 67}
	local a68 = {n + 68}
	local a69 = {n + 69}
	local a70 = {n + 70}
	local a71 = {n + 71}
	local a72 = {n + 72}
	local a73 = {n + 73}
	local a74 = {n + 74}
	local a75 = {n + 75}
	local a76 = {n + 76}
	local a77 = {n + 77}
	local a78 = {n + 78}
	local a79 = {n + 79}
	local a80 = {n + 80}
	local a81 = {n + 81}
	local a82 = {n + 82}
	local a83 = {n + 83}
	local a84 = {n + 84}
	local a85 = {n + 85}
	local a86 = {n + 86}
	local a87 = {n + 87}
	local a88 = {n + 88}
	local a89 = {n + 89}
	local a90 = {n + 90}
	local a91 = {n + 91}
	local a92 = {n + 92}
	local a93 = {n + 93}
	local a94 = {n + 94}
	local a95 = {n + 95}
	local a96 = {n + 96}
	local a97 = {n + 97}
	local a98 = {n + 98}
	local a99 = {n + 99}
	local a100 = {n + 100}
	local a101 = {n + 101}
	local a102 = {n + 102}
	local a103 = {n + 103}
	local a104 = {n + 104}
	local a105 = {n + 105}
	local a106 = {n + 106}
	local a107 = {n + 107}
	local a108 = {n + 108}
	local a109 = {n + 109}
	local a110 = {n + 110}
	local a111 = {n + 111}
	local a112 = {n + 112}
	local a113 = {n + 113}
	local a114 = {n + 114}
	local a115 = {n + 115}
	local a116 = {n + 116}
	local a117 = {n + 117}
	local a118 = {n + 118}
	local a119 = {n + 119}
	local a120 = {n + 120}
	local a121 = {n + 121}
	local a122 = {n + 122}
	local a123 = {n + 123}
	local a124 = {n + 124}
	local a125 = {n + 125}
	local a126 = {n + 126}
	local a127 = {n + 127}
	local a128 = {n + 128}
	local a129 = {n + 129}
	local a130 = {n + 130}
	local a131 = {n + 131}
	local a132 = {n + 132}
	local a133 = {n + 133}
	local a134 = {n + 134}
	local a135 = {n + 135}
	local a136 = {n + 136}
	local a137 = {n + 137}
	local a138 = {n + 138}
	local a139 = {n + 139}
	local a140 = {n + 140}
	local a141 = {n + 141}
	local a142 = {n + 142}
	local a143 = {n + 143}
	local a144 = {n + 144}
	local a145 = {n + 145}
	local a146 = {n + 146}
	local a147 = {n + 147}
	local a148 = {n + 148}
	local a149 = {n + 149}
	local a150 = {n + 150}
	local a151 = {n + 151}
	local a152 = {n + 152}
	local a153 = {n + 153}
	local a154 = {n + 154}
	local a155 = {n + 155}
	local a156 = {n + 156}
	local a157 = {n + 157}
	local a158 = {n + 158}
	local a159 = {n + 159}
	local a160 = {n + 160}
	local a161 = {n + 161}
	local a162 = {n + 162}
	local a163 = {n + 163}
	local a164 = {n + 164}
	local a165 = {n + 165}
	local a166 = {n + 166}
	local a167 = {n + 167}
	local a168 = {n + 168}
	local a169 = {n + 169}
	local a170 = {n + 170}
	local a171 = {n + 171}
	local a172 = {n + 172}
	local a173 = {n + 173}
	local a174 = {n + 174}
	local a175 = {n + 175}
	local a176 = {n + 176}
	local a177 = {n + 177}
	local a178 = {n + 178}
	local a179 = {n + 179}
	local a180 = {n + 180}
	local a181 = {n + 181}
	local a182 = {n + 182}
	local a183 = {n + 183}
	local a184 = {n + 184}
	local a185 = {n + 185}
	local a186 = {n + 186}
	local a187 = {n + 187}
	local a188 = {n + 188}
	local a189 = {n + 189}
	local a190 = {n + 190}
	local a191 = {n + 191}
	local a192 = {n + 192}
	local a193 = {n + 193}
	local a194 = {n + 194}
	local s = 0
	local k = 0
	do
		local t = {}
		t.x = n
		s += t.x
	end
	while k < 2 do
		k += 1
		local u = {}
		u.z = n + k
		local function set(v) u = v end
		set({z = u.z + 1})
		s += u.z
	end
	s += a1[1]
	s += a2[1]
	s += a3[1]
	s += a4[1]
	s += a5[1]
	s += a6[1]
	s += a7[1]
	s += a8[1]
	s += a9[1]
	s += a10[1]
	s += a11[1]
	s += a12[1]
	s += a13[1]
	s += a14[1]
	s += a15[1]
	s += a16[1]
	s += a17[1]
	s += a18[1]
	s += a19[1]
	s += a20[1]
	s += a21[1]
	s += a22[1]
	s += a23[1]
	s += a24[1]
	s += a25[1]
	s += a26[1]
	s += a27[1]
	s += a28[1]
	s += a29[1]
	s += a30[1]
	s += a31[1]
	s += a32[1]
	s += a33[1]
	s += a34[1]
	s += a35[1]
	s += a36[1]
	s += a37[1]
	s += a38[1]
	s += a39[1]
	s += a40[1]
	s += a41[1]
	s += a42[1]
	s += a43[1]
	s += a44[1]
	s += a45[1]
	s += a46[1]
	s += a47[1]
	s += a48[1]
	s += a49[1]
	s += a50[1]
	s += a51[1]
	s += a52[1]
	s += a53[1]
	s += a54[1]
	s += a55[1]
	s += a56[1]
	s += a57[1]
	s += a58[1]
	s += a59[1]
	s += a60[1]
	s += a61[1]
	s += a62[1]
	s += a63[1]
	s += a64[1]
	s += a65[1]
	s += a66[1]
	s += a67[1]
	s += a68[1]
	s += a69[1]
	s += a70[1]
	s += a71[1]
	s += a72[1]
	s += a73[1]
	s += a74[1]
	s += a75[1]
	s += a76[1]
	s += a77[1]
	s += a78[1]
	s += a79[1]
	s += a80[1]
	s += a81[1]
	s += a82[1]
	s += a83[1]
	s += a84[1]
	s += a85[1]
	s += a86[1]
	s += a87[1]
	s += a88[1]
	s += a89[1]
	s += a90[1]
	s += a91[1]
	s += a92[1]
	s += a93[1]
	s += a94[1]
	s += a95[1]
	s += a96[1]
	s += a97[1]
	s += a98[1]
	s += a99[1]
	s += a100[1]
	s += a101[1]
	s += a102[1]
	s += a103[1]
	s += a104[1]
	s += a105[1]
	s += a106[1]
	s += a107[1]
	s += a108[1]
	s += a109[1]
	s += a110[1]
	s += a111[1]
	s += a112[1]
	s += a113[1]
	s += a114[1]
	s += a115[1]
	s += a116[1]
	s += a117[1]
	s += a118[1]
	s += a119[1]
	s += a120[1]
	s += a121[1]
	s += a122[1]
	s += a123[1]
	s += a124[1]
	s += a125[1]
	s += a126[1]
	s += a127[1]
	s += a128[1]
	s += a129[1]
	s += a130[1]
	s += a131[1]
	s += a132[1]
	s += a133[1]
	s += a134[1]
	s += a135[1]
	s += a136[1]
	s += a137[1]
	s += a138[1]
	s += a139[1]
	s += a140[1]
	s += a141[1]
	s += a142[1]
	s += a143[1]
	s += a144[1]
	s += a145[1]
	s += a146[1]
	s += a147[1]
	s += a148[1]
	s += a149[1]
	s += a150[1]
	s += a151[1]
	s += a152[1]
	s += a153[1]
	s += a154[1]
	s += a155[1]
	s += a156[1]
	s += a157[1]
	s += a158[1]
	s += a159[1]
	s += a160[1]
	s += a161[1]
	s += a162[1]
	s += a163[1]
	s += a164[1]
	s += a165[1]
	s += a166[1]
	s += a167[1]
	s += a168[1]
	s += a169[1]
	s += a170[1]
	s += a171[1]
	s += a172[1]
	s += a173[1]
	s += a174[1]
	s += a175[1]
	s += a176[1]
	s += a177[1]
	s += a178[1]
	s += a179[1]
	s += a180[1]
	s += a181[1]
	s += a182[1]
	s += a183[1]
	s += a184[1]
	s += a185[1]
	s += a186[1]
	s += a187[1]
	s += a188[1]
	s += a189[1]
	s += a190[1]
	s += a191[1]
	s += a192[1]
	s += a193[1]
	s += a194[1]
	return s
end
print(f(3))
print(f(10))

--== AO-g_BND_N201_200_nested_K195
-- limit guard boundary: base form 200 active locals at the peak (in the loop body), CO form 201 (one nested split)
local function f(n)
	local a1 = {n + 1}
	local a2 = {n + 2}
	local a3 = {n + 3}
	local a4 = {n + 4}
	local a5 = {n + 5}
	local a6 = {n + 6}
	local a7 = {n + 7}
	local a8 = {n + 8}
	local a9 = {n + 9}
	local a10 = {n + 10}
	local a11 = {n + 11}
	local a12 = {n + 12}
	local a13 = {n + 13}
	local a14 = {n + 14}
	local a15 = {n + 15}
	local a16 = {n + 16}
	local a17 = {n + 17}
	local a18 = {n + 18}
	local a19 = {n + 19}
	local a20 = {n + 20}
	local a21 = {n + 21}
	local a22 = {n + 22}
	local a23 = {n + 23}
	local a24 = {n + 24}
	local a25 = {n + 25}
	local a26 = {n + 26}
	local a27 = {n + 27}
	local a28 = {n + 28}
	local a29 = {n + 29}
	local a30 = {n + 30}
	local a31 = {n + 31}
	local a32 = {n + 32}
	local a33 = {n + 33}
	local a34 = {n + 34}
	local a35 = {n + 35}
	local a36 = {n + 36}
	local a37 = {n + 37}
	local a38 = {n + 38}
	local a39 = {n + 39}
	local a40 = {n + 40}
	local a41 = {n + 41}
	local a42 = {n + 42}
	local a43 = {n + 43}
	local a44 = {n + 44}
	local a45 = {n + 45}
	local a46 = {n + 46}
	local a47 = {n + 47}
	local a48 = {n + 48}
	local a49 = {n + 49}
	local a50 = {n + 50}
	local a51 = {n + 51}
	local a52 = {n + 52}
	local a53 = {n + 53}
	local a54 = {n + 54}
	local a55 = {n + 55}
	local a56 = {n + 56}
	local a57 = {n + 57}
	local a58 = {n + 58}
	local a59 = {n + 59}
	local a60 = {n + 60}
	local a61 = {n + 61}
	local a62 = {n + 62}
	local a63 = {n + 63}
	local a64 = {n + 64}
	local a65 = {n + 65}
	local a66 = {n + 66}
	local a67 = {n + 67}
	local a68 = {n + 68}
	local a69 = {n + 69}
	local a70 = {n + 70}
	local a71 = {n + 71}
	local a72 = {n + 72}
	local a73 = {n + 73}
	local a74 = {n + 74}
	local a75 = {n + 75}
	local a76 = {n + 76}
	local a77 = {n + 77}
	local a78 = {n + 78}
	local a79 = {n + 79}
	local a80 = {n + 80}
	local a81 = {n + 81}
	local a82 = {n + 82}
	local a83 = {n + 83}
	local a84 = {n + 84}
	local a85 = {n + 85}
	local a86 = {n + 86}
	local a87 = {n + 87}
	local a88 = {n + 88}
	local a89 = {n + 89}
	local a90 = {n + 90}
	local a91 = {n + 91}
	local a92 = {n + 92}
	local a93 = {n + 93}
	local a94 = {n + 94}
	local a95 = {n + 95}
	local a96 = {n + 96}
	local a97 = {n + 97}
	local a98 = {n + 98}
	local a99 = {n + 99}
	local a100 = {n + 100}
	local a101 = {n + 101}
	local a102 = {n + 102}
	local a103 = {n + 103}
	local a104 = {n + 104}
	local a105 = {n + 105}
	local a106 = {n + 106}
	local a107 = {n + 107}
	local a108 = {n + 108}
	local a109 = {n + 109}
	local a110 = {n + 110}
	local a111 = {n + 111}
	local a112 = {n + 112}
	local a113 = {n + 113}
	local a114 = {n + 114}
	local a115 = {n + 115}
	local a116 = {n + 116}
	local a117 = {n + 117}
	local a118 = {n + 118}
	local a119 = {n + 119}
	local a120 = {n + 120}
	local a121 = {n + 121}
	local a122 = {n + 122}
	local a123 = {n + 123}
	local a124 = {n + 124}
	local a125 = {n + 125}
	local a126 = {n + 126}
	local a127 = {n + 127}
	local a128 = {n + 128}
	local a129 = {n + 129}
	local a130 = {n + 130}
	local a131 = {n + 131}
	local a132 = {n + 132}
	local a133 = {n + 133}
	local a134 = {n + 134}
	local a135 = {n + 135}
	local a136 = {n + 136}
	local a137 = {n + 137}
	local a138 = {n + 138}
	local a139 = {n + 139}
	local a140 = {n + 140}
	local a141 = {n + 141}
	local a142 = {n + 142}
	local a143 = {n + 143}
	local a144 = {n + 144}
	local a145 = {n + 145}
	local a146 = {n + 146}
	local a147 = {n + 147}
	local a148 = {n + 148}
	local a149 = {n + 149}
	local a150 = {n + 150}
	local a151 = {n + 151}
	local a152 = {n + 152}
	local a153 = {n + 153}
	local a154 = {n + 154}
	local a155 = {n + 155}
	local a156 = {n + 156}
	local a157 = {n + 157}
	local a158 = {n + 158}
	local a159 = {n + 159}
	local a160 = {n + 160}
	local a161 = {n + 161}
	local a162 = {n + 162}
	local a163 = {n + 163}
	local a164 = {n + 164}
	local a165 = {n + 165}
	local a166 = {n + 166}
	local a167 = {n + 167}
	local a168 = {n + 168}
	local a169 = {n + 169}
	local a170 = {n + 170}
	local a171 = {n + 171}
	local a172 = {n + 172}
	local a173 = {n + 173}
	local a174 = {n + 174}
	local a175 = {n + 175}
	local a176 = {n + 176}
	local a177 = {n + 177}
	local a178 = {n + 178}
	local a179 = {n + 179}
	local a180 = {n + 180}
	local a181 = {n + 181}
	local a182 = {n + 182}
	local a183 = {n + 183}
	local a184 = {n + 184}
	local a185 = {n + 185}
	local a186 = {n + 186}
	local a187 = {n + 187}
	local a188 = {n + 188}
	local a189 = {n + 189}
	local a190 = {n + 190}
	local a191 = {n + 191}
	local a192 = {n + 192}
	local a193 = {n + 193}
	local a194 = {n + 194}
	local a195 = {n + 195}
	local s = 0
	local k = 0
	do
		local t = {}
		t.x = n
		s += t.x
	end
	while k < 2 do
		k += 1
		local u = {}
		u.z = n + k
		local function set(v) u = v end
		set({z = u.z + 1})
		s += u.z
	end
	s += a1[1]
	s += a2[1]
	s += a3[1]
	s += a4[1]
	s += a5[1]
	s += a6[1]
	s += a7[1]
	s += a8[1]
	s += a9[1]
	s += a10[1]
	s += a11[1]
	s += a12[1]
	s += a13[1]
	s += a14[1]
	s += a15[1]
	s += a16[1]
	s += a17[1]
	s += a18[1]
	s += a19[1]
	s += a20[1]
	s += a21[1]
	s += a22[1]
	s += a23[1]
	s += a24[1]
	s += a25[1]
	s += a26[1]
	s += a27[1]
	s += a28[1]
	s += a29[1]
	s += a30[1]
	s += a31[1]
	s += a32[1]
	s += a33[1]
	s += a34[1]
	s += a35[1]
	s += a36[1]
	s += a37[1]
	s += a38[1]
	s += a39[1]
	s += a40[1]
	s += a41[1]
	s += a42[1]
	s += a43[1]
	s += a44[1]
	s += a45[1]
	s += a46[1]
	s += a47[1]
	s += a48[1]
	s += a49[1]
	s += a50[1]
	s += a51[1]
	s += a52[1]
	s += a53[1]
	s += a54[1]
	s += a55[1]
	s += a56[1]
	s += a57[1]
	s += a58[1]
	s += a59[1]
	s += a60[1]
	s += a61[1]
	s += a62[1]
	s += a63[1]
	s += a64[1]
	s += a65[1]
	s += a66[1]
	s += a67[1]
	s += a68[1]
	s += a69[1]
	s += a70[1]
	s += a71[1]
	s += a72[1]
	s += a73[1]
	s += a74[1]
	s += a75[1]
	s += a76[1]
	s += a77[1]
	s += a78[1]
	s += a79[1]
	s += a80[1]
	s += a81[1]
	s += a82[1]
	s += a83[1]
	s += a84[1]
	s += a85[1]
	s += a86[1]
	s += a87[1]
	s += a88[1]
	s += a89[1]
	s += a90[1]
	s += a91[1]
	s += a92[1]
	s += a93[1]
	s += a94[1]
	s += a95[1]
	s += a96[1]
	s += a97[1]
	s += a98[1]
	s += a99[1]
	s += a100[1]
	s += a101[1]
	s += a102[1]
	s += a103[1]
	s += a104[1]
	s += a105[1]
	s += a106[1]
	s += a107[1]
	s += a108[1]
	s += a109[1]
	s += a110[1]
	s += a111[1]
	s += a112[1]
	s += a113[1]
	s += a114[1]
	s += a115[1]
	s += a116[1]
	s += a117[1]
	s += a118[1]
	s += a119[1]
	s += a120[1]
	s += a121[1]
	s += a122[1]
	s += a123[1]
	s += a124[1]
	s += a125[1]
	s += a126[1]
	s += a127[1]
	s += a128[1]
	s += a129[1]
	s += a130[1]
	s += a131[1]
	s += a132[1]
	s += a133[1]
	s += a134[1]
	s += a135[1]
	s += a136[1]
	s += a137[1]
	s += a138[1]
	s += a139[1]
	s += a140[1]
	s += a141[1]
	s += a142[1]
	s += a143[1]
	s += a144[1]
	s += a145[1]
	s += a146[1]
	s += a147[1]
	s += a148[1]
	s += a149[1]
	s += a150[1]
	s += a151[1]
	s += a152[1]
	s += a153[1]
	s += a154[1]
	s += a155[1]
	s += a156[1]
	s += a157[1]
	s += a158[1]
	s += a159[1]
	s += a160[1]
	s += a161[1]
	s += a162[1]
	s += a163[1]
	s += a164[1]
	s += a165[1]
	s += a166[1]
	s += a167[1]
	s += a168[1]
	s += a169[1]
	s += a170[1]
	s += a171[1]
	s += a172[1]
	s += a173[1]
	s += a174[1]
	s += a175[1]
	s += a176[1]
	s += a177[1]
	s += a178[1]
	s += a179[1]
	s += a180[1]
	s += a181[1]
	s += a182[1]
	s += a183[1]
	s += a184[1]
	s += a185[1]
	s += a186[1]
	s += a187[1]
	s += a188[1]
	s += a189[1]
	s += a190[1]
	s += a191[1]
	s += a192[1]
	s += a193[1]
	s += a194[1]
	s += a195[1]
	return s
end
print(f(3))
print(f(10))

--== AO-h_RVDB_HOT_plain_512
-- If-only table-read updates exercise the accumulated value-region tree.
local function run(flag, values)
	local value = 3
	if flag then
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
		value = value + values.delta
	end
	return value
end
local runs = { run }
print(runs[1](true, {delta=1, bias=0}), runs[1](false, {delta=1, bias=0}))

--== AO-h_RVDB_HOT_mixed_512
-- If-only table-read updates exercise the accumulated value-region tree.
local function run(flag, values)
	local value = 3
	if flag then
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
		value = value + values.delta
		value = value - values.bias
	end
	return value
end
local runs = { run }
print(runs[1](true, {delta=1, bias=0}), runs[1](false, {delta=1, bias=0}))

--== BT_NEW5_CROSSOPT_SPLIT_CTOR_RELIES_ON_O1_TABLE_SHAPE_PREDICTION
-- Generator: rev_read2's fuzz_ctor (tasks/rev_read2/resume/work/fuzz_ctor.py) via work/campaign4.py, job
-- gen_r5d-k11camp on WIP k11 eeaa504d: ctor seeds 24, 31, ctor:meta (FUZZ_CTOR_META=1) seed 17, ctor:meta2 (=2) seed
-- 17, normal/roblox; reduced with work/reduce.py (ctor:meta seed 17, O1g1 -> O0g0, normal, k11) and by hand.
-- Oa/ga: O1 or O2 with g1 or g2; Ob/gb: O0 with g0, g1 or g2; normal and roblox: exactly these 12 pairs fail,
-- cross-only (every same-config pair passes; g0 sources pass: without debug names the literal stays whole).
-- Status mismatch: expected `true,c,e,name,on,hp`, observed `true,c,e,name,hp,on`; the original prints the expected
-- line at every O/g (no contract-11 quirk). Forced mode also fails same-config at O1/O2 g1/g2 = known AU (passes on
-- read2 ebeb658c); that part is not this entry.
-- Builds: every build tested fails the 12 pairs per mode -- v16j 9f81ae72, k5, k8, WIP k11, integ k12, k19, k22,
-- read2 ebeb658c, rev_read2 exp_meta3 c62d1ddf, deinline2 b2e4b910, AB11 29a46d50, CDEH8, VZ7, fix_k a19, fix_f v3.3,
-- fix_gij v4l bb3ef548, fix_close a4, k20comp, fix_wx, fix_p (logs/new5/entry-<sha8>.txt).
-- Root cause: Printer:functionBody records predHash = the constant keys of the printed code's own later `t.k = v`
-- stores ("v16: Luau (-O1+) sizes `local t = {}` from the constant keys assigned to t later"), and Printer:assign's
-- v16 rule prints `local t = {}` + one store per field (closure fields as `function t.e()`) when
-- encodedHashSize(#items) < ntB == encodedHashSize(#items + predHash): here 1 lifted item (on), ntB 4, predHash 4.
-- Luau predicts table shapes only at O1+, so the printed `{}` compiles to NEWTABLE B=4 at O1/O2 but B=0 at O0
-- (original: B=4 at every level); the stores then rehash the table and pairs order changes. Causal: read2 ebeb658c
-- with predHash forced to 0 (diagnostic only) pads the literal and passes 243/243 (logs/new5/entry-read2y+nopred.txt).
local t = {on = 7, e = function() return 1 end, hp = 59, c = 2, name = 0, [true] = 1}
local r = {}
for k in pairs(t) do
	r[#r + 1] = tostring(k)
end
print(table.concat(r, ","))

--== BT_NEW5B_SAMECONFIG_REASSIGNED_CTOR_LOCAL_NOT_SHAPE_PREDICTED
-- Variant of BT (NEW5): same decision, same-config manifestation. Generator: rev_read2's fuzz_ctor via
-- work/campaign4.py (ctor seed 39; job gen_r5d-k11camp on WIP k11, triage tri7 UNKNOWN); reduced with work/reduce2.py
-- --same-config (address-guarded; read2 ebeb658c, O1g1 -> O1g1, normal) and by hand.
-- Oa/ga: O1 or O2 with g1 or g2; Ob/gb: O1 or O2, any g; normal and roblox: these 24 pairs fail, including the
-- 4 same-config ones (g0 sources pass). Status mismatch: expected `1 x b kind h off` = original@O1/O2 (every g),
-- observed `1 off b kind x h`. The original itself is O-level dependent (rev_find_o R12; results/rev_find_o-session6-ctor/
-- originals.txt): original@O0 prints `1 off b kind x h`, so the output's order at O0 destinations equals original@O0
-- and those 12 pairs per mode are contract-11 quirks (accepted, not counted; k15 normal/roblox: 24 quirk pairs per mode
-- in all, the other 12 from O1/O2 g0 sources -> O0 and O0g0 -> O1/O2); the cross-O part of this entry is
-- quirk-qualified, the same-config failures at O1/O2 g1/g2 are genuine. Forced mode also fails 36/81 same-config at
-- O1/O2 g1/g2 on builds without read2's AU fix (passes on ebeb658c); not part of this entry.
-- Builds: all 20 builds tested fail the 24 pairs per mode (v16j through integ k22, read2 ebeb658c, exp_meta3, ...;
-- logs/new5b/n3-<sha8>.txt).
-- Root cause: t1 shares its register-local with t0's if-expression temporary, so the printer emits `v1 = {}` (a
-- re-assignment, not a declaration), and the named closure `h` (g1/g2) splits the constructor into `v1.x = 0`,
-- `v1[1] = 7`, ..., `function v1.h()` stores. Printer:functionBody computes predHash/predArr for every single-register
-- table assignment, but Luau's table-shape prediction sizes only `local t = {}` declarations (and only at O1+):
-- `v = {}` + stores compiles to NEWTABLE B=0 aux=0 at every level (logs/ctor39/pred2-O1g1.asm), the original t1 is
-- NEWTABLE B=4 aux=1 (logs/ctor39/n3-read2y-O1g1/), so the stores rehash the table and pairs order changes. Causal:
-- read2 ebeb658c with predHash and predArr forced to 0 (diagnostic e9c0dcd9) passes 243/243; with only predHash forced
-- to 0 it still fails (logs/new5b/n3-read2y+nopred*.txt).
local LOG = {}
local function f0(flag, ...)
	local t0 = {d = "s", pos = (if flag then select('#', ...) else {x = nil})}
	local t1 = {x = 0, [1] = 7, off = {hp = select('#', ...)}, h = function(u) return "h" .. tostring(u) end, kind = 1, b = 4}
	for k in pairs(t1) do LOG[#LOG + 1] = tostring(k) end
end
f0(true, 1, nil, 3)
print(table.concat(LOG, " "))

--== BV_HF04_inlined_constant_folds_replaced_builtin_value
-- CANDIDATE NEW ROOT (fix_r4a_cdeh hard campaign, 2026-11-03): O2-inlined call results printed as literal constants
-- let the RECOMPILER's O2 builtin folding remove a builtin call that the original performed through its environment.
-- Program: gives itself an environment with its own `type` / `math.abs` through a computed setfenv name (no
-- "getfenv"/"setfenv" string, so Luau's compiler keeps assuming builtins for both the original and the output).
-- Original at O2: `d = f(2)` is inlined (LOADN 2) but the SOURCE argument is a call, so `type(d)` stays FASTCALL1 +
-- GETIMPORT + CALL; the env is unsafe after setfenv, so GETIMPORT finds the program's `type`.
-- Expected 'custom-2\tabs?-3'; decompiled at O2: `print(type(2), math.abs(-3))` -> folded -> 'number\t3'.
-- Fails O2g0-O2g2 in normal, forced and roblox on v16j 9f81ae72, k12 4709b18e, k13 c180fff2, k20 v3 a6eb4c32 and
-- 92a904fa alike (O0 / O1: pass). Root cause: the lifter substitutes the constant register (inlined call result) into
-- the builtin call's argument; nothing keeps a builtin call whose bytecode arguments are constants NON-foldable,
-- although the original compiler's own non-folding proves the source arguments were not compile-time constants.
-- Fix direction: when a FASTCALL builtin's argument registers hold constants, print them so the recompiler cannot
-- fold either (e.g. restore the inlined call, or a non-constant binding), or decide a documented limitation
-- (CONTRACT: no standard-library trust against the program's own writes).
local base = _G[string.reverse("vnefteg")](1)
local mine = setmetatable({
	type = function(v)
		return "custom-" .. tostring(v)
	end,
	math = setmetatable({abs = function(v)
		return "abs?" .. v
	end}, {__index = base.math}),
}, {__index = base})
_G[string.reverse("vneftes")](1, mine)
local function f(x)
	return x
end
local d = f(2)
print(type(d), math.abs(f(-3)))

--== CA_R16A_unrolled_loop_callee_inlined_after_recompile
-- R16 (rev_deinline2, 2026-11-03; found in fuzz_r3b seed 10351 O2g1 via work/lckind.py): REVERSE of BQ -- a call the
-- original keeps as a real call at O2 is inlined after recompiling the decompiled text (one frame fewer).
-- Config/mode: O2g1 and O2g2, normal and roblox (forced: dispatch frames differ anyway).
-- Expected (original O2): GT reports its caller frame "h6" (`2 h6`, `1 h6`); actual: `2 caller`, `1 caller`.
-- Root cause: Luau unrolls h6's constant-trip loop `for i = 1, 3` inside h6's own proto at O2 but does NOT inline h6
-- into caller (cost model: loop body x trip count + per-iteration cost); the decompiler prints the unrolled body
-- (`if arg1 * 1 > 10 then GT(1) return 1 end` x3), whose cost is below the inline threshold, so the recompiler inlines
-- h6 into caller. Printer/lifter decision: printing the unrolled straight-line form of a proto whose source had a loop.
-- Fails: v16j 9f81ae72 (stable), k12 4709b18e, b2e4b910, dac2108d (pre-existing; not caused by de-inlining).
local D = {3, -2, 7, 20}
function GT(tag)
	print(tag, debug.info(2, "n"))
end
local function h6(a)
	for i = 1, 3 do
		if a * i > 10 then
			GT(i)
			return i
		end
	end
	return a + 100
end
local function caller(v)
	return h6(v) + 1
end
for _, v in D do
	print(pcall(caller, v))
end

--== CA_R16B_depth_observer_all_debug_levels
-- R16 variant observable without debug names (O2g0 too): the traceback taken in GT counts one frame fewer when h6 is
-- inlined into caller. Expected (original O2): depth with the h6 frame; actual: one less.
local D = {3, -2, 7, 20}
function GT(tag)
	local n = 0
	for _ in string.gmatch(debug.traceback("", 1), "\n") do
		n += 1
	end
	print(tag, n)
end
local function h6(a)
	for i = 1, 3 do
		if a * i > 10 then
			GT(i)
			return i
		end
	end
	return a + 100
end
local function caller(v)
	return h6(v) + 1
end
for _, v in D do
	print(pcall(caller, v))
end

--== CA_CA01_unrolled_loop_name_observer
-- CA (= R16A, out/found_R16.luau): h6 keeps a real call at O2 (loop cost); the unrolled printed body is inlined after
-- recompiling -> GT names caller instead of h6 (O2g1/g2)
local D = {3, -2, 7, 20}
function GT(tag)
	print(tag, debug.info(2, "n"))
end
local function h6(a)
	for i = 1, 3 do
		if a * i > 10 then
			GT(i)
			return i
		end
	end
	return a + 100
end
local function caller(v)
	return h6(v) + 1
end
for _, v in D do
	print(pcall(caller, v))
end

--== CA_CA02_unrolled_loop_depth_observer
-- CA (= R16B): traceback depth, observable at g0 too
local D = {3, -2, 7, 20}
function GT(tag)
	local n = 0
	for _ in string.gmatch(debug.traceback("", 1), "\n") do
		n += 1
	end
	print(tag, n)
end
local function h6(a)
	for i = 1, 3 do
		if a * i > 10 then
			GT(i)
			return i
		end
	end
	return a + 100
end
local function caller(v)
	return h6(v) + 1
end
for _, v in D do
	print(pcall(caller, v))
end

--== CA_CA03_break_in_unrolled_body
-- CA guard (re-roller correctness; does not trigger CA on k12): break inside the unrolled body
local D = {3, -2, 7, 20}
function GT(tag)
	print(tag, debug.info(2, "n"))
end
local function h6(a)
	local r = 0
	for i = 1, 3 do
		GT(i)
		if a * i > 10 then
			r = i
			break
		end
	end
	return r + a
end
local function caller(v)
	return h6(v) + 1
end
for _, v in D do
	print(pcall(caller, v))
end

--== CA_CA04_continue_in_unrolled_body
-- CA guard: continue inside the unrolled body (copies jump to the next copy)
local D = {3, -2, 7, 20}
function GT(tag)
	print(tag, debug.info(2, "n"))
end
local function h6(a)
	local r = 0
	for i = 1, 4 do
		if a * i < 0 then
			continue
		end
		GT(i)
		r += i
	end
	return r
end
local function caller(v)
	return h6(v) + 1
end
for _, v in D do
	print(pcall(caller, v))
end

--== CA_CA05_folded_loop_var_expressions
-- CA guard: the loop variable inside folded expressions (i * 2, i + 1 as a table index) -> per-copy constants
-- that are not the loop value itself
local D = {3, -2, 7, 20}
function GT(tag)
	print(tag, debug.info(2, "n"))
end
local function h6(a)
	local t = {}
	for i = 1, 3 do
		t[i + 1] = a * (i * 2)
		GT(i * 2)
	end
	return t[2] + t[4]
end
local function caller(v)
	return h6(v) + 1
end
for _, v in D do
	print(pcall(caller, v))
end

--== CA_CA06_step_two_and_negative
-- CA guard: step 2 and step -1 loops
local D = {3, -2, 7, 20}
function GT(tag)
	print(tag, debug.info(2, "n"))
end
local function h6(a)
	local r = 0
	for i = 1, 5, 2 do
		r += a * i
		GT(i)
	end
	for j = 3, 1, -1 do
		r -= j
		GT(-j)
	end
	return r
end
local function caller(v)
	return h6(v) + 1
end
for _, v in D do
	print(pcall(caller, v))
end

--== CA_CA07_nested_unrolled_loops
-- CA guard: nested constant loops (2 x 2 copies)
local D = {3, -2, 7, 20}
function GT(tag)
	print(tag, debug.info(2, "n"))
end
local function h6(a)
	local r = 0
	for i = 1, 2 do
		for j = 1, 2 do
			r += a * i + j
			GT(i * 10 + j)
		end
	end
	return r
end
local function caller(v)
	return h6(v) + 1
end
for _, v in D do
	print(pcall(caller, v))
end

--== CA_CA08_loop_var_captured
-- CA guard: the loop variable captured by a closure created in the body
local D = {3, -2, 7, 20}
function GT(tag)
	print(tag, debug.info(2, "n"))
end
local function h6(a)
	local fs = {}
	for i = 1, 3 do
		fs[i] = function()
			return i * a
		end
		GT(i)
	end
	return fs[1]() + fs[2]() + fs[3]()
end
local function caller(v)
	return h6(v) + 1
end
for _, v in D do
	print(pcall(caller, v))
end

--== CA_CA09_structural_difference
-- CA variant: `if i == 2` folds differently per copy (copies are not one template after folding); tuned (one padding
-- statement) so that the original keeps the h6 call while the unrolled print is inlined
local D = {3, -2, 7, 20}
function GT(tag)
	print(tag, debug.info(2, "n"))
end
local function h6(a)
	a = a * 2 + 1
	local r = a
	for i = 1, 3 do
		if i == 2 then
			GT(i)
		end
		r = r * 2 + i
	end
	return r
end
local function caller(v)
	return h6(v) + 1
end
for _, v in D do
	print(pcall(caller, v))
end

--== CA_CA10_trip_count_one
-- CA guard: trip count 1 (a single copy; h6 is inlined in the original)
local D = {3, -2, 7, 20}
function GT(tag)
	print(tag, debug.info(2, "n"))
end
local function h6(a)
	local r = a
	for i = 1, 1 do
		r = r * 3 + i
		GT(i)
		r = r * 3 - i
		GT(-i)
		r = r * 3 + i
	end
	return r
end
local function caller(v)
	return h6(v) + 1
end
for _, v in D do
	print(pcall(caller, v))
end

--== CA_CA11_twin_handwritten_copies_lines
-- CA TWIN: hand-written copies on separate lines; W is inlined at O2 (its loop form would NOT be: tuned with the
-- compiler) -> a re-roller that turns these copies into a loop adds a W frame (GT names W instead of caller)
local D = {3, -2, 7}
function GT(t)
	print(t, debug.info(2, "n"))
end
local function W(x)
	x = x * 2 + 1
	x = x * 2 + 1
	x = x * 2 + 1
	x = x * 2 + 1
	x = x * 2 + 1
	GT(1)
	GT(2)
	GT(3)
	return x
end
local function caller(v)
	return W(v) + 1
end
for _, v in D do
	print(pcall(caller, v))
end

--== CA_CA12_twin_handwritten_copies_one_line
-- CA TWIN: the same copies on ONE line (same line info as an unrolled one-line loop at g1/g2)
local D = {3, -2, 7}
function GT(t)
	print(t, debug.info(2, "n"))
end
local function W(x)
	x = x * 2 + 1
	x = x * 2 + 1
	x = x * 2 + 1
	x = x * 2 + 1
	x = x * 2 + 1
	GT(1) GT(2) GT(3)
	return x
end
local function caller(v)
	return W(v) + 1
end
for _, v in D do
	print(pcall(caller, v))
end

--== CA_CA13_twin_loop_control
-- CA control for CA11/12: the same W written as a loop is NOT inlined at O2 (W frame expected)
local D = {3, -2, 7}
function GT(t)
	print(t, debug.info(2, "n"))
end
local function W(x)
	x = x * 2 + 1
	x = x * 2 + 1
	x = x * 2 + 1
	x = x * 2 + 1
	x = x * 2 + 1
	for i = 1, 3 do
		GT(i)
	end
	return x
end
local function caller(v)
	return W(v) + 1
end
for _, v in D do
	print(pcall(caller, v))
end

--== CA_CA14_loop_callee_real_call_sites
-- CA: W's source has a loop (unrolled in W's proto); W stays a real call at both the fixed-result site A and the
-- multret site B (`return W(v)`; W returns two values, so B is never inlined); the unrolled print is inlined at A after recompiling (frame lost) unless re-rolled
local D = {3, -2, 7}
local function gt_impl(t)
	print(t, debug.info(2, "n"), debug.info(3, "n"))
end
GT = gt_impl
local function W(x)
	x = x * 2 + 1
	x = x * 2 + 1
	x = x * 2 + 1
	x = x * 2 + 1
	x = x * 2 + 1
	for i = 1, 3 do
		GT(i)
	end
	return x, 0
end
local function siteA(v)
	local r = W(v)
	return r + 1
end
local function siteB(v)
	return W(v)
end
for _, v in D do
	print(pcall(siteA, v))
	print(pcall(siteB, v))
end

--== CA_CA15_twin_copies_inlined_A_multret_B
-- CA TWIN for a real-CALL constraint: W = hand-written copies (separate lines), INLINED at site A (cost under the
-- threshold) and a real call only at the multret site B (W returns two values: B is never inlined, whatever the cost). Re-rolling W because of
-- the real call at B makes W too expensive to inline at A (a restored A call or the A trace gains a W frame)
local D = {3, -2, 7}
local function gt_impl(t)
	print(t, debug.info(2, "n"), debug.info(3, "n"))
end
GT = gt_impl
local function W(x)
	x = x * 2 + 1
	x = x * 2 + 1
	x = x * 2 + 1
	x = x * 2 + 1
	x = x * 2 + 1
	GT(1)
	GT(2)
	GT(3)
	return x, 0
end
local function siteA(v)
	local r = W(v)
	return r + 1
end
local function siteB(v)
	return W(v)
end
for _, v in D do
	print(pcall(siteA, v))
	print(pcall(siteB, v))
end

--== CA_CA16_twin_copies_one_line_inlined_A_multret_B
-- CA TWIN as CA15 with the copies on one line (same line repetition as an unrolled one-line loop)
local D = {3, -2, 7}
local function gt_impl(t)
	print(t, debug.info(2, "n"), debug.info(3, "n"))
end
GT = gt_impl
local function W(x)
	x = x * 2 + 1
	x = x * 2 + 1
	x = x * 2 + 1
	x = x * 2 + 1
	x = x * 2 + 1
	GT(1) GT(2) GT(3)
	return x, 0
end
local function siteA(v)
	local r = W(v)
	return r + 1
end
local function siteB(v)
	return W(v)
end
for _, v in D do
	print(pcall(siteA, v))
	print(pcall(siteB, v))
end

--== CB_R5C_NEW7_quadratic_if_plain_1000
-- NEW7 = ledger CB (owner perf_c1; letter assigned by the lead 2026-11-03 ~22:19 UTC) (gen_r5c, PERFORMANCE -- not a harness failure: harness_r3 has no decompile time limit, so these cases PASS, only
-- slowly). Decompile time is QUADRATIC in the number of conditional updates of one local in a function. Shape: N
-- statements `if x == i then r = r + i end` (if WITHOUT else). Every then-branch redefines r, the false path skips the
-- redefinition, so the reaching-definition list (useDefs) of the read of r in statement i holds i definitions: the
-- lists sum to O(N^2). computeDefUse's walkDef and the v16 variable-web loops in analyzeProto (find / key / span over
-- every j.useDefs list, k15 lines 10619-10691) visit all of them (each about half of the `defuse` phase, both x4.3 per
-- doubling). Measured with the decompiler's own phase profiler (Decompiler._profile; work/phase.py BUILD SHAPES SIZES,
-- O2g0, one decompile, wall): k15 8d31dd76 N=500 0.27 s, 1000 1.03 s, 2000 4.09 s (defuse 0.22 / 0.90 / 3.78 s);
-- v16j 0.26 / 0.99 / 4.66 s; v15d 0.14 / 0.49 / 2.03 s. Linear controls: the same with `else r = r - 1` (every path
-- rewrites r) 1000 -> 0.15 s; speed_r1's `branches` family always has such an else, so speed tracking never saw this.
-- This entry: N=1000 (work/perfscale2.py shape if_plain).
local function f(x, y)
local r = 0
if x == 0 then r = r + 0 end
if x == 1 then r = r + 1 end
if x == 2 then r = r + 2 end
if x == 3 then r = r + 3 end
if x == 4 then r = r + 4 end
if x == 5 then r = r + 5 end
if x == 6 then r = r + 6 end
if x == 7 then r = r + 7 end
if x == 8 then r = r + 8 end
if x == 9 then r = r + 9 end
if x == 10 then r = r + 10 end
if x == 11 then r = r + 11 end
if x == 12 then r = r + 12 end
if x == 13 then r = r + 13 end
if x == 14 then r = r + 14 end
if x == 15 then r = r + 15 end
if x == 16 then r = r + 16 end
if x == 17 then r = r + 17 end
if x == 18 then r = r + 18 end
if x == 19 then r = r + 19 end
if x == 20 then r = r + 20 end
if x == 21 then r = r + 21 end
if x == 22 then r = r + 22 end
if x == 23 then r = r + 23 end
if x == 24 then r = r + 24 end
if x == 25 then r = r + 25 end
if x == 26 then r = r + 26 end
if x == 27 then r = r + 27 end
if x == 28 then r = r + 28 end
if x == 29 then r = r + 29 end
if x == 30 then r = r + 30 end
if x == 31 then r = r + 31 end
if x == 32 then r = r + 32 end
if x == 33 then r = r + 33 end
if x == 34 then r = r + 34 end
if x == 35 then r = r + 35 end
if x == 36 then r = r + 36 end
if x == 37 then r = r + 37 end
if x == 38 then r = r + 38 end
if x == 39 then r = r + 39 end
if x == 40 then r = r + 40 end
if x == 41 then r = r + 41 end
if x == 42 then r = r + 42 end
if x == 43 then r = r + 43 end
if x == 44 then r = r + 44 end
if x == 45 then r = r + 45 end
if x == 46 then r = r + 46 end
if x == 47 then r = r + 47 end
if x == 48 then r = r + 48 end
if x == 49 then r = r + 49 end
if x == 50 then r = r + 50 end
if x == 51 then r = r + 51 end
if x == 52 then r = r + 52 end
if x == 53 then r = r + 53 end
if x == 54 then r = r + 54 end
if x == 55 then r = r + 55 end
if x == 56 then r = r + 56 end
if x == 57 then r = r + 57 end
if x == 58 then r = r + 58 end
if x == 59 then r = r + 59 end
if x == 60 then r = r + 60 end
if x == 61 then r = r + 61 end
if x == 62 then r = r + 62 end
if x == 63 then r = r + 63 end
if x == 64 then r = r + 64 end
if x == 65 then r = r + 65 end
if x == 66 then r = r + 66 end
if x == 67 then r = r + 67 end
if x == 68 then r = r + 68 end
if x == 69 then r = r + 69 end
if x == 70 then r = r + 70 end
if x == 71 then r = r + 71 end
if x == 72 then r = r + 72 end
if x == 73 then r = r + 73 end
if x == 74 then r = r + 74 end
if x == 75 then r = r + 75 end
if x == 76 then r = r + 76 end
if x == 77 then r = r + 77 end
if x == 78 then r = r + 78 end
if x == 79 then r = r + 79 end
if x == 80 then r = r + 80 end
if x == 81 then r = r + 81 end
if x == 82 then r = r + 82 end
if x == 83 then r = r + 83 end
if x == 84 then r = r + 84 end
if x == 85 then r = r + 85 end
if x == 86 then r = r + 86 end
if x == 87 then r = r + 87 end
if x == 88 then r = r + 88 end
if x == 89 then r = r + 89 end
if x == 90 then r = r + 90 end
if x == 91 then r = r + 91 end
if x == 92 then r = r + 92 end
if x == 93 then r = r + 93 end
if x == 94 then r = r + 94 end
if x == 95 then r = r + 95 end
if x == 96 then r = r + 96 end
if x == 97 then r = r + 97 end
if x == 98 then r = r + 98 end
if x == 99 then r = r + 99 end
if x == 100 then r = r + 100 end
if x == 101 then r = r + 101 end
if x == 102 then r = r + 102 end
if x == 103 then r = r + 103 end
if x == 104 then r = r + 104 end
if x == 105 then r = r + 105 end
if x == 106 then r = r + 106 end
if x == 107 then r = r + 107 end
if x == 108 then r = r + 108 end
if x == 109 then r = r + 109 end
if x == 110 then r = r + 110 end
if x == 111 then r = r + 111 end
if x == 112 then r = r + 112 end
if x == 113 then r = r + 113 end
if x == 114 then r = r + 114 end
if x == 115 then r = r + 115 end
if x == 116 then r = r + 116 end
if x == 117 then r = r + 117 end
if x == 118 then r = r + 118 end
if x == 119 then r = r + 119 end
if x == 120 then r = r + 120 end
if x == 121 then r = r + 121 end
if x == 122 then r = r + 122 end
if x == 123 then r = r + 123 end
if x == 124 then r = r + 124 end
if x == 125 then r = r + 125 end
if x == 126 then r = r + 126 end
if x == 127 then r = r + 127 end
if x == 128 then r = r + 128 end
if x == 129 then r = r + 129 end
if x == 130 then r = r + 130 end
if x == 131 then r = r + 131 end
if x == 132 then r = r + 132 end
if x == 133 then r = r + 133 end
if x == 134 then r = r + 134 end
if x == 135 then r = r + 135 end
if x == 136 then r = r + 136 end
if x == 137 then r = r + 137 end
if x == 138 then r = r + 138 end
if x == 139 then r = r + 139 end
if x == 140 then r = r + 140 end
if x == 141 then r = r + 141 end
if x == 142 then r = r + 142 end
if x == 143 then r = r + 143 end
if x == 144 then r = r + 144 end
if x == 145 then r = r + 145 end
if x == 146 then r = r + 146 end
if x == 147 then r = r + 147 end
if x == 148 then r = r + 148 end
if x == 149 then r = r + 149 end
if x == 150 then r = r + 150 end
if x == 151 then r = r + 151 end
if x == 152 then r = r + 152 end
if x == 153 then r = r + 153 end
if x == 154 then r = r + 154 end
if x == 155 then r = r + 155 end
if x == 156 then r = r + 156 end
if x == 157 then r = r + 157 end
if x == 158 then r = r + 158 end
if x == 159 then r = r + 159 end
if x == 160 then r = r + 160 end
if x == 161 then r = r + 161 end
if x == 162 then r = r + 162 end
if x == 163 then r = r + 163 end
if x == 164 then r = r + 164 end
if x == 165 then r = r + 165 end
if x == 166 then r = r + 166 end
if x == 167 then r = r + 167 end
if x == 168 then r = r + 168 end
if x == 169 then r = r + 169 end
if x == 170 then r = r + 170 end
if x == 171 then r = r + 171 end
if x == 172 then r = r + 172 end
if x == 173 then r = r + 173 end
if x == 174 then r = r + 174 end
if x == 175 then r = r + 175 end
if x == 176 then r = r + 176 end
if x == 177 then r = r + 177 end
if x == 178 then r = r + 178 end
if x == 179 then r = r + 179 end
if x == 180 then r = r + 180 end
if x == 181 then r = r + 181 end
if x == 182 then r = r + 182 end
if x == 183 then r = r + 183 end
if x == 184 then r = r + 184 end
if x == 185 then r = r + 185 end
if x == 186 then r = r + 186 end
if x == 187 then r = r + 187 end
if x == 188 then r = r + 188 end
if x == 189 then r = r + 189 end
if x == 190 then r = r + 190 end
if x == 191 then r = r + 191 end
if x == 192 then r = r + 192 end
if x == 193 then r = r + 193 end
if x == 194 then r = r + 194 end
if x == 195 then r = r + 195 end
if x == 196 then r = r + 196 end
if x == 197 then r = r + 197 end
if x == 198 then r = r + 198 end
if x == 199 then r = r + 199 end
if x == 200 then r = r + 200 end
if x == 201 then r = r + 201 end
if x == 202 then r = r + 202 end
if x == 203 then r = r + 203 end
if x == 204 then r = r + 204 end
if x == 205 then r = r + 205 end
if x == 206 then r = r + 206 end
if x == 207 then r = r + 207 end
if x == 208 then r = r + 208 end
if x == 209 then r = r + 209 end
if x == 210 then r = r + 210 end
if x == 211 then r = r + 211 end
if x == 212 then r = r + 212 end
if x == 213 then r = r + 213 end
if x == 214 then r = r + 214 end
if x == 215 then r = r + 215 end
if x == 216 then r = r + 216 end
if x == 217 then r = r + 217 end
if x == 218 then r = r + 218 end
if x == 219 then r = r + 219 end
if x == 220 then r = r + 220 end
if x == 221 then r = r + 221 end
if x == 222 then r = r + 222 end
if x == 223 then r = r + 223 end
if x == 224 then r = r + 224 end
if x == 225 then r = r + 225 end
if x == 226 then r = r + 226 end
if x == 227 then r = r + 227 end
if x == 228 then r = r + 228 end
if x == 229 then r = r + 229 end
if x == 230 then r = r + 230 end
if x == 231 then r = r + 231 end
if x == 232 then r = r + 232 end
if x == 233 then r = r + 233 end
if x == 234 then r = r + 234 end
if x == 235 then r = r + 235 end
if x == 236 then r = r + 236 end
if x == 237 then r = r + 237 end
if x == 238 then r = r + 238 end
if x == 239 then r = r + 239 end
if x == 240 then r = r + 240 end
if x == 241 then r = r + 241 end
if x == 242 then r = r + 242 end
if x == 243 then r = r + 243 end
if x == 244 then r = r + 244 end
if x == 245 then r = r + 245 end
if x == 246 then r = r + 246 end
if x == 247 then r = r + 247 end
if x == 248 then r = r + 248 end
if x == 249 then r = r + 249 end
if x == 250 then r = r + 250 end
if x == 251 then r = r + 251 end
if x == 252 then r = r + 252 end
if x == 253 then r = r + 253 end
if x == 254 then r = r + 254 end
if x == 255 then r = r + 255 end
if x == 256 then r = r + 256 end
if x == 257 then r = r + 257 end
if x == 258 then r = r + 258 end
if x == 259 then r = r + 259 end
if x == 260 then r = r + 260 end
if x == 261 then r = r + 261 end
if x == 262 then r = r + 262 end
if x == 263 then r = r + 263 end
if x == 264 then r = r + 264 end
if x == 265 then r = r + 265 end
if x == 266 then r = r + 266 end
if x == 267 then r = r + 267 end
if x == 268 then r = r + 268 end
if x == 269 then r = r + 269 end
if x == 270 then r = r + 270 end
if x == 271 then r = r + 271 end
if x == 272 then r = r + 272 end
if x == 273 then r = r + 273 end
if x == 274 then r = r + 274 end
if x == 275 then r = r + 275 end
if x == 276 then r = r + 276 end
if x == 277 then r = r + 277 end
if x == 278 then r = r + 278 end
if x == 279 then r = r + 279 end
if x == 280 then r = r + 280 end
if x == 281 then r = r + 281 end
if x == 282 then r = r + 282 end
if x == 283 then r = r + 283 end
if x == 284 then r = r + 284 end
if x == 285 then r = r + 285 end
if x == 286 then r = r + 286 end
if x == 287 then r = r + 287 end
if x == 288 then r = r + 288 end
if x == 289 then r = r + 289 end
if x == 290 then r = r + 290 end
if x == 291 then r = r + 291 end
if x == 292 then r = r + 292 end
if x == 293 then r = r + 293 end
if x == 294 then r = r + 294 end
if x == 295 then r = r + 295 end
if x == 296 then r = r + 296 end
if x == 297 then r = r + 297 end
if x == 298 then r = r + 298 end
if x == 299 then r = r + 299 end
if x == 300 then r = r + 300 end
if x == 301 then r = r + 301 end
if x == 302 then r = r + 302 end
if x == 303 then r = r + 303 end
if x == 304 then r = r + 304 end
if x == 305 then r = r + 305 end
if x == 306 then r = r + 306 end
if x == 307 then r = r + 307 end
if x == 308 then r = r + 308 end
if x == 309 then r = r + 309 end
if x == 310 then r = r + 310 end
if x == 311 then r = r + 311 end
if x == 312 then r = r + 312 end
if x == 313 then r = r + 313 end
if x == 314 then r = r + 314 end
if x == 315 then r = r + 315 end
if x == 316 then r = r + 316 end
if x == 317 then r = r + 317 end
if x == 318 then r = r + 318 end
if x == 319 then r = r + 319 end
if x == 320 then r = r + 320 end
if x == 321 then r = r + 321 end
if x == 322 then r = r + 322 end
if x == 323 then r = r + 323 end
if x == 324 then r = r + 324 end
if x == 325 then r = r + 325 end
if x == 326 then r = r + 326 end
if x == 327 then r = r + 327 end
if x == 328 then r = r + 328 end
if x == 329 then r = r + 329 end
if x == 330 then r = r + 330 end
if x == 331 then r = r + 331 end
if x == 332 then r = r + 332 end
if x == 333 then r = r + 333 end
if x == 334 then r = r + 334 end
if x == 335 then r = r + 335 end
if x == 336 then r = r + 336 end
if x == 337 then r = r + 337 end
if x == 338 then r = r + 338 end
if x == 339 then r = r + 339 end
if x == 340 then r = r + 340 end
if x == 341 then r = r + 341 end
if x == 342 then r = r + 342 end
if x == 343 then r = r + 343 end
if x == 344 then r = r + 344 end
if x == 345 then r = r + 345 end
if x == 346 then r = r + 346 end
if x == 347 then r = r + 347 end
if x == 348 then r = r + 348 end
if x == 349 then r = r + 349 end
if x == 350 then r = r + 350 end
if x == 351 then r = r + 351 end
if x == 352 then r = r + 352 end
if x == 353 then r = r + 353 end
if x == 354 then r = r + 354 end
if x == 355 then r = r + 355 end
if x == 356 then r = r + 356 end
if x == 357 then r = r + 357 end
if x == 358 then r = r + 358 end
if x == 359 then r = r + 359 end
if x == 360 then r = r + 360 end
if x == 361 then r = r + 361 end
if x == 362 then r = r + 362 end
if x == 363 then r = r + 363 end
if x == 364 then r = r + 364 end
if x == 365 then r = r + 365 end
if x == 366 then r = r + 366 end
if x == 367 then r = r + 367 end
if x == 368 then r = r + 368 end
if x == 369 then r = r + 369 end
if x == 370 then r = r + 370 end
if x == 371 then r = r + 371 end
if x == 372 then r = r + 372 end
if x == 373 then r = r + 373 end
if x == 374 then r = r + 374 end
if x == 375 then r = r + 375 end
if x == 376 then r = r + 376 end
if x == 377 then r = r + 377 end
if x == 378 then r = r + 378 end
if x == 379 then r = r + 379 end
if x == 380 then r = r + 380 end
if x == 381 then r = r + 381 end
if x == 382 then r = r + 382 end
if x == 383 then r = r + 383 end
if x == 384 then r = r + 384 end
if x == 385 then r = r + 385 end
if x == 386 then r = r + 386 end
if x == 387 then r = r + 387 end
if x == 388 then r = r + 388 end
if x == 389 then r = r + 389 end
if x == 390 then r = r + 390 end
if x == 391 then r = r + 391 end
if x == 392 then r = r + 392 end
if x == 393 then r = r + 393 end
if x == 394 then r = r + 394 end
if x == 395 then r = r + 395 end
if x == 396 then r = r + 396 end
if x == 397 then r = r + 397 end
if x == 398 then r = r + 398 end
if x == 399 then r = r + 399 end
if x == 400 then r = r + 400 end
if x == 401 then r = r + 401 end
if x == 402 then r = r + 402 end
if x == 403 then r = r + 403 end
if x == 404 then r = r + 404 end
if x == 405 then r = r + 405 end
if x == 406 then r = r + 406 end
if x == 407 then r = r + 407 end
if x == 408 then r = r + 408 end
if x == 409 then r = r + 409 end
if x == 410 then r = r + 410 end
if x == 411 then r = r + 411 end
if x == 412 then r = r + 412 end
if x == 413 then r = r + 413 end
if x == 414 then r = r + 414 end
if x == 415 then r = r + 415 end
if x == 416 then r = r + 416 end
if x == 417 then r = r + 417 end
if x == 418 then r = r + 418 end
if x == 419 then r = r + 419 end
if x == 420 then r = r + 420 end
if x == 421 then r = r + 421 end
if x == 422 then r = r + 422 end
if x == 423 then r = r + 423 end
if x == 424 then r = r + 424 end
if x == 425 then r = r + 425 end
if x == 426 then r = r + 426 end
if x == 427 then r = r + 427 end
if x == 428 then r = r + 428 end
if x == 429 then r = r + 429 end
if x == 430 then r = r + 430 end
if x == 431 then r = r + 431 end
if x == 432 then r = r + 432 end
if x == 433 then r = r + 433 end
if x == 434 then r = r + 434 end
if x == 435 then r = r + 435 end
if x == 436 then r = r + 436 end
if x == 437 then r = r + 437 end
if x == 438 then r = r + 438 end
if x == 439 then r = r + 439 end
if x == 440 then r = r + 440 end
if x == 441 then r = r + 441 end
if x == 442 then r = r + 442 end
if x == 443 then r = r + 443 end
if x == 444 then r = r + 444 end
if x == 445 then r = r + 445 end
if x == 446 then r = r + 446 end
if x == 447 then r = r + 447 end
if x == 448 then r = r + 448 end
if x == 449 then r = r + 449 end
if x == 450 then r = r + 450 end
if x == 451 then r = r + 451 end
if x == 452 then r = r + 452 end
if x == 453 then r = r + 453 end
if x == 454 then r = r + 454 end
if x == 455 then r = r + 455 end
if x == 456 then r = r + 456 end
if x == 457 then r = r + 457 end
if x == 458 then r = r + 458 end
if x == 459 then r = r + 459 end
if x == 460 then r = r + 460 end
if x == 461 then r = r + 461 end
if x == 462 then r = r + 462 end
if x == 463 then r = r + 463 end
if x == 464 then r = r + 464 end
if x == 465 then r = r + 465 end
if x == 466 then r = r + 466 end
if x == 467 then r = r + 467 end
if x == 468 then r = r + 468 end
if x == 469 then r = r + 469 end
if x == 470 then r = r + 470 end
if x == 471 then r = r + 471 end
if x == 472 then r = r + 472 end
if x == 473 then r = r + 473 end
if x == 474 then r = r + 474 end
if x == 475 then r = r + 475 end
if x == 476 then r = r + 476 end
if x == 477 then r = r + 477 end
if x == 478 then r = r + 478 end
if x == 479 then r = r + 479 end
if x == 480 then r = r + 480 end
if x == 481 then r = r + 481 end
if x == 482 then r = r + 482 end
if x == 483 then r = r + 483 end
if x == 484 then r = r + 484 end
if x == 485 then r = r + 485 end
if x == 486 then r = r + 486 end
if x == 487 then r = r + 487 end
if x == 488 then r = r + 488 end
if x == 489 then r = r + 489 end
if x == 490 then r = r + 490 end
if x == 491 then r = r + 491 end
if x == 492 then r = r + 492 end
if x == 493 then r = r + 493 end
if x == 494 then r = r + 494 end
if x == 495 then r = r + 495 end
if x == 496 then r = r + 496 end
if x == 497 then r = r + 497 end
if x == 498 then r = r + 498 end
if x == 499 then r = r + 499 end
if x == 500 then r = r + 500 end
if x == 501 then r = r + 501 end
if x == 502 then r = r + 502 end
if x == 503 then r = r + 503 end
if x == 504 then r = r + 504 end
if x == 505 then r = r + 505 end
if x == 506 then r = r + 506 end
if x == 507 then r = r + 507 end
if x == 508 then r = r + 508 end
if x == 509 then r = r + 509 end
if x == 510 then r = r + 510 end
if x == 511 then r = r + 511 end
if x == 512 then r = r + 512 end
if x == 513 then r = r + 513 end
if x == 514 then r = r + 514 end
if x == 515 then r = r + 515 end
if x == 516 then r = r + 516 end
if x == 517 then r = r + 517 end
if x == 518 then r = r + 518 end
if x == 519 then r = r + 519 end
if x == 520 then r = r + 520 end
if x == 521 then r = r + 521 end
if x == 522 then r = r + 522 end
if x == 523 then r = r + 523 end
if x == 524 then r = r + 524 end
if x == 525 then r = r + 525 end
if x == 526 then r = r + 526 end
if x == 527 then r = r + 527 end
if x == 528 then r = r + 528 end
if x == 529 then r = r + 529 end
if x == 530 then r = r + 530 end
if x == 531 then r = r + 531 end
if x == 532 then r = r + 532 end
if x == 533 then r = r + 533 end
if x == 534 then r = r + 534 end
if x == 535 then r = r + 535 end
if x == 536 then r = r + 536 end
if x == 537 then r = r + 537 end
if x == 538 then r = r + 538 end
if x == 539 then r = r + 539 end
if x == 540 then r = r + 540 end
if x == 541 then r = r + 541 end
if x == 542 then r = r + 542 end
if x == 543 then r = r + 543 end
if x == 544 then r = r + 544 end
if x == 545 then r = r + 545 end
if x == 546 then r = r + 546 end
if x == 547 then r = r + 547 end
if x == 548 then r = r + 548 end
if x == 549 then r = r + 549 end
if x == 550 then r = r + 550 end
if x == 551 then r = r + 551 end
if x == 552 then r = r + 552 end
if x == 553 then r = r + 553 end
if x == 554 then r = r + 554 end
if x == 555 then r = r + 555 end
if x == 556 then r = r + 556 end
if x == 557 then r = r + 557 end
if x == 558 then r = r + 558 end
if x == 559 then r = r + 559 end
if x == 560 then r = r + 560 end
if x == 561 then r = r + 561 end
if x == 562 then r = r + 562 end
if x == 563 then r = r + 563 end
if x == 564 then r = r + 564 end
if x == 565 then r = r + 565 end
if x == 566 then r = r + 566 end
if x == 567 then r = r + 567 end
if x == 568 then r = r + 568 end
if x == 569 then r = r + 569 end
if x == 570 then r = r + 570 end
if x == 571 then r = r + 571 end
if x == 572 then r = r + 572 end
if x == 573 then r = r + 573 end
if x == 574 then r = r + 574 end
if x == 575 then r = r + 575 end
if x == 576 then r = r + 576 end
if x == 577 then r = r + 577 end
if x == 578 then r = r + 578 end
if x == 579 then r = r + 579 end
if x == 580 then r = r + 580 end
if x == 581 then r = r + 581 end
if x == 582 then r = r + 582 end
if x == 583 then r = r + 583 end
if x == 584 then r = r + 584 end
if x == 585 then r = r + 585 end
if x == 586 then r = r + 586 end
if x == 587 then r = r + 587 end
if x == 588 then r = r + 588 end
if x == 589 then r = r + 589 end
if x == 590 then r = r + 590 end
if x == 591 then r = r + 591 end
if x == 592 then r = r + 592 end
if x == 593 then r = r + 593 end
if x == 594 then r = r + 594 end
if x == 595 then r = r + 595 end
if x == 596 then r = r + 596 end
if x == 597 then r = r + 597 end
if x == 598 then r = r + 598 end
if x == 599 then r = r + 599 end
if x == 600 then r = r + 600 end
if x == 601 then r = r + 601 end
if x == 602 then r = r + 602 end
if x == 603 then r = r + 603 end
if x == 604 then r = r + 604 end
if x == 605 then r = r + 605 end
if x == 606 then r = r + 606 end
if x == 607 then r = r + 607 end
if x == 608 then r = r + 608 end
if x == 609 then r = r + 609 end
if x == 610 then r = r + 610 end
if x == 611 then r = r + 611 end
if x == 612 then r = r + 612 end
if x == 613 then r = r + 613 end
if x == 614 then r = r + 614 end
if x == 615 then r = r + 615 end
if x == 616 then r = r + 616 end
if x == 617 then r = r + 617 end
if x == 618 then r = r + 618 end
if x == 619 then r = r + 619 end
if x == 620 then r = r + 620 end
if x == 621 then r = r + 621 end
if x == 622 then r = r + 622 end
if x == 623 then r = r + 623 end
if x == 624 then r = r + 624 end
if x == 625 then r = r + 625 end
if x == 626 then r = r + 626 end
if x == 627 then r = r + 627 end
if x == 628 then r = r + 628 end
if x == 629 then r = r + 629 end
if x == 630 then r = r + 630 end
if x == 631 then r = r + 631 end
if x == 632 then r = r + 632 end
if x == 633 then r = r + 633 end
if x == 634 then r = r + 634 end
if x == 635 then r = r + 635 end
if x == 636 then r = r + 636 end
if x == 637 then r = r + 637 end
if x == 638 then r = r + 638 end
if x == 639 then r = r + 639 end
if x == 640 then r = r + 640 end
if x == 641 then r = r + 641 end
if x == 642 then r = r + 642 end
if x == 643 then r = r + 643 end
if x == 644 then r = r + 644 end
if x == 645 then r = r + 645 end
if x == 646 then r = r + 646 end
if x == 647 then r = r + 647 end
if x == 648 then r = r + 648 end
if x == 649 then r = r + 649 end
if x == 650 then r = r + 650 end
if x == 651 then r = r + 651 end
if x == 652 then r = r + 652 end
if x == 653 then r = r + 653 end
if x == 654 then r = r + 654 end
if x == 655 then r = r + 655 end
if x == 656 then r = r + 656 end
if x == 657 then r = r + 657 end
if x == 658 then r = r + 658 end
if x == 659 then r = r + 659 end
if x == 660 then r = r + 660 end
if x == 661 then r = r + 661 end
if x == 662 then r = r + 662 end
if x == 663 then r = r + 663 end
if x == 664 then r = r + 664 end
if x == 665 then r = r + 665 end
if x == 666 then r = r + 666 end
if x == 667 then r = r + 667 end
if x == 668 then r = r + 668 end
if x == 669 then r = r + 669 end
if x == 670 then r = r + 670 end
if x == 671 then r = r + 671 end
if x == 672 then r = r + 672 end
if x == 673 then r = r + 673 end
if x == 674 then r = r + 674 end
if x == 675 then r = r + 675 end
if x == 676 then r = r + 676 end
if x == 677 then r = r + 677 end
if x == 678 then r = r + 678 end
if x == 679 then r = r + 679 end
if x == 680 then r = r + 680 end
if x == 681 then r = r + 681 end
if x == 682 then r = r + 682 end
if x == 683 then r = r + 683 end
if x == 684 then r = r + 684 end
if x == 685 then r = r + 685 end
if x == 686 then r = r + 686 end
if x == 687 then r = r + 687 end
if x == 688 then r = r + 688 end
if x == 689 then r = r + 689 end
if x == 690 then r = r + 690 end
if x == 691 then r = r + 691 end
if x == 692 then r = r + 692 end
if x == 693 then r = r + 693 end
if x == 694 then r = r + 694 end
if x == 695 then r = r + 695 end
if x == 696 then r = r + 696 end
if x == 697 then r = r + 697 end
if x == 698 then r = r + 698 end
if x == 699 then r = r + 699 end
if x == 700 then r = r + 700 end
if x == 701 then r = r + 701 end
if x == 702 then r = r + 702 end
if x == 703 then r = r + 703 end
if x == 704 then r = r + 704 end
if x == 705 then r = r + 705 end
if x == 706 then r = r + 706 end
if x == 707 then r = r + 707 end
if x == 708 then r = r + 708 end
if x == 709 then r = r + 709 end
if x == 710 then r = r + 710 end
if x == 711 then r = r + 711 end
if x == 712 then r = r + 712 end
if x == 713 then r = r + 713 end
if x == 714 then r = r + 714 end
if x == 715 then r = r + 715 end
if x == 716 then r = r + 716 end
if x == 717 then r = r + 717 end
if x == 718 then r = r + 718 end
if x == 719 then r = r + 719 end
if x == 720 then r = r + 720 end
if x == 721 then r = r + 721 end
if x == 722 then r = r + 722 end
if x == 723 then r = r + 723 end
if x == 724 then r = r + 724 end
if x == 725 then r = r + 725 end
if x == 726 then r = r + 726 end
if x == 727 then r = r + 727 end
if x == 728 then r = r + 728 end
if x == 729 then r = r + 729 end
if x == 730 then r = r + 730 end
if x == 731 then r = r + 731 end
if x == 732 then r = r + 732 end
if x == 733 then r = r + 733 end
if x == 734 then r = r + 734 end
if x == 735 then r = r + 735 end
if x == 736 then r = r + 736 end
if x == 737 then r = r + 737 end
if x == 738 then r = r + 738 end
if x == 739 then r = r + 739 end
if x == 740 then r = r + 740 end
if x == 741 then r = r + 741 end
if x == 742 then r = r + 742 end
if x == 743 then r = r + 743 end
if x == 744 then r = r + 744 end
if x == 745 then r = r + 745 end
if x == 746 then r = r + 746 end
if x == 747 then r = r + 747 end
if x == 748 then r = r + 748 end
if x == 749 then r = r + 749 end
if x == 750 then r = r + 750 end
if x == 751 then r = r + 751 end
if x == 752 then r = r + 752 end
if x == 753 then r = r + 753 end
if x == 754 then r = r + 754 end
if x == 755 then r = r + 755 end
if x == 756 then r = r + 756 end
if x == 757 then r = r + 757 end
if x == 758 then r = r + 758 end
if x == 759 then r = r + 759 end
if x == 760 then r = r + 760 end
if x == 761 then r = r + 761 end
if x == 762 then r = r + 762 end
if x == 763 then r = r + 763 end
if x == 764 then r = r + 764 end
if x == 765 then r = r + 765 end
if x == 766 then r = r + 766 end
if x == 767 then r = r + 767 end
if x == 768 then r = r + 768 end
if x == 769 then r = r + 769 end
if x == 770 then r = r + 770 end
if x == 771 then r = r + 771 end
if x == 772 then r = r + 772 end
if x == 773 then r = r + 773 end
if x == 774 then r = r + 774 end
if x == 775 then r = r + 775 end
if x == 776 then r = r + 776 end
if x == 777 then r = r + 777 end
if x == 778 then r = r + 778 end
if x == 779 then r = r + 779 end
if x == 780 then r = r + 780 end
if x == 781 then r = r + 781 end
if x == 782 then r = r + 782 end
if x == 783 then r = r + 783 end
if x == 784 then r = r + 784 end
if x == 785 then r = r + 785 end
if x == 786 then r = r + 786 end
if x == 787 then r = r + 787 end
if x == 788 then r = r + 788 end
if x == 789 then r = r + 789 end
if x == 790 then r = r + 790 end
if x == 791 then r = r + 791 end
if x == 792 then r = r + 792 end
if x == 793 then r = r + 793 end
if x == 794 then r = r + 794 end
if x == 795 then r = r + 795 end
if x == 796 then r = r + 796 end
if x == 797 then r = r + 797 end
if x == 798 then r = r + 798 end
if x == 799 then r = r + 799 end
if x == 800 then r = r + 800 end
if x == 801 then r = r + 801 end
if x == 802 then r = r + 802 end
if x == 803 then r = r + 803 end
if x == 804 then r = r + 804 end
if x == 805 then r = r + 805 end
if x == 806 then r = r + 806 end
if x == 807 then r = r + 807 end
if x == 808 then r = r + 808 end
if x == 809 then r = r + 809 end
if x == 810 then r = r + 810 end
if x == 811 then r = r + 811 end
if x == 812 then r = r + 812 end
if x == 813 then r = r + 813 end
if x == 814 then r = r + 814 end
if x == 815 then r = r + 815 end
if x == 816 then r = r + 816 end
if x == 817 then r = r + 817 end
if x == 818 then r = r + 818 end
if x == 819 then r = r + 819 end
if x == 820 then r = r + 820 end
if x == 821 then r = r + 821 end
if x == 822 then r = r + 822 end
if x == 823 then r = r + 823 end
if x == 824 then r = r + 824 end
if x == 825 then r = r + 825 end
if x == 826 then r = r + 826 end
if x == 827 then r = r + 827 end
if x == 828 then r = r + 828 end
if x == 829 then r = r + 829 end
if x == 830 then r = r + 830 end
if x == 831 then r = r + 831 end
if x == 832 then r = r + 832 end
if x == 833 then r = r + 833 end
if x == 834 then r = r + 834 end
if x == 835 then r = r + 835 end
if x == 836 then r = r + 836 end
if x == 837 then r = r + 837 end
if x == 838 then r = r + 838 end
if x == 839 then r = r + 839 end
if x == 840 then r = r + 840 end
if x == 841 then r = r + 841 end
if x == 842 then r = r + 842 end
if x == 843 then r = r + 843 end
if x == 844 then r = r + 844 end
if x == 845 then r = r + 845 end
if x == 846 then r = r + 846 end
if x == 847 then r = r + 847 end
if x == 848 then r = r + 848 end
if x == 849 then r = r + 849 end
if x == 850 then r = r + 850 end
if x == 851 then r = r + 851 end
if x == 852 then r = r + 852 end
if x == 853 then r = r + 853 end
if x == 854 then r = r + 854 end
if x == 855 then r = r + 855 end
if x == 856 then r = r + 856 end
if x == 857 then r = r + 857 end
if x == 858 then r = r + 858 end
if x == 859 then r = r + 859 end
if x == 860 then r = r + 860 end
if x == 861 then r = r + 861 end
if x == 862 then r = r + 862 end
if x == 863 then r = r + 863 end
if x == 864 then r = r + 864 end
if x == 865 then r = r + 865 end
if x == 866 then r = r + 866 end
if x == 867 then r = r + 867 end
if x == 868 then r = r + 868 end
if x == 869 then r = r + 869 end
if x == 870 then r = r + 870 end
if x == 871 then r = r + 871 end
if x == 872 then r = r + 872 end
if x == 873 then r = r + 873 end
if x == 874 then r = r + 874 end
if x == 875 then r = r + 875 end
if x == 876 then r = r + 876 end
if x == 877 then r = r + 877 end
if x == 878 then r = r + 878 end
if x == 879 then r = r + 879 end
if x == 880 then r = r + 880 end
if x == 881 then r = r + 881 end
if x == 882 then r = r + 882 end
if x == 883 then r = r + 883 end
if x == 884 then r = r + 884 end
if x == 885 then r = r + 885 end
if x == 886 then r = r + 886 end
if x == 887 then r = r + 887 end
if x == 888 then r = r + 888 end
if x == 889 then r = r + 889 end
if x == 890 then r = r + 890 end
if x == 891 then r = r + 891 end
if x == 892 then r = r + 892 end
if x == 893 then r = r + 893 end
if x == 894 then r = r + 894 end
if x == 895 then r = r + 895 end
if x == 896 then r = r + 896 end
if x == 897 then r = r + 897 end
if x == 898 then r = r + 898 end
if x == 899 then r = r + 899 end
if x == 900 then r = r + 900 end
if x == 901 then r = r + 901 end
if x == 902 then r = r + 902 end
if x == 903 then r = r + 903 end
if x == 904 then r = r + 904 end
if x == 905 then r = r + 905 end
if x == 906 then r = r + 906 end
if x == 907 then r = r + 907 end
if x == 908 then r = r + 908 end
if x == 909 then r = r + 909 end
if x == 910 then r = r + 910 end
if x == 911 then r = r + 911 end
if x == 912 then r = r + 912 end
if x == 913 then r = r + 913 end
if x == 914 then r = r + 914 end
if x == 915 then r = r + 915 end
if x == 916 then r = r + 916 end
if x == 917 then r = r + 917 end
if x == 918 then r = r + 918 end
if x == 919 then r = r + 919 end
if x == 920 then r = r + 920 end
if x == 921 then r = r + 921 end
if x == 922 then r = r + 922 end
if x == 923 then r = r + 923 end
if x == 924 then r = r + 924 end
if x == 925 then r = r + 925 end
if x == 926 then r = r + 926 end
if x == 927 then r = r + 927 end
if x == 928 then r = r + 928 end
if x == 929 then r = r + 929 end
if x == 930 then r = r + 930 end
if x == 931 then r = r + 931 end
if x == 932 then r = r + 932 end
if x == 933 then r = r + 933 end
if x == 934 then r = r + 934 end
if x == 935 then r = r + 935 end
if x == 936 then r = r + 936 end
if x == 937 then r = r + 937 end
if x == 938 then r = r + 938 end
if x == 939 then r = r + 939 end
if x == 940 then r = r + 940 end
if x == 941 then r = r + 941 end
if x == 942 then r = r + 942 end
if x == 943 then r = r + 943 end
if x == 944 then r = r + 944 end
if x == 945 then r = r + 945 end
if x == 946 then r = r + 946 end
if x == 947 then r = r + 947 end
if x == 948 then r = r + 948 end
if x == 949 then r = r + 949 end
if x == 950 then r = r + 950 end
if x == 951 then r = r + 951 end
if x == 952 then r = r + 952 end
if x == 953 then r = r + 953 end
if x == 954 then r = r + 954 end
if x == 955 then r = r + 955 end
if x == 956 then r = r + 956 end
if x == 957 then r = r + 957 end
if x == 958 then r = r + 958 end
if x == 959 then r = r + 959 end
if x == 960 then r = r + 960 end
if x == 961 then r = r + 961 end
if x == 962 then r = r + 962 end
if x == 963 then r = r + 963 end
if x == 964 then r = r + 964 end
if x == 965 then r = r + 965 end
if x == 966 then r = r + 966 end
if x == 967 then r = r + 967 end
if x == 968 then r = r + 968 end
if x == 969 then r = r + 969 end
if x == 970 then r = r + 970 end
if x == 971 then r = r + 971 end
if x == 972 then r = r + 972 end
if x == 973 then r = r + 973 end
if x == 974 then r = r + 974 end
if x == 975 then r = r + 975 end
if x == 976 then r = r + 976 end
if x == 977 then r = r + 977 end
if x == 978 then r = r + 978 end
if x == 979 then r = r + 979 end
if x == 980 then r = r + 980 end
if x == 981 then r = r + 981 end
if x == 982 then r = r + 982 end
if x == 983 then r = r + 983 end
if x == 984 then r = r + 984 end
if x == 985 then r = r + 985 end
if x == 986 then r = r + 986 end
if x == 987 then r = r + 987 end
if x == 988 then r = r + 988 end
if x == 989 then r = r + 989 end
if x == 990 then r = r + 990 end
if x == 991 then r = r + 991 end
if x == 992 then r = r + 992 end
if x == 993 then r = r + 993 end
if x == 994 then r = r + 994 end
if x == 995 then r = r + 995 end
if x == 996 then r = r + 996 end
if x == 997 then r = r + 997 end
if x == 998 then r = r + 998 end
if x == 999 then r = r + 999 end
return r
end
print(f(3, true), f(77, false), f(-1, nil))

--== CB_R5C_NEW7_quadratic_if_elseif_1000
-- NEW7 = CB (see the first entry): `if x == i then r = r + i elseif x > i then r = r - 1 end` x N (two conditional
-- definitions per statement, no else). k15 O2g0: N=500 1.10 s, 1000 4.11 s, 2000 16.92 s (defuse 16.19 s); v16j
-- 1.25 / 4.37 / 17.67 s; v15d 0.55 / 2.11 / 8.68 s. This entry: N=1000 (shape if_elseif).
local function f(x, y)
local r = 0
if x == 0 then r = r + 0 elseif x > 0 then r = r - 1 end
if x == 1 then r = r + 1 elseif x > 1 then r = r - 1 end
if x == 2 then r = r + 2 elseif x > 2 then r = r - 1 end
if x == 3 then r = r + 3 elseif x > 3 then r = r - 1 end
if x == 4 then r = r + 4 elseif x > 4 then r = r - 1 end
if x == 5 then r = r + 5 elseif x > 5 then r = r - 1 end
if x == 6 then r = r + 6 elseif x > 6 then r = r - 1 end
if x == 7 then r = r + 7 elseif x > 7 then r = r - 1 end
if x == 8 then r = r + 8 elseif x > 8 then r = r - 1 end
if x == 9 then r = r + 9 elseif x > 9 then r = r - 1 end
if x == 10 then r = r + 10 elseif x > 10 then r = r - 1 end
if x == 11 then r = r + 11 elseif x > 11 then r = r - 1 end
if x == 12 then r = r + 12 elseif x > 12 then r = r - 1 end
if x == 13 then r = r + 13 elseif x > 13 then r = r - 1 end
if x == 14 then r = r + 14 elseif x > 14 then r = r - 1 end
if x == 15 then r = r + 15 elseif x > 15 then r = r - 1 end
if x == 16 then r = r + 16 elseif x > 16 then r = r - 1 end
if x == 17 then r = r + 17 elseif x > 17 then r = r - 1 end
if x == 18 then r = r + 18 elseif x > 18 then r = r - 1 end
if x == 19 then r = r + 19 elseif x > 19 then r = r - 1 end
if x == 20 then r = r + 20 elseif x > 20 then r = r - 1 end
if x == 21 then r = r + 21 elseif x > 21 then r = r - 1 end
if x == 22 then r = r + 22 elseif x > 22 then r = r - 1 end
if x == 23 then r = r + 23 elseif x > 23 then r = r - 1 end
if x == 24 then r = r + 24 elseif x > 24 then r = r - 1 end
if x == 25 then r = r + 25 elseif x > 25 then r = r - 1 end
if x == 26 then r = r + 26 elseif x > 26 then r = r - 1 end
if x == 27 then r = r + 27 elseif x > 27 then r = r - 1 end
if x == 28 then r = r + 28 elseif x > 28 then r = r - 1 end
if x == 29 then r = r + 29 elseif x > 29 then r = r - 1 end
if x == 30 then r = r + 30 elseif x > 30 then r = r - 1 end
if x == 31 then r = r + 31 elseif x > 31 then r = r - 1 end
if x == 32 then r = r + 32 elseif x > 32 then r = r - 1 end
if x == 33 then r = r + 33 elseif x > 33 then r = r - 1 end
if x == 34 then r = r + 34 elseif x > 34 then r = r - 1 end
if x == 35 then r = r + 35 elseif x > 35 then r = r - 1 end
if x == 36 then r = r + 36 elseif x > 36 then r = r - 1 end
if x == 37 then r = r + 37 elseif x > 37 then r = r - 1 end
if x == 38 then r = r + 38 elseif x > 38 then r = r - 1 end
if x == 39 then r = r + 39 elseif x > 39 then r = r - 1 end
if x == 40 then r = r + 40 elseif x > 40 then r = r - 1 end
if x == 41 then r = r + 41 elseif x > 41 then r = r - 1 end
if x == 42 then r = r + 42 elseif x > 42 then r = r - 1 end
if x == 43 then r = r + 43 elseif x > 43 then r = r - 1 end
if x == 44 then r = r + 44 elseif x > 44 then r = r - 1 end
if x == 45 then r = r + 45 elseif x > 45 then r = r - 1 end
if x == 46 then r = r + 46 elseif x > 46 then r = r - 1 end
if x == 47 then r = r + 47 elseif x > 47 then r = r - 1 end
if x == 48 then r = r + 48 elseif x > 48 then r = r - 1 end
if x == 49 then r = r + 49 elseif x > 49 then r = r - 1 end
if x == 50 then r = r + 50 elseif x > 50 then r = r - 1 end
if x == 51 then r = r + 51 elseif x > 51 then r = r - 1 end
if x == 52 then r = r + 52 elseif x > 52 then r = r - 1 end
if x == 53 then r = r + 53 elseif x > 53 then r = r - 1 end
if x == 54 then r = r + 54 elseif x > 54 then r = r - 1 end
if x == 55 then r = r + 55 elseif x > 55 then r = r - 1 end
if x == 56 then r = r + 56 elseif x > 56 then r = r - 1 end
if x == 57 then r = r + 57 elseif x > 57 then r = r - 1 end
if x == 58 then r = r + 58 elseif x > 58 then r = r - 1 end
if x == 59 then r = r + 59 elseif x > 59 then r = r - 1 end
if x == 60 then r = r + 60 elseif x > 60 then r = r - 1 end
if x == 61 then r = r + 61 elseif x > 61 then r = r - 1 end
if x == 62 then r = r + 62 elseif x > 62 then r = r - 1 end
if x == 63 then r = r + 63 elseif x > 63 then r = r - 1 end
if x == 64 then r = r + 64 elseif x > 64 then r = r - 1 end
if x == 65 then r = r + 65 elseif x > 65 then r = r - 1 end
if x == 66 then r = r + 66 elseif x > 66 then r = r - 1 end
if x == 67 then r = r + 67 elseif x > 67 then r = r - 1 end
if x == 68 then r = r + 68 elseif x > 68 then r = r - 1 end
if x == 69 then r = r + 69 elseif x > 69 then r = r - 1 end
if x == 70 then r = r + 70 elseif x > 70 then r = r - 1 end
if x == 71 then r = r + 71 elseif x > 71 then r = r - 1 end
if x == 72 then r = r + 72 elseif x > 72 then r = r - 1 end
if x == 73 then r = r + 73 elseif x > 73 then r = r - 1 end
if x == 74 then r = r + 74 elseif x > 74 then r = r - 1 end
if x == 75 then r = r + 75 elseif x > 75 then r = r - 1 end
if x == 76 then r = r + 76 elseif x > 76 then r = r - 1 end
if x == 77 then r = r + 77 elseif x > 77 then r = r - 1 end
if x == 78 then r = r + 78 elseif x > 78 then r = r - 1 end
if x == 79 then r = r + 79 elseif x > 79 then r = r - 1 end
if x == 80 then r = r + 80 elseif x > 80 then r = r - 1 end
if x == 81 then r = r + 81 elseif x > 81 then r = r - 1 end
if x == 82 then r = r + 82 elseif x > 82 then r = r - 1 end
if x == 83 then r = r + 83 elseif x > 83 then r = r - 1 end
if x == 84 then r = r + 84 elseif x > 84 then r = r - 1 end
if x == 85 then r = r + 85 elseif x > 85 then r = r - 1 end
if x == 86 then r = r + 86 elseif x > 86 then r = r - 1 end
if x == 87 then r = r + 87 elseif x > 87 then r = r - 1 end
if x == 88 then r = r + 88 elseif x > 88 then r = r - 1 end
if x == 89 then r = r + 89 elseif x > 89 then r = r - 1 end
if x == 90 then r = r + 90 elseif x > 90 then r = r - 1 end
if x == 91 then r = r + 91 elseif x > 91 then r = r - 1 end
if x == 92 then r = r + 92 elseif x > 92 then r = r - 1 end
if x == 93 then r = r + 93 elseif x > 93 then r = r - 1 end
if x == 94 then r = r + 94 elseif x > 94 then r = r - 1 end
if x == 95 then r = r + 95 elseif x > 95 then r = r - 1 end
if x == 96 then r = r + 96 elseif x > 96 then r = r - 1 end
if x == 97 then r = r + 97 elseif x > 97 then r = r - 1 end
if x == 98 then r = r + 98 elseif x > 98 then r = r - 1 end
if x == 99 then r = r + 99 elseif x > 99 then r = r - 1 end
if x == 100 then r = r + 100 elseif x > 100 then r = r - 1 end
if x == 101 then r = r + 101 elseif x > 101 then r = r - 1 end
if x == 102 then r = r + 102 elseif x > 102 then r = r - 1 end
if x == 103 then r = r + 103 elseif x > 103 then r = r - 1 end
if x == 104 then r = r + 104 elseif x > 104 then r = r - 1 end
if x == 105 then r = r + 105 elseif x > 105 then r = r - 1 end
if x == 106 then r = r + 106 elseif x > 106 then r = r - 1 end
if x == 107 then r = r + 107 elseif x > 107 then r = r - 1 end
if x == 108 then r = r + 108 elseif x > 108 then r = r - 1 end
if x == 109 then r = r + 109 elseif x > 109 then r = r - 1 end
if x == 110 then r = r + 110 elseif x > 110 then r = r - 1 end
if x == 111 then r = r + 111 elseif x > 111 then r = r - 1 end
if x == 112 then r = r + 112 elseif x > 112 then r = r - 1 end
if x == 113 then r = r + 113 elseif x > 113 then r = r - 1 end
if x == 114 then r = r + 114 elseif x > 114 then r = r - 1 end
if x == 115 then r = r + 115 elseif x > 115 then r = r - 1 end
if x == 116 then r = r + 116 elseif x > 116 then r = r - 1 end
if x == 117 then r = r + 117 elseif x > 117 then r = r - 1 end
if x == 118 then r = r + 118 elseif x > 118 then r = r - 1 end
if x == 119 then r = r + 119 elseif x > 119 then r = r - 1 end
if x == 120 then r = r + 120 elseif x > 120 then r = r - 1 end
if x == 121 then r = r + 121 elseif x > 121 then r = r - 1 end
if x == 122 then r = r + 122 elseif x > 122 then r = r - 1 end
if x == 123 then r = r + 123 elseif x > 123 then r = r - 1 end
if x == 124 then r = r + 124 elseif x > 124 then r = r - 1 end
if x == 125 then r = r + 125 elseif x > 125 then r = r - 1 end
if x == 126 then r = r + 126 elseif x > 126 then r = r - 1 end
if x == 127 then r = r + 127 elseif x > 127 then r = r - 1 end
if x == 128 then r = r + 128 elseif x > 128 then r = r - 1 end
if x == 129 then r = r + 129 elseif x > 129 then r = r - 1 end
if x == 130 then r = r + 130 elseif x > 130 then r = r - 1 end
if x == 131 then r = r + 131 elseif x > 131 then r = r - 1 end
if x == 132 then r = r + 132 elseif x > 132 then r = r - 1 end
if x == 133 then r = r + 133 elseif x > 133 then r = r - 1 end
if x == 134 then r = r + 134 elseif x > 134 then r = r - 1 end
if x == 135 then r = r + 135 elseif x > 135 then r = r - 1 end
if x == 136 then r = r + 136 elseif x > 136 then r = r - 1 end
if x == 137 then r = r + 137 elseif x > 137 then r = r - 1 end
if x == 138 then r = r + 138 elseif x > 138 then r = r - 1 end
if x == 139 then r = r + 139 elseif x > 139 then r = r - 1 end
if x == 140 then r = r + 140 elseif x > 140 then r = r - 1 end
if x == 141 then r = r + 141 elseif x > 141 then r = r - 1 end
if x == 142 then r = r + 142 elseif x > 142 then r = r - 1 end
if x == 143 then r = r + 143 elseif x > 143 then r = r - 1 end
if x == 144 then r = r + 144 elseif x > 144 then r = r - 1 end
if x == 145 then r = r + 145 elseif x > 145 then r = r - 1 end
if x == 146 then r = r + 146 elseif x > 146 then r = r - 1 end
if x == 147 then r = r + 147 elseif x > 147 then r = r - 1 end
if x == 148 then r = r + 148 elseif x > 148 then r = r - 1 end
if x == 149 then r = r + 149 elseif x > 149 then r = r - 1 end
if x == 150 then r = r + 150 elseif x > 150 then r = r - 1 end
if x == 151 then r = r + 151 elseif x > 151 then r = r - 1 end
if x == 152 then r = r + 152 elseif x > 152 then r = r - 1 end
if x == 153 then r = r + 153 elseif x > 153 then r = r - 1 end
if x == 154 then r = r + 154 elseif x > 154 then r = r - 1 end
if x == 155 then r = r + 155 elseif x > 155 then r = r - 1 end
if x == 156 then r = r + 156 elseif x > 156 then r = r - 1 end
if x == 157 then r = r + 157 elseif x > 157 then r = r - 1 end
if x == 158 then r = r + 158 elseif x > 158 then r = r - 1 end
if x == 159 then r = r + 159 elseif x > 159 then r = r - 1 end
if x == 160 then r = r + 160 elseif x > 160 then r = r - 1 end
if x == 161 then r = r + 161 elseif x > 161 then r = r - 1 end
if x == 162 then r = r + 162 elseif x > 162 then r = r - 1 end
if x == 163 then r = r + 163 elseif x > 163 then r = r - 1 end
if x == 164 then r = r + 164 elseif x > 164 then r = r - 1 end
if x == 165 then r = r + 165 elseif x > 165 then r = r - 1 end
if x == 166 then r = r + 166 elseif x > 166 then r = r - 1 end
if x == 167 then r = r + 167 elseif x > 167 then r = r - 1 end
if x == 168 then r = r + 168 elseif x > 168 then r = r - 1 end
if x == 169 then r = r + 169 elseif x > 169 then r = r - 1 end
if x == 170 then r = r + 170 elseif x > 170 then r = r - 1 end
if x == 171 then r = r + 171 elseif x > 171 then r = r - 1 end
if x == 172 then r = r + 172 elseif x > 172 then r = r - 1 end
if x == 173 then r = r + 173 elseif x > 173 then r = r - 1 end
if x == 174 then r = r + 174 elseif x > 174 then r = r - 1 end
if x == 175 then r = r + 175 elseif x > 175 then r = r - 1 end
if x == 176 then r = r + 176 elseif x > 176 then r = r - 1 end
if x == 177 then r = r + 177 elseif x > 177 then r = r - 1 end
if x == 178 then r = r + 178 elseif x > 178 then r = r - 1 end
if x == 179 then r = r + 179 elseif x > 179 then r = r - 1 end
if x == 180 then r = r + 180 elseif x > 180 then r = r - 1 end
if x == 181 then r = r + 181 elseif x > 181 then r = r - 1 end
if x == 182 then r = r + 182 elseif x > 182 then r = r - 1 end
if x == 183 then r = r + 183 elseif x > 183 then r = r - 1 end
if x == 184 then r = r + 184 elseif x > 184 then r = r - 1 end
if x == 185 then r = r + 185 elseif x > 185 then r = r - 1 end
if x == 186 then r = r + 186 elseif x > 186 then r = r - 1 end
if x == 187 then r = r + 187 elseif x > 187 then r = r - 1 end
if x == 188 then r = r + 188 elseif x > 188 then r = r - 1 end
if x == 189 then r = r + 189 elseif x > 189 then r = r - 1 end
if x == 190 then r = r + 190 elseif x > 190 then r = r - 1 end
if x == 191 then r = r + 191 elseif x > 191 then r = r - 1 end
if x == 192 then r = r + 192 elseif x > 192 then r = r - 1 end
if x == 193 then r = r + 193 elseif x > 193 then r = r - 1 end
if x == 194 then r = r + 194 elseif x > 194 then r = r - 1 end
if x == 195 then r = r + 195 elseif x > 195 then r = r - 1 end
if x == 196 then r = r + 196 elseif x > 196 then r = r - 1 end
if x == 197 then r = r + 197 elseif x > 197 then r = r - 1 end
if x == 198 then r = r + 198 elseif x > 198 then r = r - 1 end
if x == 199 then r = r + 199 elseif x > 199 then r = r - 1 end
if x == 200 then r = r + 200 elseif x > 200 then r = r - 1 end
if x == 201 then r = r + 201 elseif x > 201 then r = r - 1 end
if x == 202 then r = r + 202 elseif x > 202 then r = r - 1 end
if x == 203 then r = r + 203 elseif x > 203 then r = r - 1 end
if x == 204 then r = r + 204 elseif x > 204 then r = r - 1 end
if x == 205 then r = r + 205 elseif x > 205 then r = r - 1 end
if x == 206 then r = r + 206 elseif x > 206 then r = r - 1 end
if x == 207 then r = r + 207 elseif x > 207 then r = r - 1 end
if x == 208 then r = r + 208 elseif x > 208 then r = r - 1 end
if x == 209 then r = r + 209 elseif x > 209 then r = r - 1 end
if x == 210 then r = r + 210 elseif x > 210 then r = r - 1 end
if x == 211 then r = r + 211 elseif x > 211 then r = r - 1 end
if x == 212 then r = r + 212 elseif x > 212 then r = r - 1 end
if x == 213 then r = r + 213 elseif x > 213 then r = r - 1 end
if x == 214 then r = r + 214 elseif x > 214 then r = r - 1 end
if x == 215 then r = r + 215 elseif x > 215 then r = r - 1 end
if x == 216 then r = r + 216 elseif x > 216 then r = r - 1 end
if x == 217 then r = r + 217 elseif x > 217 then r = r - 1 end
if x == 218 then r = r + 218 elseif x > 218 then r = r - 1 end
if x == 219 then r = r + 219 elseif x > 219 then r = r - 1 end
if x == 220 then r = r + 220 elseif x > 220 then r = r - 1 end
if x == 221 then r = r + 221 elseif x > 221 then r = r - 1 end
if x == 222 then r = r + 222 elseif x > 222 then r = r - 1 end
if x == 223 then r = r + 223 elseif x > 223 then r = r - 1 end
if x == 224 then r = r + 224 elseif x > 224 then r = r - 1 end
if x == 225 then r = r + 225 elseif x > 225 then r = r - 1 end
if x == 226 then r = r + 226 elseif x > 226 then r = r - 1 end
if x == 227 then r = r + 227 elseif x > 227 then r = r - 1 end
if x == 228 then r = r + 228 elseif x > 228 then r = r - 1 end
if x == 229 then r = r + 229 elseif x > 229 then r = r - 1 end
if x == 230 then r = r + 230 elseif x > 230 then r = r - 1 end
if x == 231 then r = r + 231 elseif x > 231 then r = r - 1 end
if x == 232 then r = r + 232 elseif x > 232 then r = r - 1 end
if x == 233 then r = r + 233 elseif x > 233 then r = r - 1 end
if x == 234 then r = r + 234 elseif x > 234 then r = r - 1 end
if x == 235 then r = r + 235 elseif x > 235 then r = r - 1 end
if x == 236 then r = r + 236 elseif x > 236 then r = r - 1 end
if x == 237 then r = r + 237 elseif x > 237 then r = r - 1 end
if x == 238 then r = r + 238 elseif x > 238 then r = r - 1 end
if x == 239 then r = r + 239 elseif x > 239 then r = r - 1 end
if x == 240 then r = r + 240 elseif x > 240 then r = r - 1 end
if x == 241 then r = r + 241 elseif x > 241 then r = r - 1 end
if x == 242 then r = r + 242 elseif x > 242 then r = r - 1 end
if x == 243 then r = r + 243 elseif x > 243 then r = r - 1 end
if x == 244 then r = r + 244 elseif x > 244 then r = r - 1 end
if x == 245 then r = r + 245 elseif x > 245 then r = r - 1 end
if x == 246 then r = r + 246 elseif x > 246 then r = r - 1 end
if x == 247 then r = r + 247 elseif x > 247 then r = r - 1 end
if x == 248 then r = r + 248 elseif x > 248 then r = r - 1 end
if x == 249 then r = r + 249 elseif x > 249 then r = r - 1 end
if x == 250 then r = r + 250 elseif x > 250 then r = r - 1 end
if x == 251 then r = r + 251 elseif x > 251 then r = r - 1 end
if x == 252 then r = r + 252 elseif x > 252 then r = r - 1 end
if x == 253 then r = r + 253 elseif x > 253 then r = r - 1 end
if x == 254 then r = r + 254 elseif x > 254 then r = r - 1 end
if x == 255 then r = r + 255 elseif x > 255 then r = r - 1 end
if x == 256 then r = r + 256 elseif x > 256 then r = r - 1 end
if x == 257 then r = r + 257 elseif x > 257 then r = r - 1 end
if x == 258 then r = r + 258 elseif x > 258 then r = r - 1 end
if x == 259 then r = r + 259 elseif x > 259 then r = r - 1 end
if x == 260 then r = r + 260 elseif x > 260 then r = r - 1 end
if x == 261 then r = r + 261 elseif x > 261 then r = r - 1 end
if x == 262 then r = r + 262 elseif x > 262 then r = r - 1 end
if x == 263 then r = r + 263 elseif x > 263 then r = r - 1 end
if x == 264 then r = r + 264 elseif x > 264 then r = r - 1 end
if x == 265 then r = r + 265 elseif x > 265 then r = r - 1 end
if x == 266 then r = r + 266 elseif x > 266 then r = r - 1 end
if x == 267 then r = r + 267 elseif x > 267 then r = r - 1 end
if x == 268 then r = r + 268 elseif x > 268 then r = r - 1 end
if x == 269 then r = r + 269 elseif x > 269 then r = r - 1 end
if x == 270 then r = r + 270 elseif x > 270 then r = r - 1 end
if x == 271 then r = r + 271 elseif x > 271 then r = r - 1 end
if x == 272 then r = r + 272 elseif x > 272 then r = r - 1 end
if x == 273 then r = r + 273 elseif x > 273 then r = r - 1 end
if x == 274 then r = r + 274 elseif x > 274 then r = r - 1 end
if x == 275 then r = r + 275 elseif x > 275 then r = r - 1 end
if x == 276 then r = r + 276 elseif x > 276 then r = r - 1 end
if x == 277 then r = r + 277 elseif x > 277 then r = r - 1 end
if x == 278 then r = r + 278 elseif x > 278 then r = r - 1 end
if x == 279 then r = r + 279 elseif x > 279 then r = r - 1 end
if x == 280 then r = r + 280 elseif x > 280 then r = r - 1 end
if x == 281 then r = r + 281 elseif x > 281 then r = r - 1 end
if x == 282 then r = r + 282 elseif x > 282 then r = r - 1 end
if x == 283 then r = r + 283 elseif x > 283 then r = r - 1 end
if x == 284 then r = r + 284 elseif x > 284 then r = r - 1 end
if x == 285 then r = r + 285 elseif x > 285 then r = r - 1 end
if x == 286 then r = r + 286 elseif x > 286 then r = r - 1 end
if x == 287 then r = r + 287 elseif x > 287 then r = r - 1 end
if x == 288 then r = r + 288 elseif x > 288 then r = r - 1 end
if x == 289 then r = r + 289 elseif x > 289 then r = r - 1 end
if x == 290 then r = r + 290 elseif x > 290 then r = r - 1 end
if x == 291 then r = r + 291 elseif x > 291 then r = r - 1 end
if x == 292 then r = r + 292 elseif x > 292 then r = r - 1 end
if x == 293 then r = r + 293 elseif x > 293 then r = r - 1 end
if x == 294 then r = r + 294 elseif x > 294 then r = r - 1 end
if x == 295 then r = r + 295 elseif x > 295 then r = r - 1 end
if x == 296 then r = r + 296 elseif x > 296 then r = r - 1 end
if x == 297 then r = r + 297 elseif x > 297 then r = r - 1 end
if x == 298 then r = r + 298 elseif x > 298 then r = r - 1 end
if x == 299 then r = r + 299 elseif x > 299 then r = r - 1 end
if x == 300 then r = r + 300 elseif x > 300 then r = r - 1 end
if x == 301 then r = r + 301 elseif x > 301 then r = r - 1 end
if x == 302 then r = r + 302 elseif x > 302 then r = r - 1 end
if x == 303 then r = r + 303 elseif x > 303 then r = r - 1 end
if x == 304 then r = r + 304 elseif x > 304 then r = r - 1 end
if x == 305 then r = r + 305 elseif x > 305 then r = r - 1 end
if x == 306 then r = r + 306 elseif x > 306 then r = r - 1 end
if x == 307 then r = r + 307 elseif x > 307 then r = r - 1 end
if x == 308 then r = r + 308 elseif x > 308 then r = r - 1 end
if x == 309 then r = r + 309 elseif x > 309 then r = r - 1 end
if x == 310 then r = r + 310 elseif x > 310 then r = r - 1 end
if x == 311 then r = r + 311 elseif x > 311 then r = r - 1 end
if x == 312 then r = r + 312 elseif x > 312 then r = r - 1 end
if x == 313 then r = r + 313 elseif x > 313 then r = r - 1 end
if x == 314 then r = r + 314 elseif x > 314 then r = r - 1 end
if x == 315 then r = r + 315 elseif x > 315 then r = r - 1 end
if x == 316 then r = r + 316 elseif x > 316 then r = r - 1 end
if x == 317 then r = r + 317 elseif x > 317 then r = r - 1 end
if x == 318 then r = r + 318 elseif x > 318 then r = r - 1 end
if x == 319 then r = r + 319 elseif x > 319 then r = r - 1 end
if x == 320 then r = r + 320 elseif x > 320 then r = r - 1 end
if x == 321 then r = r + 321 elseif x > 321 then r = r - 1 end
if x == 322 then r = r + 322 elseif x > 322 then r = r - 1 end
if x == 323 then r = r + 323 elseif x > 323 then r = r - 1 end
if x == 324 then r = r + 324 elseif x > 324 then r = r - 1 end
if x == 325 then r = r + 325 elseif x > 325 then r = r - 1 end
if x == 326 then r = r + 326 elseif x > 326 then r = r - 1 end
if x == 327 then r = r + 327 elseif x > 327 then r = r - 1 end
if x == 328 then r = r + 328 elseif x > 328 then r = r - 1 end
if x == 329 then r = r + 329 elseif x > 329 then r = r - 1 end
if x == 330 then r = r + 330 elseif x > 330 then r = r - 1 end
if x == 331 then r = r + 331 elseif x > 331 then r = r - 1 end
if x == 332 then r = r + 332 elseif x > 332 then r = r - 1 end
if x == 333 then r = r + 333 elseif x > 333 then r = r - 1 end
if x == 334 then r = r + 334 elseif x > 334 then r = r - 1 end
if x == 335 then r = r + 335 elseif x > 335 then r = r - 1 end
if x == 336 then r = r + 336 elseif x > 336 then r = r - 1 end
if x == 337 then r = r + 337 elseif x > 337 then r = r - 1 end
if x == 338 then r = r + 338 elseif x > 338 then r = r - 1 end
if x == 339 then r = r + 339 elseif x > 339 then r = r - 1 end
if x == 340 then r = r + 340 elseif x > 340 then r = r - 1 end
if x == 341 then r = r + 341 elseif x > 341 then r = r - 1 end
if x == 342 then r = r + 342 elseif x > 342 then r = r - 1 end
if x == 343 then r = r + 343 elseif x > 343 then r = r - 1 end
if x == 344 then r = r + 344 elseif x > 344 then r = r - 1 end
if x == 345 then r = r + 345 elseif x > 345 then r = r - 1 end
if x == 346 then r = r + 346 elseif x > 346 then r = r - 1 end
if x == 347 then r = r + 347 elseif x > 347 then r = r - 1 end
if x == 348 then r = r + 348 elseif x > 348 then r = r - 1 end
if x == 349 then r = r + 349 elseif x > 349 then r = r - 1 end
if x == 350 then r = r + 350 elseif x > 350 then r = r - 1 end
if x == 351 then r = r + 351 elseif x > 351 then r = r - 1 end
if x == 352 then r = r + 352 elseif x > 352 then r = r - 1 end
if x == 353 then r = r + 353 elseif x > 353 then r = r - 1 end
if x == 354 then r = r + 354 elseif x > 354 then r = r - 1 end
if x == 355 then r = r + 355 elseif x > 355 then r = r - 1 end
if x == 356 then r = r + 356 elseif x > 356 then r = r - 1 end
if x == 357 then r = r + 357 elseif x > 357 then r = r - 1 end
if x == 358 then r = r + 358 elseif x > 358 then r = r - 1 end
if x == 359 then r = r + 359 elseif x > 359 then r = r - 1 end
if x == 360 then r = r + 360 elseif x > 360 then r = r - 1 end
if x == 361 then r = r + 361 elseif x > 361 then r = r - 1 end
if x == 362 then r = r + 362 elseif x > 362 then r = r - 1 end
if x == 363 then r = r + 363 elseif x > 363 then r = r - 1 end
if x == 364 then r = r + 364 elseif x > 364 then r = r - 1 end
if x == 365 then r = r + 365 elseif x > 365 then r = r - 1 end
if x == 366 then r = r + 366 elseif x > 366 then r = r - 1 end
if x == 367 then r = r + 367 elseif x > 367 then r = r - 1 end
if x == 368 then r = r + 368 elseif x > 368 then r = r - 1 end
if x == 369 then r = r + 369 elseif x > 369 then r = r - 1 end
if x == 370 then r = r + 370 elseif x > 370 then r = r - 1 end
if x == 371 then r = r + 371 elseif x > 371 then r = r - 1 end
if x == 372 then r = r + 372 elseif x > 372 then r = r - 1 end
if x == 373 then r = r + 373 elseif x > 373 then r = r - 1 end
if x == 374 then r = r + 374 elseif x > 374 then r = r - 1 end
if x == 375 then r = r + 375 elseif x > 375 then r = r - 1 end
if x == 376 then r = r + 376 elseif x > 376 then r = r - 1 end
if x == 377 then r = r + 377 elseif x > 377 then r = r - 1 end
if x == 378 then r = r + 378 elseif x > 378 then r = r - 1 end
if x == 379 then r = r + 379 elseif x > 379 then r = r - 1 end
if x == 380 then r = r + 380 elseif x > 380 then r = r - 1 end
if x == 381 then r = r + 381 elseif x > 381 then r = r - 1 end
if x == 382 then r = r + 382 elseif x > 382 then r = r - 1 end
if x == 383 then r = r + 383 elseif x > 383 then r = r - 1 end
if x == 384 then r = r + 384 elseif x > 384 then r = r - 1 end
if x == 385 then r = r + 385 elseif x > 385 then r = r - 1 end
if x == 386 then r = r + 386 elseif x > 386 then r = r - 1 end
if x == 387 then r = r + 387 elseif x > 387 then r = r - 1 end
if x == 388 then r = r + 388 elseif x > 388 then r = r - 1 end
if x == 389 then r = r + 389 elseif x > 389 then r = r - 1 end
if x == 390 then r = r + 390 elseif x > 390 then r = r - 1 end
if x == 391 then r = r + 391 elseif x > 391 then r = r - 1 end
if x == 392 then r = r + 392 elseif x > 392 then r = r - 1 end
if x == 393 then r = r + 393 elseif x > 393 then r = r - 1 end
if x == 394 then r = r + 394 elseif x > 394 then r = r - 1 end
if x == 395 then r = r + 395 elseif x > 395 then r = r - 1 end
if x == 396 then r = r + 396 elseif x > 396 then r = r - 1 end
if x == 397 then r = r + 397 elseif x > 397 then r = r - 1 end
if x == 398 then r = r + 398 elseif x > 398 then r = r - 1 end
if x == 399 then r = r + 399 elseif x > 399 then r = r - 1 end
if x == 400 then r = r + 400 elseif x > 400 then r = r - 1 end
if x == 401 then r = r + 401 elseif x > 401 then r = r - 1 end
if x == 402 then r = r + 402 elseif x > 402 then r = r - 1 end
if x == 403 then r = r + 403 elseif x > 403 then r = r - 1 end
if x == 404 then r = r + 404 elseif x > 404 then r = r - 1 end
if x == 405 then r = r + 405 elseif x > 405 then r = r - 1 end
if x == 406 then r = r + 406 elseif x > 406 then r = r - 1 end
if x == 407 then r = r + 407 elseif x > 407 then r = r - 1 end
if x == 408 then r = r + 408 elseif x > 408 then r = r - 1 end
if x == 409 then r = r + 409 elseif x > 409 then r = r - 1 end
if x == 410 then r = r + 410 elseif x > 410 then r = r - 1 end
if x == 411 then r = r + 411 elseif x > 411 then r = r - 1 end
if x == 412 then r = r + 412 elseif x > 412 then r = r - 1 end
if x == 413 then r = r + 413 elseif x > 413 then r = r - 1 end
if x == 414 then r = r + 414 elseif x > 414 then r = r - 1 end
if x == 415 then r = r + 415 elseif x > 415 then r = r - 1 end
if x == 416 then r = r + 416 elseif x > 416 then r = r - 1 end
if x == 417 then r = r + 417 elseif x > 417 then r = r - 1 end
if x == 418 then r = r + 418 elseif x > 418 then r = r - 1 end
if x == 419 then r = r + 419 elseif x > 419 then r = r - 1 end
if x == 420 then r = r + 420 elseif x > 420 then r = r - 1 end
if x == 421 then r = r + 421 elseif x > 421 then r = r - 1 end
if x == 422 then r = r + 422 elseif x > 422 then r = r - 1 end
if x == 423 then r = r + 423 elseif x > 423 then r = r - 1 end
if x == 424 then r = r + 424 elseif x > 424 then r = r - 1 end
if x == 425 then r = r + 425 elseif x > 425 then r = r - 1 end
if x == 426 then r = r + 426 elseif x > 426 then r = r - 1 end
if x == 427 then r = r + 427 elseif x > 427 then r = r - 1 end
if x == 428 then r = r + 428 elseif x > 428 then r = r - 1 end
if x == 429 then r = r + 429 elseif x > 429 then r = r - 1 end
if x == 430 then r = r + 430 elseif x > 430 then r = r - 1 end
if x == 431 then r = r + 431 elseif x > 431 then r = r - 1 end
if x == 432 then r = r + 432 elseif x > 432 then r = r - 1 end
if x == 433 then r = r + 433 elseif x > 433 then r = r - 1 end
if x == 434 then r = r + 434 elseif x > 434 then r = r - 1 end
if x == 435 then r = r + 435 elseif x > 435 then r = r - 1 end
if x == 436 then r = r + 436 elseif x > 436 then r = r - 1 end
if x == 437 then r = r + 437 elseif x > 437 then r = r - 1 end
if x == 438 then r = r + 438 elseif x > 438 then r = r - 1 end
if x == 439 then r = r + 439 elseif x > 439 then r = r - 1 end
if x == 440 then r = r + 440 elseif x > 440 then r = r - 1 end
if x == 441 then r = r + 441 elseif x > 441 then r = r - 1 end
if x == 442 then r = r + 442 elseif x > 442 then r = r - 1 end
if x == 443 then r = r + 443 elseif x > 443 then r = r - 1 end
if x == 444 then r = r + 444 elseif x > 444 then r = r - 1 end
if x == 445 then r = r + 445 elseif x > 445 then r = r - 1 end
if x == 446 then r = r + 446 elseif x > 446 then r = r - 1 end
if x == 447 then r = r + 447 elseif x > 447 then r = r - 1 end
if x == 448 then r = r + 448 elseif x > 448 then r = r - 1 end
if x == 449 then r = r + 449 elseif x > 449 then r = r - 1 end
if x == 450 then r = r + 450 elseif x > 450 then r = r - 1 end
if x == 451 then r = r + 451 elseif x > 451 then r = r - 1 end
if x == 452 then r = r + 452 elseif x > 452 then r = r - 1 end
if x == 453 then r = r + 453 elseif x > 453 then r = r - 1 end
if x == 454 then r = r + 454 elseif x > 454 then r = r - 1 end
if x == 455 then r = r + 455 elseif x > 455 then r = r - 1 end
if x == 456 then r = r + 456 elseif x > 456 then r = r - 1 end
if x == 457 then r = r + 457 elseif x > 457 then r = r - 1 end
if x == 458 then r = r + 458 elseif x > 458 then r = r - 1 end
if x == 459 then r = r + 459 elseif x > 459 then r = r - 1 end
if x == 460 then r = r + 460 elseif x > 460 then r = r - 1 end
if x == 461 then r = r + 461 elseif x > 461 then r = r - 1 end
if x == 462 then r = r + 462 elseif x > 462 then r = r - 1 end
if x == 463 then r = r + 463 elseif x > 463 then r = r - 1 end
if x == 464 then r = r + 464 elseif x > 464 then r = r - 1 end
if x == 465 then r = r + 465 elseif x > 465 then r = r - 1 end
if x == 466 then r = r + 466 elseif x > 466 then r = r - 1 end
if x == 467 then r = r + 467 elseif x > 467 then r = r - 1 end
if x == 468 then r = r + 468 elseif x > 468 then r = r - 1 end
if x == 469 then r = r + 469 elseif x > 469 then r = r - 1 end
if x == 470 then r = r + 470 elseif x > 470 then r = r - 1 end
if x == 471 then r = r + 471 elseif x > 471 then r = r - 1 end
if x == 472 then r = r + 472 elseif x > 472 then r = r - 1 end
if x == 473 then r = r + 473 elseif x > 473 then r = r - 1 end
if x == 474 then r = r + 474 elseif x > 474 then r = r - 1 end
if x == 475 then r = r + 475 elseif x > 475 then r = r - 1 end
if x == 476 then r = r + 476 elseif x > 476 then r = r - 1 end
if x == 477 then r = r + 477 elseif x > 477 then r = r - 1 end
if x == 478 then r = r + 478 elseif x > 478 then r = r - 1 end
if x == 479 then r = r + 479 elseif x > 479 then r = r - 1 end
if x == 480 then r = r + 480 elseif x > 480 then r = r - 1 end
if x == 481 then r = r + 481 elseif x > 481 then r = r - 1 end
if x == 482 then r = r + 482 elseif x > 482 then r = r - 1 end
if x == 483 then r = r + 483 elseif x > 483 then r = r - 1 end
if x == 484 then r = r + 484 elseif x > 484 then r = r - 1 end
if x == 485 then r = r + 485 elseif x > 485 then r = r - 1 end
if x == 486 then r = r + 486 elseif x > 486 then r = r - 1 end
if x == 487 then r = r + 487 elseif x > 487 then r = r - 1 end
if x == 488 then r = r + 488 elseif x > 488 then r = r - 1 end
if x == 489 then r = r + 489 elseif x > 489 then r = r - 1 end
if x == 490 then r = r + 490 elseif x > 490 then r = r - 1 end
if x == 491 then r = r + 491 elseif x > 491 then r = r - 1 end
if x == 492 then r = r + 492 elseif x > 492 then r = r - 1 end
if x == 493 then r = r + 493 elseif x > 493 then r = r - 1 end
if x == 494 then r = r + 494 elseif x > 494 then r = r - 1 end
if x == 495 then r = r + 495 elseif x > 495 then r = r - 1 end
if x == 496 then r = r + 496 elseif x > 496 then r = r - 1 end
if x == 497 then r = r + 497 elseif x > 497 then r = r - 1 end
if x == 498 then r = r + 498 elseif x > 498 then r = r - 1 end
if x == 499 then r = r + 499 elseif x > 499 then r = r - 1 end
if x == 500 then r = r + 500 elseif x > 500 then r = r - 1 end
if x == 501 then r = r + 501 elseif x > 501 then r = r - 1 end
if x == 502 then r = r + 502 elseif x > 502 then r = r - 1 end
if x == 503 then r = r + 503 elseif x > 503 then r = r - 1 end
if x == 504 then r = r + 504 elseif x > 504 then r = r - 1 end
if x == 505 then r = r + 505 elseif x > 505 then r = r - 1 end
if x == 506 then r = r + 506 elseif x > 506 then r = r - 1 end
if x == 507 then r = r + 507 elseif x > 507 then r = r - 1 end
if x == 508 then r = r + 508 elseif x > 508 then r = r - 1 end
if x == 509 then r = r + 509 elseif x > 509 then r = r - 1 end
if x == 510 then r = r + 510 elseif x > 510 then r = r - 1 end
if x == 511 then r = r + 511 elseif x > 511 then r = r - 1 end
if x == 512 then r = r + 512 elseif x > 512 then r = r - 1 end
if x == 513 then r = r + 513 elseif x > 513 then r = r - 1 end
if x == 514 then r = r + 514 elseif x > 514 then r = r - 1 end
if x == 515 then r = r + 515 elseif x > 515 then r = r - 1 end
if x == 516 then r = r + 516 elseif x > 516 then r = r - 1 end
if x == 517 then r = r + 517 elseif x > 517 then r = r - 1 end
if x == 518 then r = r + 518 elseif x > 518 then r = r - 1 end
if x == 519 then r = r + 519 elseif x > 519 then r = r - 1 end
if x == 520 then r = r + 520 elseif x > 520 then r = r - 1 end
if x == 521 then r = r + 521 elseif x > 521 then r = r - 1 end
if x == 522 then r = r + 522 elseif x > 522 then r = r - 1 end
if x == 523 then r = r + 523 elseif x > 523 then r = r - 1 end
if x == 524 then r = r + 524 elseif x > 524 then r = r - 1 end
if x == 525 then r = r + 525 elseif x > 525 then r = r - 1 end
if x == 526 then r = r + 526 elseif x > 526 then r = r - 1 end
if x == 527 then r = r + 527 elseif x > 527 then r = r - 1 end
if x == 528 then r = r + 528 elseif x > 528 then r = r - 1 end
if x == 529 then r = r + 529 elseif x > 529 then r = r - 1 end
if x == 530 then r = r + 530 elseif x > 530 then r = r - 1 end
if x == 531 then r = r + 531 elseif x > 531 then r = r - 1 end
if x == 532 then r = r + 532 elseif x > 532 then r = r - 1 end
if x == 533 then r = r + 533 elseif x > 533 then r = r - 1 end
if x == 534 then r = r + 534 elseif x > 534 then r = r - 1 end
if x == 535 then r = r + 535 elseif x > 535 then r = r - 1 end
if x == 536 then r = r + 536 elseif x > 536 then r = r - 1 end
if x == 537 then r = r + 537 elseif x > 537 then r = r - 1 end
if x == 538 then r = r + 538 elseif x > 538 then r = r - 1 end
if x == 539 then r = r + 539 elseif x > 539 then r = r - 1 end
if x == 540 then r = r + 540 elseif x > 540 then r = r - 1 end
if x == 541 then r = r + 541 elseif x > 541 then r = r - 1 end
if x == 542 then r = r + 542 elseif x > 542 then r = r - 1 end
if x == 543 then r = r + 543 elseif x > 543 then r = r - 1 end
if x == 544 then r = r + 544 elseif x > 544 then r = r - 1 end
if x == 545 then r = r + 545 elseif x > 545 then r = r - 1 end
if x == 546 then r = r + 546 elseif x > 546 then r = r - 1 end
if x == 547 then r = r + 547 elseif x > 547 then r = r - 1 end
if x == 548 then r = r + 548 elseif x > 548 then r = r - 1 end
if x == 549 then r = r + 549 elseif x > 549 then r = r - 1 end
if x == 550 then r = r + 550 elseif x > 550 then r = r - 1 end
if x == 551 then r = r + 551 elseif x > 551 then r = r - 1 end
if x == 552 then r = r + 552 elseif x > 552 then r = r - 1 end
if x == 553 then r = r + 553 elseif x > 553 then r = r - 1 end
if x == 554 then r = r + 554 elseif x > 554 then r = r - 1 end
if x == 555 then r = r + 555 elseif x > 555 then r = r - 1 end
if x == 556 then r = r + 556 elseif x > 556 then r = r - 1 end
if x == 557 then r = r + 557 elseif x > 557 then r = r - 1 end
if x == 558 then r = r + 558 elseif x > 558 then r = r - 1 end
if x == 559 then r = r + 559 elseif x > 559 then r = r - 1 end
if x == 560 then r = r + 560 elseif x > 560 then r = r - 1 end
if x == 561 then r = r + 561 elseif x > 561 then r = r - 1 end
if x == 562 then r = r + 562 elseif x > 562 then r = r - 1 end
if x == 563 then r = r + 563 elseif x > 563 then r = r - 1 end
if x == 564 then r = r + 564 elseif x > 564 then r = r - 1 end
if x == 565 then r = r + 565 elseif x > 565 then r = r - 1 end
if x == 566 then r = r + 566 elseif x > 566 then r = r - 1 end
if x == 567 then r = r + 567 elseif x > 567 then r = r - 1 end
if x == 568 then r = r + 568 elseif x > 568 then r = r - 1 end
if x == 569 then r = r + 569 elseif x > 569 then r = r - 1 end
if x == 570 then r = r + 570 elseif x > 570 then r = r - 1 end
if x == 571 then r = r + 571 elseif x > 571 then r = r - 1 end
if x == 572 then r = r + 572 elseif x > 572 then r = r - 1 end
if x == 573 then r = r + 573 elseif x > 573 then r = r - 1 end
if x == 574 then r = r + 574 elseif x > 574 then r = r - 1 end
if x == 575 then r = r + 575 elseif x > 575 then r = r - 1 end
if x == 576 then r = r + 576 elseif x > 576 then r = r - 1 end
if x == 577 then r = r + 577 elseif x > 577 then r = r - 1 end
if x == 578 then r = r + 578 elseif x > 578 then r = r - 1 end
if x == 579 then r = r + 579 elseif x > 579 then r = r - 1 end
if x == 580 then r = r + 580 elseif x > 580 then r = r - 1 end
if x == 581 then r = r + 581 elseif x > 581 then r = r - 1 end
if x == 582 then r = r + 582 elseif x > 582 then r = r - 1 end
if x == 583 then r = r + 583 elseif x > 583 then r = r - 1 end
if x == 584 then r = r + 584 elseif x > 584 then r = r - 1 end
if x == 585 then r = r + 585 elseif x > 585 then r = r - 1 end
if x == 586 then r = r + 586 elseif x > 586 then r = r - 1 end
if x == 587 then r = r + 587 elseif x > 587 then r = r - 1 end
if x == 588 then r = r + 588 elseif x > 588 then r = r - 1 end
if x == 589 then r = r + 589 elseif x > 589 then r = r - 1 end
if x == 590 then r = r + 590 elseif x > 590 then r = r - 1 end
if x == 591 then r = r + 591 elseif x > 591 then r = r - 1 end
if x == 592 then r = r + 592 elseif x > 592 then r = r - 1 end
if x == 593 then r = r + 593 elseif x > 593 then r = r - 1 end
if x == 594 then r = r + 594 elseif x > 594 then r = r - 1 end
if x == 595 then r = r + 595 elseif x > 595 then r = r - 1 end
if x == 596 then r = r + 596 elseif x > 596 then r = r - 1 end
if x == 597 then r = r + 597 elseif x > 597 then r = r - 1 end
if x == 598 then r = r + 598 elseif x > 598 then r = r - 1 end
if x == 599 then r = r + 599 elseif x > 599 then r = r - 1 end
if x == 600 then r = r + 600 elseif x > 600 then r = r - 1 end
if x == 601 then r = r + 601 elseif x > 601 then r = r - 1 end
if x == 602 then r = r + 602 elseif x > 602 then r = r - 1 end
if x == 603 then r = r + 603 elseif x > 603 then r = r - 1 end
if x == 604 then r = r + 604 elseif x > 604 then r = r - 1 end
if x == 605 then r = r + 605 elseif x > 605 then r = r - 1 end
if x == 606 then r = r + 606 elseif x > 606 then r = r - 1 end
if x == 607 then r = r + 607 elseif x > 607 then r = r - 1 end
if x == 608 then r = r + 608 elseif x > 608 then r = r - 1 end
if x == 609 then r = r + 609 elseif x > 609 then r = r - 1 end
if x == 610 then r = r + 610 elseif x > 610 then r = r - 1 end
if x == 611 then r = r + 611 elseif x > 611 then r = r - 1 end
if x == 612 then r = r + 612 elseif x > 612 then r = r - 1 end
if x == 613 then r = r + 613 elseif x > 613 then r = r - 1 end
if x == 614 then r = r + 614 elseif x > 614 then r = r - 1 end
if x == 615 then r = r + 615 elseif x > 615 then r = r - 1 end
if x == 616 then r = r + 616 elseif x > 616 then r = r - 1 end
if x == 617 then r = r + 617 elseif x > 617 then r = r - 1 end
if x == 618 then r = r + 618 elseif x > 618 then r = r - 1 end
if x == 619 then r = r + 619 elseif x > 619 then r = r - 1 end
if x == 620 then r = r + 620 elseif x > 620 then r = r - 1 end
if x == 621 then r = r + 621 elseif x > 621 then r = r - 1 end
if x == 622 then r = r + 622 elseif x > 622 then r = r - 1 end
if x == 623 then r = r + 623 elseif x > 623 then r = r - 1 end
if x == 624 then r = r + 624 elseif x > 624 then r = r - 1 end
if x == 625 then r = r + 625 elseif x > 625 then r = r - 1 end
if x == 626 then r = r + 626 elseif x > 626 then r = r - 1 end
if x == 627 then r = r + 627 elseif x > 627 then r = r - 1 end
if x == 628 then r = r + 628 elseif x > 628 then r = r - 1 end
if x == 629 then r = r + 629 elseif x > 629 then r = r - 1 end
if x == 630 then r = r + 630 elseif x > 630 then r = r - 1 end
if x == 631 then r = r + 631 elseif x > 631 then r = r - 1 end
if x == 632 then r = r + 632 elseif x > 632 then r = r - 1 end
if x == 633 then r = r + 633 elseif x > 633 then r = r - 1 end
if x == 634 then r = r + 634 elseif x > 634 then r = r - 1 end
if x == 635 then r = r + 635 elseif x > 635 then r = r - 1 end
if x == 636 then r = r + 636 elseif x > 636 then r = r - 1 end
if x == 637 then r = r + 637 elseif x > 637 then r = r - 1 end
if x == 638 then r = r + 638 elseif x > 638 then r = r - 1 end
if x == 639 then r = r + 639 elseif x > 639 then r = r - 1 end
if x == 640 then r = r + 640 elseif x > 640 then r = r - 1 end
if x == 641 then r = r + 641 elseif x > 641 then r = r - 1 end
if x == 642 then r = r + 642 elseif x > 642 then r = r - 1 end
if x == 643 then r = r + 643 elseif x > 643 then r = r - 1 end
if x == 644 then r = r + 644 elseif x > 644 then r = r - 1 end
if x == 645 then r = r + 645 elseif x > 645 then r = r - 1 end
if x == 646 then r = r + 646 elseif x > 646 then r = r - 1 end
if x == 647 then r = r + 647 elseif x > 647 then r = r - 1 end
if x == 648 then r = r + 648 elseif x > 648 then r = r - 1 end
if x == 649 then r = r + 649 elseif x > 649 then r = r - 1 end
if x == 650 then r = r + 650 elseif x > 650 then r = r - 1 end
if x == 651 then r = r + 651 elseif x > 651 then r = r - 1 end
if x == 652 then r = r + 652 elseif x > 652 then r = r - 1 end
if x == 653 then r = r + 653 elseif x > 653 then r = r - 1 end
if x == 654 then r = r + 654 elseif x > 654 then r = r - 1 end
if x == 655 then r = r + 655 elseif x > 655 then r = r - 1 end
if x == 656 then r = r + 656 elseif x > 656 then r = r - 1 end
if x == 657 then r = r + 657 elseif x > 657 then r = r - 1 end
if x == 658 then r = r + 658 elseif x > 658 then r = r - 1 end
if x == 659 then r = r + 659 elseif x > 659 then r = r - 1 end
if x == 660 then r = r + 660 elseif x > 660 then r = r - 1 end
if x == 661 then r = r + 661 elseif x > 661 then r = r - 1 end
if x == 662 then r = r + 662 elseif x > 662 then r = r - 1 end
if x == 663 then r = r + 663 elseif x > 663 then r = r - 1 end
if x == 664 then r = r + 664 elseif x > 664 then r = r - 1 end
if x == 665 then r = r + 665 elseif x > 665 then r = r - 1 end
if x == 666 then r = r + 666 elseif x > 666 then r = r - 1 end
if x == 667 then r = r + 667 elseif x > 667 then r = r - 1 end
if x == 668 then r = r + 668 elseif x > 668 then r = r - 1 end
if x == 669 then r = r + 669 elseif x > 669 then r = r - 1 end
if x == 670 then r = r + 670 elseif x > 670 then r = r - 1 end
if x == 671 then r = r + 671 elseif x > 671 then r = r - 1 end
if x == 672 then r = r + 672 elseif x > 672 then r = r - 1 end
if x == 673 then r = r + 673 elseif x > 673 then r = r - 1 end
if x == 674 then r = r + 674 elseif x > 674 then r = r - 1 end
if x == 675 then r = r + 675 elseif x > 675 then r = r - 1 end
if x == 676 then r = r + 676 elseif x > 676 then r = r - 1 end
if x == 677 then r = r + 677 elseif x > 677 then r = r - 1 end
if x == 678 then r = r + 678 elseif x > 678 then r = r - 1 end
if x == 679 then r = r + 679 elseif x > 679 then r = r - 1 end
if x == 680 then r = r + 680 elseif x > 680 then r = r - 1 end
if x == 681 then r = r + 681 elseif x > 681 then r = r - 1 end
if x == 682 then r = r + 682 elseif x > 682 then r = r - 1 end
if x == 683 then r = r + 683 elseif x > 683 then r = r - 1 end
if x == 684 then r = r + 684 elseif x > 684 then r = r - 1 end
if x == 685 then r = r + 685 elseif x > 685 then r = r - 1 end
if x == 686 then r = r + 686 elseif x > 686 then r = r - 1 end
if x == 687 then r = r + 687 elseif x > 687 then r = r - 1 end
if x == 688 then r = r + 688 elseif x > 688 then r = r - 1 end
if x == 689 then r = r + 689 elseif x > 689 then r = r - 1 end
if x == 690 then r = r + 690 elseif x > 690 then r = r - 1 end
if x == 691 then r = r + 691 elseif x > 691 then r = r - 1 end
if x == 692 then r = r + 692 elseif x > 692 then r = r - 1 end
if x == 693 then r = r + 693 elseif x > 693 then r = r - 1 end
if x == 694 then r = r + 694 elseif x > 694 then r = r - 1 end
if x == 695 then r = r + 695 elseif x > 695 then r = r - 1 end
if x == 696 then r = r + 696 elseif x > 696 then r = r - 1 end
if x == 697 then r = r + 697 elseif x > 697 then r = r - 1 end
if x == 698 then r = r + 698 elseif x > 698 then r = r - 1 end
if x == 699 then r = r + 699 elseif x > 699 then r = r - 1 end
if x == 700 then r = r + 700 elseif x > 700 then r = r - 1 end
if x == 701 then r = r + 701 elseif x > 701 then r = r - 1 end
if x == 702 then r = r + 702 elseif x > 702 then r = r - 1 end
if x == 703 then r = r + 703 elseif x > 703 then r = r - 1 end
if x == 704 then r = r + 704 elseif x > 704 then r = r - 1 end
if x == 705 then r = r + 705 elseif x > 705 then r = r - 1 end
if x == 706 then r = r + 706 elseif x > 706 then r = r - 1 end
if x == 707 then r = r + 707 elseif x > 707 then r = r - 1 end
if x == 708 then r = r + 708 elseif x > 708 then r = r - 1 end
if x == 709 then r = r + 709 elseif x > 709 then r = r - 1 end
if x == 710 then r = r + 710 elseif x > 710 then r = r - 1 end
if x == 711 then r = r + 711 elseif x > 711 then r = r - 1 end
if x == 712 then r = r + 712 elseif x > 712 then r = r - 1 end
if x == 713 then r = r + 713 elseif x > 713 then r = r - 1 end
if x == 714 then r = r + 714 elseif x > 714 then r = r - 1 end
if x == 715 then r = r + 715 elseif x > 715 then r = r - 1 end
if x == 716 then r = r + 716 elseif x > 716 then r = r - 1 end
if x == 717 then r = r + 717 elseif x > 717 then r = r - 1 end
if x == 718 then r = r + 718 elseif x > 718 then r = r - 1 end
if x == 719 then r = r + 719 elseif x > 719 then r = r - 1 end
if x == 720 then r = r + 720 elseif x > 720 then r = r - 1 end
if x == 721 then r = r + 721 elseif x > 721 then r = r - 1 end
if x == 722 then r = r + 722 elseif x > 722 then r = r - 1 end
if x == 723 then r = r + 723 elseif x > 723 then r = r - 1 end
if x == 724 then r = r + 724 elseif x > 724 then r = r - 1 end
if x == 725 then r = r + 725 elseif x > 725 then r = r - 1 end
if x == 726 then r = r + 726 elseif x > 726 then r = r - 1 end
if x == 727 then r = r + 727 elseif x > 727 then r = r - 1 end
if x == 728 then r = r + 728 elseif x > 728 then r = r - 1 end
if x == 729 then r = r + 729 elseif x > 729 then r = r - 1 end
if x == 730 then r = r + 730 elseif x > 730 then r = r - 1 end
if x == 731 then r = r + 731 elseif x > 731 then r = r - 1 end
if x == 732 then r = r + 732 elseif x > 732 then r = r - 1 end
if x == 733 then r = r + 733 elseif x > 733 then r = r - 1 end
if x == 734 then r = r + 734 elseif x > 734 then r = r - 1 end
if x == 735 then r = r + 735 elseif x > 735 then r = r - 1 end
if x == 736 then r = r + 736 elseif x > 736 then r = r - 1 end
if x == 737 then r = r + 737 elseif x > 737 then r = r - 1 end
if x == 738 then r = r + 738 elseif x > 738 then r = r - 1 end
if x == 739 then r = r + 739 elseif x > 739 then r = r - 1 end
if x == 740 then r = r + 740 elseif x > 740 then r = r - 1 end
if x == 741 then r = r + 741 elseif x > 741 then r = r - 1 end
if x == 742 then r = r + 742 elseif x > 742 then r = r - 1 end
if x == 743 then r = r + 743 elseif x > 743 then r = r - 1 end
if x == 744 then r = r + 744 elseif x > 744 then r = r - 1 end
if x == 745 then r = r + 745 elseif x > 745 then r = r - 1 end
if x == 746 then r = r + 746 elseif x > 746 then r = r - 1 end
if x == 747 then r = r + 747 elseif x > 747 then r = r - 1 end
if x == 748 then r = r + 748 elseif x > 748 then r = r - 1 end
if x == 749 then r = r + 749 elseif x > 749 then r = r - 1 end
if x == 750 then r = r + 750 elseif x > 750 then r = r - 1 end
if x == 751 then r = r + 751 elseif x > 751 then r = r - 1 end
if x == 752 then r = r + 752 elseif x > 752 then r = r - 1 end
if x == 753 then r = r + 753 elseif x > 753 then r = r - 1 end
if x == 754 then r = r + 754 elseif x > 754 then r = r - 1 end
if x == 755 then r = r + 755 elseif x > 755 then r = r - 1 end
if x == 756 then r = r + 756 elseif x > 756 then r = r - 1 end
if x == 757 then r = r + 757 elseif x > 757 then r = r - 1 end
if x == 758 then r = r + 758 elseif x > 758 then r = r - 1 end
if x == 759 then r = r + 759 elseif x > 759 then r = r - 1 end
if x == 760 then r = r + 760 elseif x > 760 then r = r - 1 end
if x == 761 then r = r + 761 elseif x > 761 then r = r - 1 end
if x == 762 then r = r + 762 elseif x > 762 then r = r - 1 end
if x == 763 then r = r + 763 elseif x > 763 then r = r - 1 end
if x == 764 then r = r + 764 elseif x > 764 then r = r - 1 end
if x == 765 then r = r + 765 elseif x > 765 then r = r - 1 end
if x == 766 then r = r + 766 elseif x > 766 then r = r - 1 end
if x == 767 then r = r + 767 elseif x > 767 then r = r - 1 end
if x == 768 then r = r + 768 elseif x > 768 then r = r - 1 end
if x == 769 then r = r + 769 elseif x > 769 then r = r - 1 end
if x == 770 then r = r + 770 elseif x > 770 then r = r - 1 end
if x == 771 then r = r + 771 elseif x > 771 then r = r - 1 end
if x == 772 then r = r + 772 elseif x > 772 then r = r - 1 end
if x == 773 then r = r + 773 elseif x > 773 then r = r - 1 end
if x == 774 then r = r + 774 elseif x > 774 then r = r - 1 end
if x == 775 then r = r + 775 elseif x > 775 then r = r - 1 end
if x == 776 then r = r + 776 elseif x > 776 then r = r - 1 end
if x == 777 then r = r + 777 elseif x > 777 then r = r - 1 end
if x == 778 then r = r + 778 elseif x > 778 then r = r - 1 end
if x == 779 then r = r + 779 elseif x > 779 then r = r - 1 end
if x == 780 then r = r + 780 elseif x > 780 then r = r - 1 end
if x == 781 then r = r + 781 elseif x > 781 then r = r - 1 end
if x == 782 then r = r + 782 elseif x > 782 then r = r - 1 end
if x == 783 then r = r + 783 elseif x > 783 then r = r - 1 end
if x == 784 then r = r + 784 elseif x > 784 then r = r - 1 end
if x == 785 then r = r + 785 elseif x > 785 then r = r - 1 end
if x == 786 then r = r + 786 elseif x > 786 then r = r - 1 end
if x == 787 then r = r + 787 elseif x > 787 then r = r - 1 end
if x == 788 then r = r + 788 elseif x > 788 then r = r - 1 end
if x == 789 then r = r + 789 elseif x > 789 then r = r - 1 end
if x == 790 then r = r + 790 elseif x > 790 then r = r - 1 end
if x == 791 then r = r + 791 elseif x > 791 then r = r - 1 end
if x == 792 then r = r + 792 elseif x > 792 then r = r - 1 end
if x == 793 then r = r + 793 elseif x > 793 then r = r - 1 end
if x == 794 then r = r + 794 elseif x > 794 then r = r - 1 end
if x == 795 then r = r + 795 elseif x > 795 then r = r - 1 end
if x == 796 then r = r + 796 elseif x > 796 then r = r - 1 end
if x == 797 then r = r + 797 elseif x > 797 then r = r - 1 end
if x == 798 then r = r + 798 elseif x > 798 then r = r - 1 end
if x == 799 then r = r + 799 elseif x > 799 then r = r - 1 end
if x == 800 then r = r + 800 elseif x > 800 then r = r - 1 end
if x == 801 then r = r + 801 elseif x > 801 then r = r - 1 end
if x == 802 then r = r + 802 elseif x > 802 then r = r - 1 end
if x == 803 then r = r + 803 elseif x > 803 then r = r - 1 end
if x == 804 then r = r + 804 elseif x > 804 then r = r - 1 end
if x == 805 then r = r + 805 elseif x > 805 then r = r - 1 end
if x == 806 then r = r + 806 elseif x > 806 then r = r - 1 end
if x == 807 then r = r + 807 elseif x > 807 then r = r - 1 end
if x == 808 then r = r + 808 elseif x > 808 then r = r - 1 end
if x == 809 then r = r + 809 elseif x > 809 then r = r - 1 end
if x == 810 then r = r + 810 elseif x > 810 then r = r - 1 end
if x == 811 then r = r + 811 elseif x > 811 then r = r - 1 end
if x == 812 then r = r + 812 elseif x > 812 then r = r - 1 end
if x == 813 then r = r + 813 elseif x > 813 then r = r - 1 end
if x == 814 then r = r + 814 elseif x > 814 then r = r - 1 end
if x == 815 then r = r + 815 elseif x > 815 then r = r - 1 end
if x == 816 then r = r + 816 elseif x > 816 then r = r - 1 end
if x == 817 then r = r + 817 elseif x > 817 then r = r - 1 end
if x == 818 then r = r + 818 elseif x > 818 then r = r - 1 end
if x == 819 then r = r + 819 elseif x > 819 then r = r - 1 end
if x == 820 then r = r + 820 elseif x > 820 then r = r - 1 end
if x == 821 then r = r + 821 elseif x > 821 then r = r - 1 end
if x == 822 then r = r + 822 elseif x > 822 then r = r - 1 end
if x == 823 then r = r + 823 elseif x > 823 then r = r - 1 end
if x == 824 then r = r + 824 elseif x > 824 then r = r - 1 end
if x == 825 then r = r + 825 elseif x > 825 then r = r - 1 end
if x == 826 then r = r + 826 elseif x > 826 then r = r - 1 end
if x == 827 then r = r + 827 elseif x > 827 then r = r - 1 end
if x == 828 then r = r + 828 elseif x > 828 then r = r - 1 end
if x == 829 then r = r + 829 elseif x > 829 then r = r - 1 end
if x == 830 then r = r + 830 elseif x > 830 then r = r - 1 end
if x == 831 then r = r + 831 elseif x > 831 then r = r - 1 end
if x == 832 then r = r + 832 elseif x > 832 then r = r - 1 end
if x == 833 then r = r + 833 elseif x > 833 then r = r - 1 end
if x == 834 then r = r + 834 elseif x > 834 then r = r - 1 end
if x == 835 then r = r + 835 elseif x > 835 then r = r - 1 end
if x == 836 then r = r + 836 elseif x > 836 then r = r - 1 end
if x == 837 then r = r + 837 elseif x > 837 then r = r - 1 end
if x == 838 then r = r + 838 elseif x > 838 then r = r - 1 end
if x == 839 then r = r + 839 elseif x > 839 then r = r - 1 end
if x == 840 then r = r + 840 elseif x > 840 then r = r - 1 end
if x == 841 then r = r + 841 elseif x > 841 then r = r - 1 end
if x == 842 then r = r + 842 elseif x > 842 then r = r - 1 end
if x == 843 then r = r + 843 elseif x > 843 then r = r - 1 end
if x == 844 then r = r + 844 elseif x > 844 then r = r - 1 end
if x == 845 then r = r + 845 elseif x > 845 then r = r - 1 end
if x == 846 then r = r + 846 elseif x > 846 then r = r - 1 end
if x == 847 then r = r + 847 elseif x > 847 then r = r - 1 end
if x == 848 then r = r + 848 elseif x > 848 then r = r - 1 end
if x == 849 then r = r + 849 elseif x > 849 then r = r - 1 end
if x == 850 then r = r + 850 elseif x > 850 then r = r - 1 end
if x == 851 then r = r + 851 elseif x > 851 then r = r - 1 end
if x == 852 then r = r + 852 elseif x > 852 then r = r - 1 end
if x == 853 then r = r + 853 elseif x > 853 then r = r - 1 end
if x == 854 then r = r + 854 elseif x > 854 then r = r - 1 end
if x == 855 then r = r + 855 elseif x > 855 then r = r - 1 end
if x == 856 then r = r + 856 elseif x > 856 then r = r - 1 end
if x == 857 then r = r + 857 elseif x > 857 then r = r - 1 end
if x == 858 then r = r + 858 elseif x > 858 then r = r - 1 end
if x == 859 then r = r + 859 elseif x > 859 then r = r - 1 end
if x == 860 then r = r + 860 elseif x > 860 then r = r - 1 end
if x == 861 then r = r + 861 elseif x > 861 then r = r - 1 end
if x == 862 then r = r + 862 elseif x > 862 then r = r - 1 end
if x == 863 then r = r + 863 elseif x > 863 then r = r - 1 end
if x == 864 then r = r + 864 elseif x > 864 then r = r - 1 end
if x == 865 then r = r + 865 elseif x > 865 then r = r - 1 end
if x == 866 then r = r + 866 elseif x > 866 then r = r - 1 end
if x == 867 then r = r + 867 elseif x > 867 then r = r - 1 end
if x == 868 then r = r + 868 elseif x > 868 then r = r - 1 end
if x == 869 then r = r + 869 elseif x > 869 then r = r - 1 end
if x == 870 then r = r + 870 elseif x > 870 then r = r - 1 end
if x == 871 then r = r + 871 elseif x > 871 then r = r - 1 end
if x == 872 then r = r + 872 elseif x > 872 then r = r - 1 end
if x == 873 then r = r + 873 elseif x > 873 then r = r - 1 end
if x == 874 then r = r + 874 elseif x > 874 then r = r - 1 end
if x == 875 then r = r + 875 elseif x > 875 then r = r - 1 end
if x == 876 then r = r + 876 elseif x > 876 then r = r - 1 end
if x == 877 then r = r + 877 elseif x > 877 then r = r - 1 end
if x == 878 then r = r + 878 elseif x > 878 then r = r - 1 end
if x == 879 then r = r + 879 elseif x > 879 then r = r - 1 end
if x == 880 then r = r + 880 elseif x > 880 then r = r - 1 end
if x == 881 then r = r + 881 elseif x > 881 then r = r - 1 end
if x == 882 then r = r + 882 elseif x > 882 then r = r - 1 end
if x == 883 then r = r + 883 elseif x > 883 then r = r - 1 end
if x == 884 then r = r + 884 elseif x > 884 then r = r - 1 end
if x == 885 then r = r + 885 elseif x > 885 then r = r - 1 end
if x == 886 then r = r + 886 elseif x > 886 then r = r - 1 end
if x == 887 then r = r + 887 elseif x > 887 then r = r - 1 end
if x == 888 then r = r + 888 elseif x > 888 then r = r - 1 end
if x == 889 then r = r + 889 elseif x > 889 then r = r - 1 end
if x == 890 then r = r + 890 elseif x > 890 then r = r - 1 end
if x == 891 then r = r + 891 elseif x > 891 then r = r - 1 end
if x == 892 then r = r + 892 elseif x > 892 then r = r - 1 end
if x == 893 then r = r + 893 elseif x > 893 then r = r - 1 end
if x == 894 then r = r + 894 elseif x > 894 then r = r - 1 end
if x == 895 then r = r + 895 elseif x > 895 then r = r - 1 end
if x == 896 then r = r + 896 elseif x > 896 then r = r - 1 end
if x == 897 then r = r + 897 elseif x > 897 then r = r - 1 end
if x == 898 then r = r + 898 elseif x > 898 then r = r - 1 end
if x == 899 then r = r + 899 elseif x > 899 then r = r - 1 end
if x == 900 then r = r + 900 elseif x > 900 then r = r - 1 end
if x == 901 then r = r + 901 elseif x > 901 then r = r - 1 end
if x == 902 then r = r + 902 elseif x > 902 then r = r - 1 end
if x == 903 then r = r + 903 elseif x > 903 then r = r - 1 end
if x == 904 then r = r + 904 elseif x > 904 then r = r - 1 end
if x == 905 then r = r + 905 elseif x > 905 then r = r - 1 end
if x == 906 then r = r + 906 elseif x > 906 then r = r - 1 end
if x == 907 then r = r + 907 elseif x > 907 then r = r - 1 end
if x == 908 then r = r + 908 elseif x > 908 then r = r - 1 end
if x == 909 then r = r + 909 elseif x > 909 then r = r - 1 end
if x == 910 then r = r + 910 elseif x > 910 then r = r - 1 end
if x == 911 then r = r + 911 elseif x > 911 then r = r - 1 end
if x == 912 then r = r + 912 elseif x > 912 then r = r - 1 end
if x == 913 then r = r + 913 elseif x > 913 then r = r - 1 end
if x == 914 then r = r + 914 elseif x > 914 then r = r - 1 end
if x == 915 then r = r + 915 elseif x > 915 then r = r - 1 end
if x == 916 then r = r + 916 elseif x > 916 then r = r - 1 end
if x == 917 then r = r + 917 elseif x > 917 then r = r - 1 end
if x == 918 then r = r + 918 elseif x > 918 then r = r - 1 end
if x == 919 then r = r + 919 elseif x > 919 then r = r - 1 end
if x == 920 then r = r + 920 elseif x > 920 then r = r - 1 end
if x == 921 then r = r + 921 elseif x > 921 then r = r - 1 end
if x == 922 then r = r + 922 elseif x > 922 then r = r - 1 end
if x == 923 then r = r + 923 elseif x > 923 then r = r - 1 end
if x == 924 then r = r + 924 elseif x > 924 then r = r - 1 end
if x == 925 then r = r + 925 elseif x > 925 then r = r - 1 end
if x == 926 then r = r + 926 elseif x > 926 then r = r - 1 end
if x == 927 then r = r + 927 elseif x > 927 then r = r - 1 end
if x == 928 then r = r + 928 elseif x > 928 then r = r - 1 end
if x == 929 then r = r + 929 elseif x > 929 then r = r - 1 end
if x == 930 then r = r + 930 elseif x > 930 then r = r - 1 end
if x == 931 then r = r + 931 elseif x > 931 then r = r - 1 end
if x == 932 then r = r + 932 elseif x > 932 then r = r - 1 end
if x == 933 then r = r + 933 elseif x > 933 then r = r - 1 end
if x == 934 then r = r + 934 elseif x > 934 then r = r - 1 end
if x == 935 then r = r + 935 elseif x > 935 then r = r - 1 end
if x == 936 then r = r + 936 elseif x > 936 then r = r - 1 end
if x == 937 then r = r + 937 elseif x > 937 then r = r - 1 end
if x == 938 then r = r + 938 elseif x > 938 then r = r - 1 end
if x == 939 then r = r + 939 elseif x > 939 then r = r - 1 end
if x == 940 then r = r + 940 elseif x > 940 then r = r - 1 end
if x == 941 then r = r + 941 elseif x > 941 then r = r - 1 end
if x == 942 then r = r + 942 elseif x > 942 then r = r - 1 end
if x == 943 then r = r + 943 elseif x > 943 then r = r - 1 end
if x == 944 then r = r + 944 elseif x > 944 then r = r - 1 end
if x == 945 then r = r + 945 elseif x > 945 then r = r - 1 end
if x == 946 then r = r + 946 elseif x > 946 then r = r - 1 end
if x == 947 then r = r + 947 elseif x > 947 then r = r - 1 end
if x == 948 then r = r + 948 elseif x > 948 then r = r - 1 end
if x == 949 then r = r + 949 elseif x > 949 then r = r - 1 end
if x == 950 then r = r + 950 elseif x > 950 then r = r - 1 end
if x == 951 then r = r + 951 elseif x > 951 then r = r - 1 end
if x == 952 then r = r + 952 elseif x > 952 then r = r - 1 end
if x == 953 then r = r + 953 elseif x > 953 then r = r - 1 end
if x == 954 then r = r + 954 elseif x > 954 then r = r - 1 end
if x == 955 then r = r + 955 elseif x > 955 then r = r - 1 end
if x == 956 then r = r + 956 elseif x > 956 then r = r - 1 end
if x == 957 then r = r + 957 elseif x > 957 then r = r - 1 end
if x == 958 then r = r + 958 elseif x > 958 then r = r - 1 end
if x == 959 then r = r + 959 elseif x > 959 then r = r - 1 end
if x == 960 then r = r + 960 elseif x > 960 then r = r - 1 end
if x == 961 then r = r + 961 elseif x > 961 then r = r - 1 end
if x == 962 then r = r + 962 elseif x > 962 then r = r - 1 end
if x == 963 then r = r + 963 elseif x > 963 then r = r - 1 end
if x == 964 then r = r + 964 elseif x > 964 then r = r - 1 end
if x == 965 then r = r + 965 elseif x > 965 then r = r - 1 end
if x == 966 then r = r + 966 elseif x > 966 then r = r - 1 end
if x == 967 then r = r + 967 elseif x > 967 then r = r - 1 end
if x == 968 then r = r + 968 elseif x > 968 then r = r - 1 end
if x == 969 then r = r + 969 elseif x > 969 then r = r - 1 end
if x == 970 then r = r + 970 elseif x > 970 then r = r - 1 end
if x == 971 then r = r + 971 elseif x > 971 then r = r - 1 end
if x == 972 then r = r + 972 elseif x > 972 then r = r - 1 end
if x == 973 then r = r + 973 elseif x > 973 then r = r - 1 end
if x == 974 then r = r + 974 elseif x > 974 then r = r - 1 end
if x == 975 then r = r + 975 elseif x > 975 then r = r - 1 end
if x == 976 then r = r + 976 elseif x > 976 then r = r - 1 end
if x == 977 then r = r + 977 elseif x > 977 then r = r - 1 end
if x == 978 then r = r + 978 elseif x > 978 then r = r - 1 end
if x == 979 then r = r + 979 elseif x > 979 then r = r - 1 end
if x == 980 then r = r + 980 elseif x > 980 then r = r - 1 end
if x == 981 then r = r + 981 elseif x > 981 then r = r - 1 end
if x == 982 then r = r + 982 elseif x > 982 then r = r - 1 end
if x == 983 then r = r + 983 elseif x > 983 then r = r - 1 end
if x == 984 then r = r + 984 elseif x > 984 then r = r - 1 end
if x == 985 then r = r + 985 elseif x > 985 then r = r - 1 end
if x == 986 then r = r + 986 elseif x > 986 then r = r - 1 end
if x == 987 then r = r + 987 elseif x > 987 then r = r - 1 end
if x == 988 then r = r + 988 elseif x > 988 then r = r - 1 end
if x == 989 then r = r + 989 elseif x > 989 then r = r - 1 end
if x == 990 then r = r + 990 elseif x > 990 then r = r - 1 end
if x == 991 then r = r + 991 elseif x > 991 then r = r - 1 end
if x == 992 then r = r + 992 elseif x > 992 then r = r - 1 end
if x == 993 then r = r + 993 elseif x > 993 then r = r - 1 end
if x == 994 then r = r + 994 elseif x > 994 then r = r - 1 end
if x == 995 then r = r + 995 elseif x > 995 then r = r - 1 end
if x == 996 then r = r + 996 elseif x > 996 then r = r - 1 end
if x == 997 then r = r + 997 elseif x > 997 then r = r - 1 end
if x == 998 then r = r + 998 elseif x > 998 then r = r - 1 end
if x == 999 then r = r + 999 elseif x > 999 then r = r - 1 end
return r
end
print(f(3, true), f(77, false), f(-1, nil))

--== CB_R5C_NEW7_quadratic_lp_repcont_1000
-- NEW7 = CB (see the first entry), second quadratic: N sequential `repeat ... if j == 2 then continue end ... until`
-- loops that update one accumulator. defuse is quadratic as above, and so is `structure`: Structurer:untilStart (k15
-- L7669), okT (L7743) and isExit (L7840, L7850) each iterate ALL p.blocks once per loop (3.2M iterations at N=800, x4.0
-- per doubling; work/prof_count.py), plus Printer flush (L9392) rescanning the output tail (x4.5). k15 O2g0 N=1000
-- total 2.34 s (defuse 1.48, structure 0.68), N=2000 12.26 s (defuse 6.91, structure 4.74). This entry: N=1000.
local s = 0
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 2 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 3 end
do local j = 0 repeat j = j + 1 if j == 2 then continue end s = s - 1 until j >= 1 end
print(s)

--== CC_READ2_BT_OBSERVED_DECL_PASS
local calls = 0
local MT = {__newindex = function(t, k, v)
    calls += 1
    collectgarbage("collect")
    rawset(t, k, v)
end}
local function run(flag, ...)
    local t = setmetatable({}, MT)
    t.h = 1
    t.id = 2
    t.pos = 3
    local rows = {}
    for k, v in pairs(t) do rows[#rows + 1] = k .. "=" .. tostring(v) end
    print(calls, #t, table.concat(rows, ","))
end
run(true, 1, nil, 3)

--== CC_READ2_BT_OBSERVED_DECL_EXTRA
local calls = 0
local MT = {__newindex = function(t, k, v)
    calls += 1
    collectgarbage("collect")
    rawset(t, "e", 99) rawset(t, k, v)
end}
local function run(flag, ...)
    local t = setmetatable({}, MT)
    t.h = 1
    t.id = 2
    t.pos = 3
    local rows = {}
    for k, v in pairs(t) do rows[#rows + 1] = k .. "=" .. tostring(v) end
    print(calls, #t, table.concat(rows, ","))
end
run(true, 1, nil, 3)

--== CC_READ2_BT_OBSERVED_DECL_REDIRECT
local calls = 0
local MT = {__newindex = function(t, k, v)
    calls += 1
    collectgarbage("collect")
    rawset(t, k .. "!", v)
end}
local function run(flag, ...)
    local t = setmetatable({}, MT)
    t.h = 1
    t.id = 2
    t.pos = 3
    local rows = {}
    for k, v in pairs(t) do rows[#rows + 1] = k .. "=" .. tostring(v) end
    print(calls, #t, table.concat(rows, ","))
end
run(true, 1, nil, 3)

--== CC_READ2_BT_OBSERVED_REUSED_PASS
local calls = 0
local MT = {__newindex = function(t, k, v)
    calls += 1
    collectgarbage("collect")
    rawset(t, k, v)
end}
local function run(flag, ...)
    local old = {d = "s", pos = (if flag then select("#", ...) else {x = nil})}
    local t = setmetatable({}, MT)
    t.h = 1
    t.id = 2
    t.pos = 3
    local rows = {}
    for k, v in pairs(t) do rows[#rows + 1] = k .. "=" .. tostring(v) end
    print(calls, #t, table.concat(rows, ","))
end
run(true, 1, nil, 3)

--== CC_READ2_BT_OBSERVED_REUSED_EXTRA
local calls = 0
local MT = {__newindex = function(t, k, v)
    calls += 1
    collectgarbage("collect")
    rawset(t, "e", 99) rawset(t, k, v)
end}
local function run(flag, ...)
    local old = {d = "s", pos = (if flag then select("#", ...) else {x = nil})}
    local t = setmetatable({}, MT)
    t.h = 1
    t.id = 2
    t.pos = 3
    local rows = {}
    for k, v in pairs(t) do rows[#rows + 1] = k .. "=" .. tostring(v) end
    print(calls, #t, table.concat(rows, ","))
end
run(true, 1, nil, 3)

--== CC_READ2_BT_OBSERVED_REUSED_REDIRECT
local calls = 0
local MT = {__newindex = function(t, k, v)
    calls += 1
    collectgarbage("collect")
    rawset(t, k .. "!", v)
end}
local function run(flag, ...)
    local old = {d = "s", pos = (if flag then select("#", ...) else {x = nil})}
    local t = setmetatable({}, MT)
    t.h = 1
    t.id = 2
    t.pos = 3
    local rows = {}
    for k, v in pairs(t) do rows[#rows + 1] = k .. "=" .. tostring(v) end
    print(calls, #t, table.concat(rows, ","))
end
run(true, 1, nil, 3)

--== CC_READ2_BT_OBSERVED_SEP_PASS
local calls = 0
local MT = {__newindex = function(t, k, v)
    calls += 1
    collectgarbage("collect")
    rawset(t, k, v)
end}
local function run(flag, ...)
    local t = {}
    setmetatable(t, MT)
    t.h = 1
    t.id = 2
    t.pos = 3
    local rows = {}
    for k, v in pairs(t) do rows[#rows + 1] = k .. "=" .. tostring(v) end
    print(calls, #t, table.concat(rows, ","))
end
run(true, 1, nil, 3)

--== CC_READ2_BT_OBSERVED_SEP_EXTRA
local calls = 0
local MT = {__newindex = function(t, k, v)
    calls += 1
    collectgarbage("collect")
    rawset(t, "e", 99) rawset(t, k, v)
end}
local function run(flag, ...)
    local t = {}
    setmetatable(t, MT)
    t.h = 1
    t.id = 2
    t.pos = 3
    local rows = {}
    for k, v in pairs(t) do rows[#rows + 1] = k .. "=" .. tostring(v) end
    print(calls, #t, table.concat(rows, ","))
end
run(true, 1, nil, 3)

--== CC_READ2_BT_OBSERVED_SEP_REDIRECT
local calls = 0
local MT = {__newindex = function(t, k, v)
    calls += 1
    collectgarbage("collect")
    rawset(t, k .. "!", v)
end}
local function run(flag, ...)
    local t = {}
    setmetatable(t, MT)
    t.h = 1
    t.id = 2
    t.pos = 3
    local rows = {}
    for k, v in pairs(t) do rows[#rows + 1] = k .. "=" .. tostring(v) end
    print(calls, #t, table.concat(rows, ","))
end
run(true, 1, nil, 3)

--== CF_dupidx_store_unmarked_ctor_dispatch_padding_dead_key
-- Ledger letter CF (lead 22:40; fix_62127, after BU's review). Side finding of fix_62127's BU work, FORCED mode only; pre-existing on every build tested:
-- v16j 9f81ae72, k5 e4a24fcc, WIP k15 8d31dd76, k26 b291e0cf, k26 + linear stack a4681585, AB15L ac221623, BU1 1be0ae80
-- (`python harness_r3.py BUILD FILE normal forced`: normal 9/9, forced 3/9 on each).
-- Fails forced O1g0-g2 and O2g0-g2 (same config); O0 and normal / roblox pass. Expected (O1g0)
-- `1=7,x=false,off=q,z=1,h=false,b=5,f=2,pos=0	1`, got `1=7,off=q,x=false,h=false,z=1,b=5,f=2,pos=0	1`.
-- Root cause: markConstructors marks the 8 items and then `t[1] = 7` (SETTABLEN [1] <= aux 1: inArray, fits); the v16j
-- "uncertain keyed stores" check sees [1] twice (not ordered) and un-marks every keyed store, so the constructor is
-- printed empty + padding. Normal mode prints `local tbl = {}` + stores (Luau's O1+ shape prediction restores B = 4,
-- aux 1). Printer:dispatchBody has registers, no prediction: `r0 = {nil, _ = nil, _ = nil, _ = nil, _ = nil, _ = nil}`
-- (pad 1, hpad 5 of the same key) -- B and aux are right, but the dead `_` node (nil value, key kept) takes a slot, so
-- colliding keys are placed elsewhere (other pairs order). Same mechanism as 62127's split-constructor padding (F1),
-- different trigger (un-marked, not cut). Smaller literals (1, 2 or 4 records + [1]) pass with these names.
local t = {pos = 0, z = 1, f = 2, x = false, b = 5, h = false, [1] = 1, off = "q"}
t[1] = 7
local r = {}
for k, v in pairs(t) do r[#r + 1] = tostring(k) .. "=" .. tostring(v) end
print(table.concat(r, ","), #t)

--== CG_R9G_MIXED_ENDPOINTS_PREEXISTING
-- fix_62127 (relaunch #7): bu_case's literal + overwrite (BU shape) and an O-dependent `setmetatable({}, MTN)` table
-- (original O0 order name,on,c; O1/O2 name,c,on) in one chunk. Forced O0gX -> O1/O2 fails on every build (pre-existing
-- mixed endpoints, see the header); the guard is that no BU candidate adds failures.
local LOG = {}
local function L(s) LOG[#LOG + 1] = s end
local function order(name, t)
	local r = {}
	for k, v in pairs(t) do r[#r + 1] = tostring(k) .. "=" .. (type(v) == "table" and "tbl" or tostring(v)) end
	print(name, #t, table.concat(r, ","))
end
local MTN = {__newindex = function(s, k, v) L("new." .. tostring(k)) rawset(s, k, v) end}
local function f0()
	local t = {pos = {}, z = 1, f = 2, x = false, b = 5, h = false, [1] = 1, off = "q"}
	t.f = 0
	order("t", t)
end
local function f2(flag)
	local m1 = setmetatable({}, MTN)
	m1.c = flag and "w" or "v"
	m1.on = "w"
	m1.name = 27
	order("m1", m1)
end
f0()
f2(true)
f2(false)
print(table.concat(LOG, " "))

--== CG_CGH_READ_BEFORE_STORES_SMT
local LOG = {}
local function L(s) LOG[#LOG + 1] = s end
local MTN = {__newindex = function(s, k, v) L("new." .. tostring(k)) rawset(s, k, v) end, __index = function(s, k) L("idx." .. tostring(k)) return nil end}
local function keys(t) local o = {} for k, v in pairs(t) do o[#o + 1] = tostring(k) .. "=" .. tostring(v) end return table.concat(o, ",") end
local function f(a, b)
	local m = setmetatable({}, MTN)
	L(tostring(m.zz))
	m.off = a
	m.kind = b
	m.d = 87
	m.h = a .. b
	m.z = 1
	return m
end
for _, x in {{"p", "q"}, {"r", "s"}} do
	local m = f(x[1], x[2])
	print(keys(m))
end
print(table.concat(LOG, " "))

--== CH_NEW7_FORCED_CUT_CTOR_INT_KEY_DISABLES_PADDING
-- Generator: work/fuzz_tshape.py family multret (job gen_r5d-tsk13 on WIP k13 c180fff2: ts-multret seed 80, forced,
-- O0g0 -> O0g0; stage-C triage UNKNOWN), reduced with work/reduce2.py --same-config (job gen_r5d-red6 ->
-- work/newctor/red-m80-f-00-00-k13.luau), work/itemred.py and by hand (work/new7/final.luau T1_A). The NEW7 diagnostic
-- explains 24 of the 111 stage-C UNKNOWN tsk13 groups (job gen_r5d-tri12, logs/tsk13-tri12-summary.txt).
-- Oa/ga, Ob/gb: every pair (81/81 per build), forced mode only; normal and roblox pass (the if-expressions print inline).
-- Status mismatch: expected `9 table B table j 1`, observed `6 table B table j 1` (#t).
-- Builds: fails 81/81 forced on WIP k15 8d31dd76, stable v16j 9f81ae72, integ k23 75b3a3d8, fix_62127 AS7 312ccdf7 and
-- AB15L ac221623, read2 f69ec510 (logs/new8/entries-crossopt-<sha8>.txt).
-- Root cause: keyed items whose values are if-expressions with a table branch (`{id = 1}` = DUPTABLE + store, not one
-- expression) and an effect between them (tick(), count) cut the constructor in forced mode, so k15 prints it split:
-- `r1_2 = {"a", "b", "c", [2] = "B", "d"}`, `r1_2[1] = r11`, `table.move({cap1(nil), capbox2.v, nil, nil}, 1, 4, 5, r1_2)`,
-- `r1_2[4] = r11`, `r1_2[9] = "j"` (original NEWTABLE B=3 aux=9). Printer:expr (t == "table", k15 lines 8783-8822) keeps
-- the original sizes of such a split NEWTABLE with trailing nils and `_ = nil` items (v11/v12 padding, regress R010,
-- R013), but its v12 `intKeys` guard (regress R016) disables BOTH paddings when any constant number key is in the
-- printed constructor, although `[2]` (<= np = 4) cannot be overwritten by the padded slots 5..9; the split-off stores
-- then land in a 4-slot array part and #t differs. Causal: k15 + work/p2d_patch.py (DIAGNOSTIC only: padding refused only
-- for an integer key in np+1..ntAux) passes 81/81 (500cf0a9 array padding; c29731e8 = --hash --exact0); regress R016
-- still passes 27/27 on c29731e8.
local count = 0
local function tick(v)
	count += 1
	return v
end
local function row(flag)
	local t = {"a", "b", "c", [2] = "B", "d", [1] = if flag then "A" else {id = 1}, tick(nil), count, nil, nil, [4] = if flag then "D" else {id = 4}, "j"}
	return t
end
local t = row(false)
print(#t, type(t[1]), t[2], type(t[4]), t[9], count)

--== CI_NEW8_FORCED_SPLIT_CTOR_SETLIST_EMULATION_CANNOT_REGROW_ARRAY
-- Generator: work/fuzz_tshape.py families multret / arrkeys / named / reassign (job gen_r5d-tsk13 on k13; 30 groups
-- still UNKNOWN after the NEW7 and NEW8B diagnostics, logs/tsk13-tri14-summary.txt), reduced with work/autored.py (job
-- gen_r5d-auto8, logs/new8/auto8-summary.txt; e.g. ts-multret seed 10 forced O0g0 -> `{nil, nil, if flag then 24 else
-- {x = nil}, {nil, 2}, [6] = nil, if flag then "s" else {x = nil}}`, `#5` -> `#0`) and by hand (work/new8/b2.luau U1).
-- Oa/ga, Ob/gb: every pair (81/81 per build), forced mode only; normal and roblox pass.
-- Status mismatch: expected `6 3 table six`, observed `0 3 table six` (#t).
-- Builds: fails 81/81 forced on k15, v16j, k23, AS7, AB15L, read2 f69ec510 and on every diagnostic (NEW7 P2d/P2d4,
-- NEW8B N8d, AS7 + both).
-- Root cause: k15 prints the cut constructor split: `r1_2 = {nil, nil, nil, nil, nil, _ = nil}` (padded to the original
-- NEWTABLE B=1 aux=5), `table.move({r2, r3, r4, {4}}, 1, 4, 1, r1_2)`, `r1_2[6] = "six"`, `r1_2[5] = r2`
-- (moveDispatchCtors does not take the part after the second cut into the constructor). Lifter:lift1's SETLIST emulation
-- (k15 lines 2727-2800: one value -> `t[i] = v`, constants / registers -> one store each, otherwise table.move) cannot
-- reproduce SETLIST's array growth: Luau inserts key sizearray+1 (`[6]`, in both programs) with a rehash that sizes the
-- array by its non-nil integer keys (here 0); the original's final SETLIST (index 5) grows it again (luaH_resizearray,
-- which also pulls [6] back from the hash: #t = 6), the printed `r1_2[5] = r2` is a plain hash insert (table.move would
-- not grow it either: destination 5 is not contiguous with array size 0). No padding can prevent this.
-- Causal: k15's forced O1g1 output with the same values kept in temporaries and ONE constructor after the last branch
-- prints `6 3 table six` at all 9 configs, the split output `0 3 table six` (work/new8/U1_k15_forced_O1g1_{split,
-- rejoined_by_hand}.luau); work/new8/vm_u1.luau: `{nil, nil, {}, {4}, [6] = "six", {}}` -> 6, padded split + store -> 0.
local function row(flag)
	local t = {nil, nil, if flag then 3 else {id = 3}, {4}, [6] = "six", if flag then 5 else {id = 5}}
	return t
end
local t = row(false)
print(#t, (next(t)), type(t[5]), t[6])

--== CI_NEW8B_NAMED_CLOSURE_SPLITS_CTOR_BEFORE_ITS_SETLIST
-- Variant of NEW8 (same mechanism, normal-mode trigger; the same trigger also produces ledger AU's cases). Generator:
-- work/fuzz_tshape.py families named / reassign / mix (job gen_r5d-tsk13 on k13; the N8d diagnostic fixes 56 of the 87
-- groups still UNKNOWN after NEW7, job gen_r5d-tri13, logs/tsk13-tri13-summary.txt), reduced with work/reduce3.py
-- --also-fail (job gen_r5d-red7: ts-named seed 138 normal O1g1 -> work/new8/red-n138-n-11-11.luau) and by hand
-- (work/new8/b3.luau V1_NAMED).
-- Oa/ga: O1 or O2 with g1 or g2 (the closure has a debug name); Ob/gb: any; normal, forced and roblox: these 36 of 81
-- pairs fail per mode (g0 sources and O0 sources pass).
-- Status mismatch: expected `6 3 table six 1`, observed `0 6 table six 1`.
-- Builds: 36/81 per mode on k15, v16j, k23, AS7, AB15L, read2 f69ec510 and on NEW7's diagnostics.
-- Root cause: markConstructors' v16 rule (k15 lines 981-985: "`function t.name()` ... is a definition, not a constructor
-- field") ends the constructor at `SETTABLEKS t.f = <closure whose debug name is f>` although the constructor's own
-- SETLIST (index 5) follows. k15 normal O1g1 prints `local tbl = {nil, nil, {3}, {4}, nil, _ = nil, _ = nil}`,
-- `function tbl.f()`, `tbl[6] = "six"`, `tbl[5] = {5}`; as in NEW8, `[6]` = sizearray + 1 rehashes (array -> 0) and only
-- the original's SETLIST regrows it. Luau names a constructor field `{f = function() end}` "f" at g1/g2
-- (work/new8/dbg.luau), so keeping the field inline keeps the debug name. Causal: k15 + work/n8d_patch.py (DIAGNOSTIC
-- only: that break disabled) e40b135a passes 243/243; it also passes both AU ledger cases (extra/cases/AU_RK_R3_*:
-- named_closure normal/roblox 5/9 -> 9/9, positional_plus_split forced 5/9 -> 9/9).
local function row()
	local t = {nil, nil, {3}, {4}, f = function() return 1 end, [6] = "six", {5}}
	return t
end
local t = row()
print(#t, (next(t)), type(t[5]), t[6], t.f())

--== CJ_NEW9_REJOINED_KEYONLY_CTOR_GAINS_O1_ARRAY_PREDICTION
-- Generator: work/fuzz_tshape.py family named (job gen_r5d-tsk13 on k13: ts-named seed 231 forced O2g0 -> O2g0, one of the
-- 30 groups left UNKNOWN by tri14), reduced with work/autored.py (job gen_r5d-auto8 -> `{tag = nil, [1] = K(nil), [2] =
-- nil, y = nil, x = nil, [2] = 1}`, `#0` -> `#2`) and by hand (work/new8/n9.luau N9A).
-- Oa/ga: O2 with g0, g1 or g2 (tick() is inlined); Ob/gb: O1 or O2, any g; normal, forced and roblox: these 18 of 81
-- pairs fail per mode (O0 destinations pass: Luau folds constant keys only at O1+).
-- Status mismatch: expected `0 name 1`, observed `2 2 1` (#t and next(t)).
-- Builds: 18/81 per mode on WIP k15 8d31dd76, k16 789eb582, v16j 9f81ae72, k23 75b3a3d8, fix_62127 AS7 312ccdf7 and BU1
-- 1be0ae80 and on k15 + NEW7/NEW8B's diagnostics (43de55c4); read2 f69ec510: forced 18, normal and roblox pass;
-- deinline2 BQ4 dac2108d (no restored call at g0 or in forced mode): forced 18, normal and roblox 6 (O2g0). Pass:
-- deinline2 2ebe83cf and the k26 compositions 3bb82541 / a4681585, whose de-inlined `tick(nil)` keeps the constructor
-- whole (logs/new9/n9a-crossopt-<sha8>.txt).
-- Root cause: the inlined `count += 1` ends the lifted constructor after `name`; rejoinCtors (k15 lines 10179-10313)
-- folds the later stores back while its planned shape matches the original NEWTABLE (B=3 aux=0), counting every non-SETLIST
-- keyed store as a hash entry, and cuts at the first matching prefix: k15 normal O2g0 prints `local tbl = {name = "n",
-- [1] = nil, [2] = nil}` + `tbl[2] = 1`. But for a KEY-ONLY literal whose other keys are exactly the ordered constants
-- [1]..[n], Luau (O1+, compileExprTable's indexSize rule, the R016 case) allocates an n-slot array part: the printed
-- literal compiles to B=1 aux=2, the original (its duplicate [2] breaks the sequence) to B=3 aux=0, so `tbl[2] = 1` lands
-- in an array part the original never had. Causal: the same output with the two keys swapped (`[2] = nil, [1] = nil`:
-- no ordered sequence) prints `0 name 1` at all 9 configs (work/new8/N9A_k15_normal_O2g0_{printed,reordered_by_hand}.luau);
-- k15 + work/n9r_patch.py (DIAGNOSTIC only: refuse such a rejoin when the original aux is 0) 568d7445 passes 243/243 and
-- the regress suite's R0* cases 4,554/4,554 per mode (logs/new9/).
local count = 0
local function tick(v)
	count += 1
	return v
end
local function make()
	local t = {name = "n", [1] = tick(nil), [2] = nil, [2] = 1}
	return t
end
local t = make()
print(#t, (next(t)), count)

--== CN_R4A_NEW19_O2_or_cond_dup_then_for_threaded_exit_edge_unregistered_copied_return_tail_reprinted_on_continue_path
-- hunt_r4a instance #8 (fuzz_r4p --size 0 seed 5063 O2g2 on integ k28, r4w1; isolated with tools/isolate.py, reduced with
-- reduce_r3, then rebuilt by hand with a faithful helper). D is O2-INLINED (a statement-bearing helper: fuel check, a
-- comparison, a log write), so `D(1) or D(2)` has statements between its two tests and conditionalBody duplicates the
-- then-arm (a numeric for) into both condition exits; the arm continues into the RETURN tail block x (`tail; break` at
-- the end of the function) and each copy prints x via exitBlockStmts. AJ's skip rule (Structurer:routedSkip, v4n
-- d4d5ef03 5831-5838) skips x later only if every reachable edge into x was registered by Structurer:copied, but Luau
-- threads the for loop's other exits to x and those edges are never registered: here FORNPREP's zero-trip skip (only
-- the post-loop `JUMP -> x` is registered, by range's JUMP case 6638-6641). So routedSkip(x) is false, range's JUMP case
-- takes the else arm's `continue` (JUMP to the loop's back-edge block = the region end e) as "falls to the end of the
-- region" (6620-6622) and keeps printing x in sequence: the continue path runs the tail and leaves the loop.
-- expected: 1 2 3 1 2 tail     actual: 1 2 3 tail   (normal + roblox O2g0-O2g2; forced passes)
-- VERIFIED (results/hr4a_r4y1/v19_*.txt, all 7 NEW19 entries; logs/new19_verify_extra.txt): normal + roblox O2g0-O2g2
-- mismatch (19d: O2g2 only) = 44/63 on v16j, WIP k16, k23, k28, integ trials k43' f9d2e295 and k43'' f273b9e4, fix_gij
-- v4m d12f9a61 and v4n d4d5ef03, fix_close 92e297e7; forced 63/63 everywhere. Pre-existing; family AJ (owner fix_gij).
-- Rungs (NOT fixes): dbg/triage_v4n_new19.luau c0701ca6 (= v4n + the threaded numeric-for exit edges into x are registered
-- as copied: in Structurer:copied for the post-FORNLOOP jump block, and for the FORNPREP case's jumpTo copy) 57/63 (19e /
-- 19f need every loop kind); dbg/triage_v4n_new19b.luau 15f57214 (= v4n + range's JUMP case: a jump to the region end over
-- live, not-skipped blocks prints `continue` when the region end is the loop's empty back-edge block) 63/63 x3 but prints
-- `do continue end` + a dead copy of the tail. Rung c0701ca6: tests/regress.luau and found.luau fail sets identical to v4n.
local LOG = {}
local T = {0, 0, 0, 0, 1}
local N = 0
local function D(k)
	N += 1
	if N > 20 then error("fuel", 0) end
	local r = T[N] == 1
	LOG[#LOG + 1] = k
	return r
end
local function f(a)
	while true do
		if D(1) or D(2) then
			for i = a, 3 do end
		else
			D(3)
			continue
		end
		LOG[#LOG + 1] = "tail"
		break
	end
end
f(1)
print(table.concat(LOG, " "))

--== CN_R4A_NEW19b_break_only_for_body_jumpTo_copies_return_tail_without_registering
-- hunt_r4a instance #8: NEW19 with a `break`-only for body: the natural exit (after FORNLOOP) is dead, so the FORNPREP
-- case of Structurer:range (v4n 6578-6583, bug I's path) prints the exit through Structurer:jumpTo (6406-6427), which
-- appends the copy of x (exitBlockStmts) WITHOUT any Structurer:copied registration (FORNPREP's skip and the body's
-- `break` both jump to x) -> the same AJ skip miss.
-- expected: 1 2 3 1 2 tail     actual: 1 2 3 tail   (normal + roblox O2g0-O2g2; forced passes)
local LOG = {}
local T = {0, 0, 0, 0, 1}
local N = 0
local function D(k)
	N += 1
	if N > 20 then error("fuel", 0) end
	local r = T[N] == 1
	LOG[#LOG + 1] = k
	return r
end
local function f(a)
	while true do
		if D(1) or D(2) then
			for i = a, 3 do break end
		else
			D(3)
			continue
		end
		LOG[#LOG + 1] = "tail"
		break
	end
end
f(1)
print(table.concat(LOG, " "))

--== CN_R4A_NEW19c_generator_shape_empty_elseif_and_false_before_else_continue
-- hunt_r4a instance #8: NEW19 in the generator's shape: an empty `elseif D(3) and false` arm before `else continue`.
-- expected: 1 2 3 1 2 tail     actual: 1 2 3 tail   (normal + roblox O2g0-O2g2; forced passes)
local LOG = {}
local T = {0, 0, 0, 0, 1}
local N = 0
local function D(k)
	N += 1
	if N > 20 then error("fuel", 0) end
	local r = T[N] == 1
	LOG[#LOG + 1] = k
	return r
end
local function f(a)
	while true do
		if D(1) or D(2) then
			for i = a, 3 do end
		elseif D(3) and false then
		else
			continue
		end
		LOG[#LOG + 1] = "tail"
		break
	end
end
f(1)
print(table.concat(LOG, " "))

--== CN_R4A_NEW19d_fuzz_r4p_5063_origin_reduced_g2_only
-- hunt_r4a instance #8: the ORIGIN (fuzz_r4p --size 0 seed 5063, function f11, reduce_r3 at O2g2 on k28): fails O2g2
-- ONLY -- at g0/g1 the dead `local v19 = 0` is dropped and the tail block x is a bare RETURN (handled as the loop exit);
-- with debug locals x keeps the store and is printed again on the continue path (`... local v1 = not r2; local v19 = 0;
-- return` instead of the loop's next iteration). Same root as R4A_NEW19.
local LOG = {}
local CL = {}
local SCHED, POS, FUEL = "", 0, 0
local ON, OFF = true, false
local LIST = {4, 5, 6}
local function log(...)
	local t = table.pack(...)
	for i = 1, t.n do
		local v = t[i]
		if type(v) == "function" then
			v = "fn"
		elseif type(v) == "table" then
			v = "tbl"
		end
		t[i] = tostring(v)
	end
	LOG[#LOG + 1] = table.concat(t, " ", 1, t.n)
end
local function D(k)
	FUEL -= 1
	if FUEL < 0 then
		error("fuel", 0)
	end
	POS = POS % #SCHED + 1
	local r = string.byte(SCHED, POS) == 49
	log("D", k, r)
	return r
end
local function T(k)
	FUEL -= 1
	if FUEL < 0 then
		error("fuel", 0)
	end
	log("T", k)
	return k
end
local function KT()
	return true
end
local function KF()
	return false
end
local function IT(n)
	local i = 0
	return function()
		i += 1
		FUEL -= 1
		if FUEL < 0 then
			error("fuel", 0)
		end
		log("it", i)
		if i <= n then
			return i
		end
		return nil
	end
end
local function RUN(name, f, a)
	for _, s in {"0", "1", "10", "01", "110", "001", "1101", "0010", "100110", "011001", "1110100", "0001011"} do
		SCHED, POS, FUEL = s, 0, 40
		table.clear(CL)
		log("R", name, a, s, pcall(f, a))
		for i, c in CL do
			log("c", i, pcall(c))
		end
	end
end
local function f11(a)
	while true do
		if (D(32) or D(33)) and true then
			for i12 = a, 3 do
			end
		elseif not D(35) and (-1) > 3 then
		else
			continue
		end
		local v19 = 0
		break
	end
end
RUN("f11", f11, 1)
return #LOG

--== CN_R4A_NEW19e_generic_for_break_arm_threaded_exits_also_unregistered
-- hunt_r4a instance #8: NEW19 with a generic-for then-arm whose body is `break` (Luau threads the loop's exits to the
-- RETURN tail x). NOT fixed by the numeric-for rung dbg/triage_v4n_new19.luau (c0701ca6): a fix must cover every loop
-- kind; fixed by the safety-net rung dbg/triage_v4n_new19b.luau (15f57214).
-- expected: 1 2 3 1 2 tail     actual: 1 2 3 tail   (normal + roblox O2g0-O2g2; forced passes)
local LOG = {}
local T = {0, 0, 0, 0, 1}
local L = {7, 8}
local N = 0
local function D(k)
	N += 1
	if N > 20 then error("fuel", 0) end
	local r = T[N] == 1
	LOG[#LOG + 1] = k
	return r
end
local function f(a)
	while true do
		if D(1) or D(2) then
			for _, v in L do break end
		else
			D(3)
			continue
		end
		LOG[#LOG + 1] = "tail"
		break
	end
end
f(1)
print(table.concat(LOG, " "))

--== CN_R4A_NEW19f_zero_trip_while_arm_threaded_exit_also_unregistered
-- hunt_r4a instance #8: NEW19 with a `while` then-arm that never runs (its exit jump is threaded to x). NOT fixed by
-- c0701ca6; fixed by 15f57214.
-- expected: 1 2 3 1 2 tail     actual: 1 2 3 tail   (normal + roblox O2g0-O2g2; forced passes)
local LOG = {}
local T = {0, 0, 0, 0, 1}
local L = {7, 8}
local N = 0
local function D(k)
	N += 1
	if N > 20 then error("fuel", 0) end
	local r = T[N] == 1
	LOG[#LOG + 1] = k
	return r
end
local function f(a)
	while true do
		if D(1) or D(2) then
			while N < 0 do N += 1 end
		else
			D(3)
			continue
		end
		LOG[#LOG + 1] = "tail"
		break
	end
end
f(1)
print(table.concat(LOG, " "))

--== CN_R4A_NEW19g_numeric_for_with_body_statement
-- hunt_r4a instance #8: NEW19 with an ordinary numeric for (a body statement; FORNPREP's zero-trip skip threaded to x).
-- Fixed by c0701ca6 and 15f57214.
-- expected: 1 2 3 1 2 tail     actual: 1 2 3 tail   (normal + roblox O2g0-O2g2; forced passes)
local LOG = {}
local T = {0, 0, 0, 0, 1}
local L = {7, 8}
local N = 0
local function D(k)
	N += 1
	if N > 20 then error("fuel", 0) end
	local r = T[N] == 1
	LOG[#LOG + 1] = k
	return r
end
local function f(a)
	while true do
		if D(1) or D(2) then
			for i = a, 3 do LOG[#LOG + 1] = i end
		else
			D(3)
			continue
		end
		LOG[#LOG + 1] = "tail"
		break
	end
end
f(1)
print(table.concat(LOG, " "))

--== CO_TSHAPE01_merged_local_reassignment_changes_predicted_array_size
-- rev_deinline2 relaunch #7 (2026-11-04 01:2x UTC): found by my tier 2 on bq41_5 a3400f05 (fuzz1 block 59006, seed 59072,
-- `python fuzz_r1.py BUILD 59072 1 normal` -> 6/9 mismatch), reduced with reduce_r3.py (v16j, O1 g0, normal, 10 header
-- lines kept). PRE-EXISTING: v16j 9f81ae72, k12 4709b18e, k16 789eb582 (WIP), b2e4b910, dac2108d, 52607625, bq41_5 all fail
-- seed 59072 at O1g0-O2g2 (normal and roblox; forced passes). Expected `2 nil 5`, got `3 nil 5`.
-- Root cause: the two source tables t8 / t21 share a register in disjoint scopes; the decompiler prints them as ONE local
-- (`local tbl4 = {}` ... later `tbl4 = {[5] = -1, k3 = h2(v2), v2}`; `tbl4[2] = v2`). Luau's O1+ table-shape prediction for
-- `local tbl4 = {}` then also counts the store after the reassignment, so NEWTABLE gets array size 2 instead of 1 and the
-- border `#tbl4` before `tbl4[#tbl4 + 1] = v1` is 2 instead of 0. Printing the second table as its own local
-- (`local tbl5 = {...}`) restores `2 nil 5` at O1g0 and O2g1 (checked). Family: table capacity follows Luau's shape
-- prediction (ledger BT / CC); here the merge RAISES the capacity and `#` makes it observable.
local Lg = {}
local function log(...)
	local n = select('#', ...)
	local t = {}
	for i = 1, n do t[i] = tostring((select(i, ...))) end
	Lg[#Lg + 1] = table.concat(t, ' ')
end
local F = {}
local O = {v = 0}
function O:add(x) self.v += x return self end
local v4 = #{k1 = 5, nil, k2 = 7, nil, [6] = 0}
local function f5(p6)
	return p6
end
local v7 = f5(3)
if not (0 <= (v7 % 3)) or 1 == 1 then
	local t8 = {}
	t8[2] = 5
	t8[#t8 + 1] = v4
	t8[1] = (v7 * 4)
	log(#t8, t8.k1, t8[2])
end
if v7 <= v4 then
	local t21 = {[5] = -1, k3 = h2(v7), v7}
	t21[2] = v7
end
print(table.concat(Lg, '\n'))

--== CQ_R5C_NEW9_forced_dispatch_register_loses_constant_local_powk_cross_O
-- R5C_NEW9 = ledger letter CQ (owner fix_k; gen_r5c relaunch #7, classification requested by the lead for rev_fix_f's residual "r5c:num seed 75218,
-- forced O0 -> O1/O2"). CROSS-O failure (CONTRACT main clause), NOT a contract-11 quirk: the ORIGINAL prints the same at
-- O0, O1 and O2; the forced decompilation of O0 bytecode recompiled at O1 / O2 matches neither original@O0 nor
-- original@O1/O2. harness_r3 checks only the same config (these cases PASS there); check with
-- `python ../tasks/gen_r5c/work/crosso.py BUILD ../tasks/gen_r5c/out/crosso_powk.luau forced --src 0,0` (and --src 0,2).
-- Observed (logs/powk_crosso.txt; k16 789eb582, v16j 9f81ae72 and trial k40' 7bc8c666 identical): forced, source O0g0
-- and O0g2 -> targets O1 and O2: CROSS. NEW9a prints `nan` instead of `inf`; NEW9b (g2) `-inf` instead of `inf`; NEW9c
-- (g2) / seed 75218 `0.02700000000000001` instead of `0.027000000000000014`. Normal mode: same at O0g0 / O0g1 / O0g2.
-- Mechanism: Luau lowers a run-time `x ^ k` differently per level -- O0: `LOADK k; POW` (VM pow()); O1+: `POWK k`, whose VM
-- fast paths are `^2` -> a*a, `^0.5` -> sqrt(a), `^3` -> a*a*a. The original's operand is a CONSTANT local (`local x =
-- <constant expression>`, never reassigned), which O1/O2 propagate and fold with pow() -- equal to O0's run-time pow(),
-- so the original is O-invariant. The forced (dispatch) printer declares every register up front (`local r0`, ...) and
-- prints the write as an assignment in a state (`r0 = -1 / 0`), so the recompiled text's operand is no longer a
-- compile-time constant and O1/O2 run it through POWK. The printed operations themselves are unchanged (no reordering, no
-- refolding by the decompiler). Root: Printer:dispatchBody's predeclared register locals (forced mode; normal mode only
-- if a function falls back to the state machine -- not observed for O0 sources). Only O0 sources are affected (at O1+
-- the bytecode already holds the folded constant).
local x = -1 / 0
print(x ^ 0.5)

--== CQ_R5C_NEW9b_negzero_sqrt_g2
-- NEW9b: forced O0g2 -> O1 / O2 prints `-inf` (POWK sqrt(-0) = -0) instead of `inf` (pow(-0, 0.5) = +0). (At g0 the
-- forced printer folds the single-use value into the expression, which O1+ folds with pow: same.)
local x = -0
print(1 / (x ^ 0.5))

--== CQ_R5C_NEW9c_cube_g2
-- NEW9c: forced O0g2 -> O1 / O2 prints 0.02700000000000001 (a*a*a) instead of 0.027000000000000014 (pow).
local x = 0.1 + 0.2
print(string.format("%.17g", x ^ 3))

--== CQ_R5C_NEW9d_seed75218_shape
-- NEW9d: the seed-75218 line (r5c num, sha256 1273d1e2): forced O0g0 / O0g2 -> O1 / O2 print `ip {0.02700000000000001a`.
local ix6, is7 = (0.1+0.2), "#ZZ\12"
print("ip", `\{{(if ((#is7) ~= ix6) then (ix6 ^ 3) else (3 // ix6))}a`)

--== CQ_R5C_NEW9_control_runtime_operand_is_quirk
-- Control: with a RUN-TIME operand the original itself differs between O0 and O1/O2 (pow vs POWK), so the cross-O
-- difference is a contract-11 QUIRK (crosso.py: O1=quirk O2=quirk), not this bug. NOTE: this control FAILS same-config
-- at O2 (harness_r3 normal O2g0-g2, forced O2g0-g1): that is R5C_NEW10 = CR (out/found.luau), not R5C_NEW9 = CQ.
local function id(v) return v end
local x = id(0.1 + 0.2)
print(string.format("%.17g", x ^ 3))

--== CR_R5C_NEW10_constant_register_printed_as_literal_power_operand
-- R5C_NEW10 = ledger letter CR (owner fix_k; gen_r5c relaunch #7, 2026-11-04). Found while classifying rev_fix_f's residual "r5c:num seed
-- 75218" for the lead (that one is R5C_NEW9 = CQ, out/crosso_powk.luau): its control case (an O2-inlined call's result as the
-- base of `^ 3`) failed SAME-config at O2. Hand-written cases: work/r7/powk_literal.luau, work/r7/new10_entry.luau.
-- Configs / modes (this program; logs/new10_entry_builds2.txt): normal O1g0, O1g1, O2g0, O2g1, O2g2 mismatch; forced O1g0-O2g1;
-- roblox like normal; O0 passes. Same on k16 789eb582, v16j 9f81ae72, trial k40' 7bc8c666 (v15d also O1g2).
-- Observed (O1g0): expected `a nan` / `z -inf` / `c 0.02700000000000001` / `w nan`, got `a inf` / `z inf` /
-- `c 0.027000000000000014` (and at O2g2 `w inf`).
-- Mechanism (Luau): a run-time `x ^ k` with a constant exponent is POWK at O1/O2, whose VM fast paths are `^0.5` ->
-- sqrt(x), `^2` -> x*x, `^3` -> x*x*x; a constant base is folded at compile time with pow(). They differ for sqrt vs pow
-- at -inf (nan vs inf) and -0 (-0 vs +0) and in the last ulp for ^3. Here every base is a run-time value in the original:
-- a, z, c are reassigned locals (never compile-time constants) and w is an O2-inlined call's result.
-- Root cause: the decompiler changes the base's constness. (a) Without local names (g0 / g1) the Lifter inlines the
-- register's constant load (`LOADK R0 -inf; POWK R2 R0 0.5`) into the operand and Printer:expr's `bin` case (k16 line
-- 8698) prints `(-1/0) ^ 0.5`, a constant expression the recompiler folds with pow(); (b) at O2g2 the inlined call's
-- constant result is printed as a never-reassigned `local w = -1/0`, which O2 propagates and folds the same way.
-- Causality (diagnostic): work/patch_powk_literal.py (print a constant `^` base as `({k})[1]`, which the folder cannot
-- evaluate) -> work/r7/new10_entry.luau (shape a only) 27/27 on k16, v16j and k40' + patch (logs/new10_causality.txt);
-- this program on k16 + patch: only shape (b) normal / roblox O2g2 still fails (logs/new10_entry_builds2.txt).
-- Related: R5C_NEW9 (out/crosso_powk.luau) is the mirror image across O-levels (the forced printer turns a constant local
-- into a predeclared register, so recompiling O0 output at O1/O2 runs POWK where the original folded with pow()).
local a = -1 / 0
print("a", a ^ 0.5)
a = 2
local z = -0
print("z", 1 / (z ^ 0.5))
z = 3
local c = 0.1 + 0.2
print("c", string.format("%.17g", c ^ 3))
c = 4
local function id(v) return v end
local w = id(-1 / 0)
print("w", w ^ 0.5)
print(a, z, c)

--== CS_R5B_NEW6_crossO_folded_upvalue_copy_is_read_late_after_O2_inlines_the_function_into_the_upvalue_owner
-- gen_r5b NEW6 = ledger CS (letter assigned by the lead 2026-11-04 ~01:55 UTC; owner fix_k). CROSS-O ENTRY: harness_r3 (same config) passes by design -- verify with
-- `cd tests && PYTHONPATH=$PWD python ../tasks/gen_r5b/work/xcheck.py BUILD ../tasks/gen_r5b/out/found.luau normal forced
-- --filter R5B_NEW6` (own checker, CONTRACT item 11: a decompilation of Ox bytecode recompiled at Oy must print
-- original@Ox or original@Oy) or gen_r5d's crossopt.py (copy tasks/gen_r5b/work/crossopt_r5d.py, oracle contract11-v1).
-- Found by: hand probes for the new cross-O test dimension of my generator (`fuzz_r5b.py --cross`), tasks/gen_r5b/work/
-- probes_r7/probe13-15.luau (`xcheck.py`), set work/new6_set.luau (6 cases); this entry = 3 of them in do-blocks.
-- Original (O-invariant: prints `3 5 / 6 9 / 2 100` at all nine configs): a function copies an upvalue into a local,
-- then combines the copy with a call that writes the upvalue: `local a = acc  acc = a + h()`, the loop accumulator
-- `local before = total  total = before + step(i)`, and `local a = u  local r = a - h()`; the functions are local
-- functions called with fixed result counts (inlinable at O2).
-- Decompiled from O0/O1 x g0/g1 (k16 O0g0): the copy is folded -- `v1 += fn1()`, `v4 += fn3(i)`, `return v7 - fn5(),
-- v7` -- which is right at O0/O1, but recompiled at O2 Luau inlines fn2 / fn4 / fn6 into the chunk, where v1 / v4 / v7
-- are REGISTERS: a register operand of an arithmetic op is read at the op, i.e. after the inlined fn1 / fn3 / fn5 wrote
-- it -> `12 122 / 12 18 / 99 100`. (Inside the printed function the upvalue is copied by GETUPVAL before the call --
-- early; only the inlining changes it.) The original keeps its explicit copy (`MOVE` before the inlined write) at O2.
-- Observed: xcheck normal O0g0/O0g1/O1g0/O1g1 -> O2: crossO, expected `3 5 / 6 9 / 2 100`, got `12 122 / 12 18 / 99 100`
-- (crossopt: normal and roblox, sources O0/O1 x g0/g1 -> targets O2g0-g2; forced passes; g2 keeps the named local;
-- O2 sources pass: the callee is already inlined there).
-- Root cause: Lifter:lift1 OP.GETUPVAL (k16 2540) keeps the read `{t = "upval"}` pending (summarize: mem only), the call
-- is pending too, and the binary op consumes both through Lifter:get in bytecode order, so stmtOrder / evalOrder /
-- findOrderViolation see read-before-call and accept the fold; the order model treats a printed upvalue read as
-- evaluated at its position, which holds for the function's own GETUPVAL at any O-level but not once the recompiler
-- inlines the printed function into the upvalue's owner (register operand read at the operator, after the call). The
-- source is O-invariant and the printed twin (`acc = acc + h()`) is not, so this is no AMBIG limitation (CONTRACT).
-- Fails identically on every build tested (normal + forced: 4/54 crossO for this entry; logs/new6-builds.txt for the
-- 6-case set: 24 crossO / 324): stable v16j 9f81ae72, k5 e4a24fcc, WIP k16 789eb582, integ k23 75b3a3d8, fix_k a22
-- 09d9d86b, fix_r4a_cdeh 92a904fa, fix_gij v4n d4d5ef03, gij-bb3e-allexp2 d505fb61, fix_close a6 08848f9f.
-- Not AK (same-config RETURN list read of a captured REGISTER; AK's fix a17/a22 is in a22, which fails here too).
-- More positions (tasks/gen_r5b/work/cs_variants.luau, logs/cs-variants-k16.txt; k16 normal 20 crossO / 216): indexed
-- table object `local t = tbl; local v = t[h()]`, store target `t[h()] = 1`, `a < h()` value, `if a == h() then`, loop
-- accumulator with `hits * 2`; pass: concat `p .. h()`, while condition, `a % h()` / `//` / `^` with three copies.
do
	local acc = 1
	local function h()
		acc = acc * 10
		return 2
	end
	local function run()
		local a = acc
		acc = a + h()
		return acc
	end
	local r1 = run()
	local r2 = run()
	print(r1, r2)
end
do
	local total = 0
	local function step(i)
		total = total + i
		return i
	end
	local function sum(n)
		for i = 1, n do
			local before = total
			total = before + step(i)
		end
		return total
	end
	local s1 = sum(3)
	local s2 = sum(2)
	print(s1, s2)
end
do
	local u = 3
	local function h()
		u = 100
		return 1
	end
	local function run()
		local a = u
		local r = a - h()
		return r, u
	end
	local r1, r2 = run()
	print(r1, r2)
end

--== CU_R4A_NEW21_O2_elseStart_dup_path_prints_then_range_past_region_break_of_one_shot_repeat_lost
-- hunt_r4a instance #8 (r4z1: fuzz_r4i --size 0 seed 6264 O2g0-g2 on k43''; isolate.py, reduce3.py (reduce_r3 + drift guard +
-- fixed tail), then by hand). In a one-shot `repeat .. until true` (no loop in the bytecode), an `and not` chain of
-- O2-INLINED statement-bearing helper calls guards `do break end` (a forward JUMP to the function's CLOSEUPVALS + RETURN;
-- the dead `x = x + 1` after it makes the later closure capture x by reference), followed by an `elseif` arm. The chain's
-- fall-through exit is resolved through that jump-only block to ft = the exit block, PAST the region end e, and
-- Structurer:conditionalBody's elseStart duplication path (v4n d4d5ef03 ~7058-7072: `other == ctx.elseStart and other >= e
-- and ctx.elseFor == e`) prints thenB = range(ft, e) = range(exit, e) = NOTHING -> the break path falls to the merge and
-- registers the closure it should skip.
-- expected (V2 driver): 0 true 1 82 / 10 true 0 82 83 / 11 true 1 82 83 / 1 true 0 82 83     actual: the "10" / "1"
-- schedules register the closure (#CL 1)
-- VERIFIED (results/hr4a_r4ac1/v21_*.txt, all 3 NEW21 entries): normal + roblox O2g0-O2g2 mismatch (18/27) on v16j, k5,
-- WIP k16, integ k23 / k28 / trials k38'' cbe90ad7 / k43'' f273b9e4, fix_gij v4n d4d5ef03, fix_close k26+a7 57e349e6;
-- forced 27/27. Pre-existing. Rung dbg/triage_v4n_new21.luau 0c850ec7 (= v4n + in that path, when ft > e, the jump is
-- emitted with Structurer:jumpTo -- here the exit block's `return`): 27/27 x3; tests/regress.luau (normal + forced) and
-- found.luau fail sets identical to v4n; fuzz_r4i --size 0 6000-6299 2700/2700 (v4n: only 6264 fails).
local LOG = {}
local CL = {}
local ON = true
local S, P = "", 0
local function D(k)
	P += 1
	if P > 50 then error("fuel", 0) end
	local r = string.byte(S, P) == 49
	LOG[#LOG + 1] = k
	return r
end
local function f(a)
	local x = a
	repeat
		if D(82) and not D(83) then
			do break end
			x = x + 1
		elseif x >= 1 then
		end
		CL[#CL + 1] = function() return x end
	until true
end
for _, s in {"0", "10", "11", "1"} do
	S, P = s .. "000000", 0
	table.clear(CL)
	print(s, pcall(f, 3), #CL, table.concat(LOG, " "))
	table.clear(LOG)
end

--== CU_R4A_NEW21b_generator_shape_constant_conditions_until_ON
-- hunt_r4a instance #8: NEW21 in the generator's shape (constant-false first arm, `until ON` with a constant local).
local LOG = {}
local CL = {}
local ON = true
local S, P = "", 0
local function D(k)
	P += 1
	if P > 50 then error("fuel", 0) end
	local r = string.byte(S, P) == 49
	LOG[#LOG + 1] = k
	return r
end
local function f(a)
	local x = a
	repeat
		if (-1) < 2 and (-1) > 3 then
		elseif D(82) and not D(83) then
			do break end
			x = x + 1
		elseif x >= 1 or ON then
		end
		CL[#CL + 1] = function() return x end
	until ON
end
for _, s in {"0", "10", "11", "1"} do
	S, P = s .. "000000", 0
	table.clear(CL)
	print(s, pcall(f, 3), #CL, table.concat(LOG, " "))
	table.clear(LOG)
end

--== CU_R4A_NEW21c_fuzz_r4i_6264_origin_reduced
-- hunt_r4a instance #8: the origin (fuzz_r4i --size 0 seed 6264, f17), reduced with tools/reduce3.py at O2g0 on v4n.
local LOG = {}
local CL = {}
local SCHED, POS, FUEL = "", 0, 0
local ON, OFF = true, false
local LIST = {4, 5, 6}
local function log(...)
	local t = table.pack(...)
	for i = 1, t.n do
		local v = t[i]
		if type(v) == "function" then
			v = "fn"
		elseif type(v) == "table" then
			v = "tbl"
		end
		t[i] = tostring(v)
	end
	LOG[#LOG + 1] = table.concat(t, " ", 1, t.n)
end
local function D(k)
	FUEL -= 1
	if FUEL < 0 then
		error("fuel", 0)
	end
	POS = POS % #SCHED + 1
	local r = string.byte(SCHED, POS) == 49
	log("D", k, r)
	return r
end
local function T(k)
	FUEL -= 1
	if FUEL < 0 then
		error("fuel", 0)
	end
	log("T", k)
	return k
end
local function KT()
	return true
end
local function KF()
	return false
end
local function IT(n)
	local i = 0
	return function()
		i += 1
		FUEL -= 1
		if FUEL < 0 then
			error("fuel", 0)
		end
		log("it", i)
		if i <= n then
			return i
		end
		return nil
	end
end
local function RUN(name, f, a)
	for _, s in {"0", "1", "10", "01", "110", "001", "1101", "0010", "100110", "011001", "1110100", "0001011"} do
		SCHED, POS, FUEL = s, 0, 40
		table.clear(CL)
		log("R", name, a, s, pcall(f, a))
		for i, c in CL do
			log("c", i, pcall(c))
		end
	end
end
local function f17(a)
	local x = a
	local j18 = 1
	repeat
		if (-1) < 2 and (-1) > 3 then
		elseif D(82) and not D(83) then
			do break end
			x = T(114) + x
		elseif (x >= 1 and j18 >= 1 or false) or ON then
		end
		CL[#CL + 1] = function() return x end
	until ON
end
RUN("f17", f17, 3)
print(table.concat(LOG, "\n"))
return #LOG

--== CV_GUARD_LATCH_01_else_continue_before_merge_return
local LOG = {}
local function D(k, v)
	LOG[#LOG + 1] = k
	return v
end
local function f(a)
	local x = a
	local n = 0
	while true do
		n += 1
		if D(1, n > 5) then
			break
		elseif D(2, n == 2) then
			LOG[#LOG + 1] = "two"
		else
			x += 1
			do continue end
		end
		return x, n
	end
	return -x, n
end
print(f(1))
print(table.concat(LOG, " "))

--== CV_FGIJ_LATCH_02_else_continue_dead_tail_before_merge_return
local LOG = {}
local function D(k, v)
	LOG[#LOG + 1] = k
	return v
end
local function f(a)
	local x = a
	local n = 0
	while true do
		n += 1
		if D(1, n > 5) then
			break
		elseif D(2, n == 3) then
			for k = 1, 2 do
				LOG[#LOG + 1] = k
			end
		else
			x += n
			do continue end
			LOG[#LOG + 1] = "dead"
		end
		if not (2 == 3 and D(9, true)) then
			return x, n
		end
	end
	return -x, n
end
print(f(1))
print(table.concat(LOG, " "))

--== CV_GUARD_LATCH_03_while_cond_else_continue_merge_code
local LOG = {}
local function D(k, v)
	LOG[#LOG + 1] = k
	return v
end
local function f(a)
	local x, n = a, 0
	while n < 6 do
		n += 1
		if D(1, n == 5) then
			break
		elseif D(2, n % 2 == 0) then
			LOG[#LOG + 1] = "even"
		else
			x += n
			do continue end
			LOG[#LOG + 1] = "dead"
		end
		x *= 2
		LOG[#LOG + 1] = x
	end
	return x, n
end
print(f(1))
print(table.concat(LOG, " "))

--== CV_GUARD_LATCH_04_nested_if_continue_before_merge
local LOG = {}
local function D(k, v)
	LOG[#LOG + 1] = k
	return v
end
local function f(a)
	local x, n = a, 0
	while true do
		n += 1
		if D(1, n > 4) then
			return x, n
		end
		if D(2, n ~= 2) then
			if D(3, n == 3) then
				x += 10
				do continue end
				LOG[#LOG + 1] = "dead"
			else
				x += 1
			end
		end
		if not (1 == 2 and D(9, true)) then
			LOG[#LOG + 1] = "merge" .. x
		end
	end
end
print(f(0))
print(table.concat(LOG, " "))

--== CV_GUARD_LATCH_05_else_continue_merge_return_twice
local LOG = {}
local function D(k, v)
	LOG[#LOG + 1] = k
	return v
end
local function f(a)
	local x, n = a, 0
	while true do
		n += 1
		if D(1, n == 2) then
			LOG[#LOG + 1] = "two"
		else
			x += n
			if D(2, n < 4) then
				do continue end
			end
			LOG[#LOG + 1] = "late"
		end
		return x, n
	end
end
print(f(5))
print(table.concat(LOG, " "))

--== CX_SELECT_TRAILING_NILS
local LOG = {}
local cnt = 0
local function L(s) LOG[#LOG + 1] = s end
local function K(x) cnt += 1 L("K" .. tostring(x)) return x end
local function f(flag, ...)
	local t = {d = "s", b = (if flag then 2 else select("#", ...)), [K(3)] = (if flag then select("#", ...) else 0), tag = 2.5}
	return t[3], t.d, t.tag
end
print(f(true, 1, nil, nil))
print(f(true))
print(f(false, nil))
print(cnt, table.concat(LOG, " "))

--== CX_SEED42_SHAPE_SELECT_BEFORE_KEY
local LOG = {}
local cnt = 0
local function L(s) LOG[#LOG + 1] = s end
local function K(x) cnt += 1 L("K" .. tostring(x)) return x end
local function show(v) return type(v) == "function" and "function" or tostring(v) end
local function f2(flag, ...)
	local l2_0 = 5
	local out = {}
	for k, v in pairs({d = "s", b = (if flag then 2 else select('#', ...)), [K(3)] = (if flag then select('#', ...) else #{l2_0}), tag = 2.5}) do
		out[#out + 1] = show(k) .. "=" .. show(v)
	end
	table.sort(out)
	return table.concat(out, ",")
end
print(f2(true, 1, nil, nil))
print(f2(false))
print(cnt, table.concat(LOG, " "))

--== CX_INNER_CTOR_IN_BRANCH
-- fix_62127 CX: the IIFE sits in an inner constructor built inside an if-statement branch of a vararg function
local LOG = {}
local cnt = 0
local function L(s) LOG[#LOG + 1] = s end
local function K(x) cnt += 1 L("K" .. tostring(x)) return x end
local function f(flag, ...)
	local t = {d = "s", b = (if flag then 2 else select("#", ...)), [K(3)] = (if flag then {e = "i", c = (if flag then 7 else select("#", ...)), [K(4)] = select("#", ...), z = 1} else 0), tag = 2.5}
	return type(t[3]) == "table" and t[3][4] or t[3], t.d
end
print(f(true, 1, nil, nil))
print(f(true))
print(f(false, 5))
print(cnt, table.concat(LOG, " "))

--== CX_MERGED_NESTED_CTORS
-- fix_62127 CX: one IIFE carries the inlined statements of three nested keys and returns nested constructors that use `...`
local LOG = {}
local cnt = 0
local function L(s) LOG[#LOG + 1] = s end
local function K(x) cnt += 1 L("K" .. tostring(x)) return x end
local function N(x) L("N" .. tostring(x)) return x end
local function f(flag, ...)
	local t = {a = N(flag), [K(3)] = {c = N(1), [K(4)] = {d = N(2), [K(5)] = select("#", ...)}, z = select(2, ...)}, tag = 2.5}
	return t[3][4][5], t[3].z, t.a, t.tag
end
print(f(true, 1, nil, nil))
print(f(false))
print(f(true, "x", "y"))
print(cnt, table.concat(LOG, " "))

--== CX_IIFE_VALUE_FIRST_VARARG
-- fix_62127 CX: the IIFE's value is `(...)` (first vararg, truncated) and `select(2, ...)`
local LOG = {}
local cnt = 0
local function L(s) LOG[#LOG + 1] = s end
local function K(x) cnt += 1 L("K" .. tostring(x)) return x end
local function N(x) L("N" .. tostring(x)) return x end
local function f(flag, ...)
	local t = {a = N(flag), [K("v")] = (...), w = 1, [K("s")] = select(2, ...)}
	return t.v, t.s, t.a
end
print(f(true, "p", "q"))
print(f(false))
print(f(nil, nil, false))
print(cnt, table.concat(LOG, " "))

--== CY_COB01_byref_capture_in_branch_outlives_it_first_web_folded
-- fix_scopes 2026-11-04 03:22 UTC (found while validating the CO change; NEW, pre-existing, WRONG VALUE).
-- Normal/roblox O1g0 O1g1 O2g0 O2g1 (O0 and g2 pass): expected `q` / `3`, printed program gives `q` / `1`.
-- Fails on stable v16j 9f81ae72, WIP k16 789eb582, D2'' v2 8405aa13, integ k43' f9d2e295 and the CO builds; passes
-- with CO-b (work/co/fix_cob prototype). Printed (O1g0): `fn1(fn2({q = tbl4.f(0), _ = nil}))` (acc's first table
-- folded into the call: no printed variable for the register), then `if ... then local tbl5 = {tbl4.f(1)} ...
-- function v1() return #tbl5 end end` and `local tbl5 = {1, 2, 3}` after the if: the closure captured the
-- branch-local, the write after the branch (the capture is still open: acc is declared outside the if, no
-- CLOSEUPVALS at the branch end) declares another local.
-- Root cause: Printer:assign declares a fresh local at the first write of a register that has no active variable,
-- in the current (nested) block; Structurer:hoistInfo hoists a branch's register only when the branch's VALUE is
-- read after it, not when a by-reference capture made in the branch outlives it (the closure reads it through the
-- upvalue, and the later write is another web). Fix CO-b: Printer:hoist also declares, before the statement, a
-- by-reference-captured register the statement writes, that has no active variable, when a capture of it can be
-- open on an edge leaving the statement (FuncCtx:captureLeaves).
local Lg = {}
local function log(...)
	local n = select('#', ...)
	local t = {}
	for i = 1, n do t[i] = tostring((select(i, ...))) end
	Lg[#Lg + 1] = table.concat(t, ' ')
end
local function keys(t)
	local ks = {}
	for k in pairs(t) do ks[#ks + 1] = tostring(k) end
	return table.concat(ks, ',')
end
local D = {3, 1, 4, 1, 5, 9, 2, 6, 5, 3, 5, 8}
local CAP = {}
local G = {n = 0}
function G.f(x)
	G.n += 1
	return x
end
local acc = {}
acc.q = G.f(0)
log(keys(acc))
local get
if D[2] < D[3] then
	acc = {G.f(1)}
	get = function() return #acc end
end
acc = {1, 2, 3}
log(get and get())
for _, f in CAP do log(f()) end
print(table.concat(Lg, '\n'))

--== CY_N1_nil_local_first_write_in_branch
local Lg = {}
local function log(...)
	local n = select('#', ...)
	local t = {}
	for i = 1, n do t[i] = tostring((select(i, ...))) end
	Lg[#Lg + 1] = table.concat(t, ' ')
end
local function keys(t)
	local ks = {}
	for k in pairs(t) do ks[#ks + 1] = tostring(k) end
	return table.concat(ks, ',')
end
local D = {3, 1, 4, 1, 5, 9, 2, 6, 5, 3, 5, 8}
local CAP = {}
local G = {n = 0}
function G.f(x)
	G.n += 1
	return x
end
local get
local acc
if D[2] < D[3] then
	acc = {G.f(1)}
	get = function() return #acc end
end
acc = {1, 2, 3}
log(get and get())
for _, f in CAP do log(f()) end
print(table.concat(Lg, '\n'))

--== CY_N2_folded_first_web
local Lg = {}
local function log(...)
	local n = select('#', ...)
	local t = {}
	for i = 1, n do t[i] = tostring((select(i, ...))) end
	Lg[#Lg + 1] = table.concat(t, ' ')
end
local function keys(t)
	local ks = {}
	for k in pairs(t) do ks[#ks + 1] = tostring(k) end
	return table.concat(ks, ',')
end
local D = {3, 1, 4, 1, 5, 9, 2, 6, 5, 3, 5, 8}
local CAP = {}
local G = {n = 0}
function G.f(x)
	G.n += 1
	return x
end
local acc = {}
acc.q = G.f(0)
log(keys(acc))
local get
if D[2] < D[3] then
	acc = {G.f(1)}
	get = function() return #acc end
end
acc = {1, 2, 3}
log(get and get())
for _, f in CAP do log(f()) end
print(table.concat(Lg, '\n'))

--== CY_N3_read_first_web_after
local Lg = {}
local function log(...)
	local n = select('#', ...)
	local t = {}
	for i = 1, n do t[i] = tostring((select(i, ...))) end
	Lg[#Lg + 1] = table.concat(t, ' ')
end
local function keys(t)
	local ks = {}
	for k in pairs(t) do ks[#ks + 1] = tostring(k) end
	return table.concat(ks, ',')
end
local D = {3, 1, 4, 1, 5, 9, 2, 6, 5, 3, 5, 8}
local CAP = {}
local G = {n = 0}
function G.f(x)
	G.n += 1
	return x
end
local acc = {}
acc.q = G.f(0)
local get
if D[2] < D[3] then
	acc = {G.f(1)}
	get = function() return #acc end
end
log(keys(acc))
acc = {1, 2, 3}
log(get and get())
for _, f in CAP do log(f()) end
print(table.concat(Lg, '\n'))

--== CY_N4_number_no_table
local Lg = {}
local function log(...)
	local n = select('#', ...)
	local t = {}
	for i = 1, n do t[i] = tostring((select(i, ...))) end
	Lg[#Lg + 1] = table.concat(t, ' ')
end
local function keys(t)
	local ks = {}
	for k in pairs(t) do ks[#ks + 1] = tostring(k) end
	return table.concat(ks, ',')
end
local D = {3, 1, 4, 1, 5, 9, 2, 6, 5, 3, 5, 8}
local CAP = {}
local G = {n = 0}
function G.f(x)
	G.n += 1
	return x
end
local x = 0
local get
if D[2] < D[3] then
	x = G.f(1)
	get = function() return x end
end
x = 7
log(get and get())
for _, f in CAP do log(f()) end
print(table.concat(Lg, '\n'))

--== CY_N5_closure_writes_then_outer_reads
local Lg = {}
local function log(...)
	local n = select('#', ...)
	local t = {}
	for i = 1, n do t[i] = tostring((select(i, ...))) end
	Lg[#Lg + 1] = table.concat(t, ' ')
end
local function keys(t)
	local ks = {}
	for k in pairs(t) do ks[#ks + 1] = tostring(k) end
	return table.concat(ks, ',')
end
local D = {3, 1, 4, 1, 5, 9, 2, 6, 5, 3, 5, 8}
local CAP = {}
local G = {n = 0}
function G.f(x)
	G.n += 1
	return x
end
local x = 0
local set
if D[2] < D[3] then
	x = G.f(1)
	set = function(v) x = v end
end
if set then set(9) end
log(x)
for _, f in CAP do log(f()) end
print(table.concat(Lg, '\n'))

--== CY_N6_in_function_param
local Lg = {}
local function log(...)
	local n = select('#', ...)
	local t = {}
	for i = 1, n do t[i] = tostring((select(i, ...))) end
	Lg[#Lg + 1] = table.concat(t, ' ')
end
local function keys(t)
	local ks = {}
	for k in pairs(t) do ks[#ks + 1] = tostring(k) end
	return table.concat(ks, ',')
end
local D = {3, 1, 4, 1, 5, 9, 2, 6, 5, 3, 5, 8}
local CAP = {}
local G = {n = 0}
function G.f(x)
	G.n += 1
	return x
end
local function run(x)
	local get
	if D[2] < D[3] then
		x = G.f(1)
		get = function() return x end
	end
	x = 7
	return get and get()
end
log(run(0))
for _, f in CAP do log(f()) end
print(table.concat(Lg, '\n'))

--== CZ_R5C_NEW11_generic_for_long_body_jumpx_trampoline
-- R5C_NEW11 = ledger letter CZ (fix owner: gen_r5c itself, out/cz/; reviewer rev_find_a) (gen_r5c relaunch #8, 2026-11-04):
-- a generic `for` whose body needs a JUMPX (body > 32767 bytecode words).
-- Found by the long-jump probe generator work/r8/mkfar.py (control structures with bodies over 32767 words; JUMPX had never
-- been executed by any generator program or suite case: logs/coverage_k11.txt has JUMPX's disassembly / jumpTarget /
-- successor lines as "never"): its case FAR_FORG failed normal + forced O1g1, O2g0, O0g2 on k16; the other 8 shapes passed.
-- Reduced with work/r8/mkforg.py N (the body holds N calls `X()`, 3 words each): N = 10923 is the smallest failing body
-- (1 + 3 * 10923 = 32770 words); N = 10922 passes. ipairs / pairs / a function iterator fail alike (FORGPREP_INEXT /
-- FORGPREP_NEXT / FORGPREP); N = 100 passes 81/81.
-- Configs / modes: normal, forced and roblox fail at all 9 configs (O0-O2 x g0-g2) on WIP k16 789eb582, stable v16j
-- 9f81ae72, integ k28 3f0e8871 and trial k40' 7bc8c666 (logs/new11_builds.txt).
-- Observed (every config): expected `0  5  3  32769`, got `ERROR: function could not be decompiled`: f is printed as
-- `-- decompilation failed: dec:7224: invalid argument #1 to 'band' (number expected, got nil)` + `error("function could
-- not be decompiled")`.
-- Mechanism (Luau BytecodeBuilder::expandJumps): when a jump offset does not fit in 16 bits, every jump with an offset
-- >= 10922 becomes `JUMP +1; JUMPX target; OP -2` (a trampoline in front of the jump). Here (f, O1g1): `5 JUMP -> 7;
-- 6 JUMPX -> 32780 (the FORGLOOP); 7 FORGPREP_INEXT -> 6` and `32778 JUMP -> 32780; 32779 JUMPX -> 8 (body start);
-- 32780 FORGLOOP -> 32779`.
-- Root cause: Structurer:range's FORGPREP / FORGPREP_INEXT / FORGPREP_NEXT case (k16 lines 7212-7228) takes FORGPREP's
-- jump target as the loop's FORGLOOP (`loopPc = jumpTarget(term); li = p.code[loopPc]`) and reads `li.aux` (line 7224);
-- with a trampoline the target is the JUMPX in front of the FORGPREP, `li.aux` is nil and bit32.band raises. analyzeProto
-- (lines 10906-10907; the structurer runs for every function in every mode, forced included) fails, so the printer emits
-- the error stub (lines 9184-9190). Numeric for / while / repeat / if / elseif / break / continue / return shapes with
-- trampolines are not misread silently: structuring fails softly and normal mode prints them as a state machine (correct,
-- unreadable; REPORT "R5C_NEW11" readability note). No decompiler build threads jumps through JUMPX trampolines.
local n = 0
function X() n += 1 end
local function f(t)
	local acc = 0
	for _, v in ipairs(t) do
		acc += v
		X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()
	end
	return acc
end
print(f({}), f({5}), f({1, 2}), n)

--== CZ_CZ01_forg_ipairs_long_body
-- generic for (ipairs, FORGPREP_INEXT) whose body needs a JUMPX: N = 10923 calls (N = 10922 = guard G01 passes)
local n = 0
function X() n += 1 end
local function f(t)
	local acc = 0
	for _, v in ipairs(t) do
		acc += v
		X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()
	end
	return acc
end
print(f({}), f({5}), f({1, 2}), n)

--== CZ_CZ02_forg_pairs_long_body
-- generic for (pairs, FORGPREP_NEXT) with a JUMPX-sized body
local n = 0
function X() n += 1 end
local function f(t)
	local acc = 0
	for k, v in pairs(t) do
		acc += k * v
		X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()
	end
	return acc
end
print(f({}), f({5}), f({1, 2}), n)

--== CZ_CZ03_forg_function_iterator_long_body
-- generic for over function iterators (FORGPREP) with JUMPX-sized bodies; g breaks out of a coroutine iterator
local n = 0
function X() n += 1 end
local function range(m)
	local i = 0
	return function()
		i += 1
		if i <= m then return i, i * i end
		return nil
	end
end
local function f(m)
	local acc = 0
	for i, sq in range(m) do
		acc += i + sq
		X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()
	end
	return acc
end
local co = coroutine.wrap(function() coroutine.yield(1, 10) coroutine.yield(2, 20) end)
local function g()
	local s = 0
	for a, b in co do
		s += a * b
		if a == 2 then break end
		X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()
	end
	return s
end
print(f(0), f(1), f(3), g(), n)

--== CZ_CZ04_forg_break_continue_closures
-- generic for with continue / break before the long body and closures capturing the loop variables and a
-- per-iteration local written after the body (CLOSEUPVALS at the loop end)
local n = 0
function X() n += 1 end
local function f(t)
	local fs, acc = {}, 0
	for i, v in ipairs(t) do
		local w = v * 10
		fs[#fs + 1] = function() return i, v, w end
		if v == 2 then continue end
		if v > 3 then break end
		acc += v
		X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()
		w += 1
	end
	local s = {}
	for _, g in ipairs(fs) do
		local a, b, c = g()
		s[#s + 1] = a .. ":" .. b .. ":" .. c
	end
	return acc, table.concat(s, " ")
end
print(f({1, 2, 3, 4, 5}))
print(n)

--== CZ_CZ05_forg_inside_huge_if
-- a long generic for inside an `if`: the loop's trampolines are threaded, the if's stays (state machine)
local n = 0
function X() n += 1 end
local function f(c, t)
	local acc = 0
	if c then
		for _, v in ipairs(t) do
			acc += v
			X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()
		end
	end
	return acc
end
print(f(true, {4, 5}), f(false, {4}), n)

--== CZ_CZ06_forg_inside_while
-- nested long loops: a while loop around a generic for (pairs)
local n = 0
function X() n += 1 end
local function f(m, t)
	local acc, i = 0, 0
	while i < m do
		i += 1
		for k, v in pairs(t) do
			acc += i * k * v
			X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()
		end
	end
	return acc, i
end
print(f(0, {1}), f(2, {3, 4}), n)

--== CZ_CZ07_names_g1g2
-- debug.info names / arity of trampolined functions (names come from the debug info at g1 / g2). The local
-- function's own name is probed only in probes_nr.luau (normal / roblox): forced mode prints a local function
-- as a register (`r2`) at g1 / g2 on every build, with or without trampolines (pre-existing, not CZ)
local n = 0
function X() n += 1 end
local O = {}
function O:meth(t)
	local acc = 0
	for _, v in ipairs(t) do
		acc += v
		X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()
	end
	return acc, debug.info(1, "n")
end
local function named(m)
	local i = 0
	while i < m do
		i += 1
		X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()X()
	end
	return i
end
print(O:meth({2, 3}))
print(named(1))
print(debug.info(named, "a"), debug.info(O.meth, "n"), debug.info(O.meth, "a"), n)

--== DA_RD11_CF1_and_or_condition_with_else_then_any_loop_whole_function_state_machine
-- fix_close close hunt (2026-11-04), readability, NOT close family (no capture in it): found by gen/mut_close.py seed 89
-- (base FC_AX06 + the mutant's dump loop), reduced by line delta-debugging. An if/else whose condition is
-- `(A and B) or C` with CALL operands, followed by ANY loop (for-in, numeric for, while; anywhere after it), turns the
-- WHOLE function into a normal-mode state machine at O0 and O1 (g0-g2); O2 is structured. Correct output (behaviour
-- passes), unreadable. Every build: v16j 9f81ae72, k16 789eb582, k28+sl3+a7 6fba9dc5, k43'' f273b9e4. Not triggered by
-- `A or C`, `A and B`, local-variable operands, no else arm, or no loop after it. Structurer messages (diagnostic copy
-- logging Structurer:unstructured) at O0g0: `conditional jump to 25 at pc 17` (the `and` arm's true edge into the
-- then-block), `conditional jump to 27 at pc 23`, `unexpected jump to pc 28 at pc 26` (the then-arm's jump to the merge,
-- which is the loop's setup). ROOT CAUSE (instrumented copy, Structurer:chain / conditionalBody logging): the middle
-- operand `N(2) >= N(9)` compiles to `JUMPIFLE R(N(9)), R(N(2))` with N(2) evaluated first; the decompiler prints it in
-- bytecode operand order `fn1(9) <= v3` and so must hoist `local v3 = fn1(2)` to keep the evaluation order. That
-- statement makes the block fail Structurer:isCondOnly (`#b.stmts == 0`), so Structurer:chain stops at the first test
-- (exits 11,19 instead of one 3-test chain with exits 25,27); the split chain is only structured by staging a `cond`
-- flag AND duplicating the merge tail (without the loop the output is `cond = ...; if cond then if 6 == fn1(1) then
-- v1 = 5 print(v1) return end else v1 = 5 print(v1) return end v1 = 10 print(v1)`), and a tail holding a loop is not
-- duplicable -> state machine. Variants: the same condition written in bytecode order `(N(10) < N(3)) and (N(9) <=
-- N(2))` or with only the FIRST operand swapped is structured at all levels; `A or (B > C)` / `A and (B > C)` too.
-- Suggested fix direction (not implemented): print a comparison whose right operand was evaluated first as the swapped
-- comparison (`N(2) >= N(9)`; Luau compiles `x >= y` to `LE y, x` with x evaluated first: same bytecode, no hoist).
-- Ledger: an RD11 trigger (normal-mode state-machine fallbacks; fix_gij) or a lifter readability row -- lead decides.
--@ absent: state machine
local function N(i) return i end
local a
if ((N(3) > N(10)) and (N(2) >= N(9))) or (6 == N(1)) then
	a = 5
else
	a = 10
end
for _, f in ipairs({}) do print("x", f()) end
print(a)

--== DC_FRI01_factory_closure_arity
-- PRE-EXISTING (CA class, owner fix_p): at O2 Luau inlines factory(); the returned closure is created in main and called through
-- the local f (a REAL call: f's initializer is a call, so Luau cannot inline it). Every build prints `local function fn1(arg1)`
-- + `fn1(...)`, which Luau inlines when the text is recompiled at O2: debug.info(1, "a") then reports main's arity.
-- Expected (original O2): `nested 1 false`; decompiled + recompiled O2: `nested 0 true` (same-config O2g0-g2, normal + roblox).
local function factory(x) return function(y)
    local n, v = debug.info(1, "a")
    print("nested", n, v)
    return x + y
end end
local f = factory(tonumber("3"))
print(f(tonumber("4")))

--== DC_FRI02_factory_closure_depth
-- PRE-EXISTING (CA class): FRI01 observed through the stack depth instead of the arity (one frame fewer after re-inlining)
local function depth(...)
	local d = 0
	while debug.info(d + 1, "f") do
		d += 1
	end
	return d
end
local function factory(x)
	return function(y)
		print("depth", depth())
		return x * y
	end
end
local f = factory(tonumber("3"))
print(f(tonumber("4")))

--== DD_R13U_ENV_N199
-- BV3.3 (fix_r4a_cdeh) gen_r13u.py env: a closure with 199 live locals around math.abs(upvalue), its
-- prototype created at two inlined sites.
local base = _G[string.reverse("vnefteg")](1)
_G[string.reverse("vneftes")](1, setmetatable({math = setmetatable({abs = function(v) return "abs?" .. tostring(v) end}, {__index = base.math})}, {__index = base}))
local function choose(value, ...)
	return value + select("#", ...)
end
local function make(x)
	return function()
		local item001 = choose(1)
		local item002 = choose(2)
		local item003 = choose(3)
		local item004 = choose(4)
		local item005 = choose(5)
		local item006 = choose(6)
		local item007 = choose(7)
		local item008 = choose(8)
		local item009 = choose(9)
		local item010 = choose(10)
		local item011 = choose(11)
		local item012 = choose(12)
		local item013 = choose(13)
		local item014 = choose(14)
		local item015 = choose(15)
		local item016 = choose(16)
		local item017 = choose(17)
		local item018 = choose(18)
		local item019 = choose(19)
		local item020 = choose(20)
		local item021 = choose(21)
		local item022 = choose(22)
		local item023 = choose(23)
		local item024 = choose(24)
		local item025 = choose(25)
		local item026 = choose(26)
		local item027 = choose(27)
		local item028 = choose(28)
		local item029 = choose(29)
		local item030 = choose(30)
		local item031 = choose(31)
		local item032 = choose(32)
		local item033 = choose(33)
		local item034 = choose(34)
		local item035 = choose(35)
		local item036 = choose(36)
		local item037 = choose(37)
		local item038 = choose(38)
		local item039 = choose(39)
		local item040 = choose(40)
		local item041 = choose(41)
		local item042 = choose(42)
		local item043 = choose(43)
		local item044 = choose(44)
		local item045 = choose(45)
		local item046 = choose(46)
		local item047 = choose(47)
		local item048 = choose(48)
		local item049 = choose(49)
		local item050 = choose(50)
		local item051 = choose(51)
		local item052 = choose(52)
		local item053 = choose(53)
		local item054 = choose(54)
		local item055 = choose(55)
		local item056 = choose(56)
		local item057 = choose(57)
		local item058 = choose(58)
		local item059 = choose(59)
		local item060 = choose(60)
		local item061 = choose(61)
		local item062 = choose(62)
		local item063 = choose(63)
		local item064 = choose(64)
		local item065 = choose(65)
		local item066 = choose(66)
		local item067 = choose(67)
		local item068 = choose(68)
		local item069 = choose(69)
		local item070 = choose(70)
		local item071 = choose(71)
		local item072 = choose(72)
		local item073 = choose(73)
		local item074 = choose(74)
		local item075 = choose(75)
		local item076 = choose(76)
		local item077 = choose(77)
		local item078 = choose(78)
		local item079 = choose(79)
		local item080 = choose(80)
		local item081 = choose(81)
		local item082 = choose(82)
		local item083 = choose(83)
		local item084 = choose(84)
		local item085 = choose(85)
		local item086 = choose(86)
		local item087 = choose(87)
		local item088 = choose(88)
		local item089 = choose(89)
		local item090 = choose(90)
		local item091 = choose(91)
		local item092 = choose(92)
		local item093 = choose(93)
		local item094 = choose(94)
		local item095 = choose(95)
		local item096 = choose(96)
		local item097 = choose(97)
		local item098 = choose(98)
		local item099 = choose(99)
		local item100 = choose(100)
		local item101 = choose(101)
		local item102 = choose(102)
		local item103 = choose(103)
		local item104 = choose(104)
		local item105 = choose(105)
		local item106 = choose(106)
		local item107 = choose(107)
		local item108 = choose(108)
		local item109 = choose(109)
		local item110 = choose(110)
		local item111 = choose(111)
		local item112 = choose(112)
		local item113 = choose(113)
		local item114 = choose(114)
		local item115 = choose(115)
		local item116 = choose(116)
		local item117 = choose(117)
		local item118 = choose(118)
		local item119 = choose(119)
		local item120 = choose(120)
		local item121 = choose(121)
		local item122 = choose(122)
		local item123 = choose(123)
		local item124 = choose(124)
		local item125 = choose(125)
		local item126 = choose(126)
		local item127 = choose(127)
		local item128 = choose(128)
		local item129 = choose(129)
		local item130 = choose(130)
		local item131 = choose(131)
		local item132 = choose(132)
		local item133 = choose(133)
		local item134 = choose(134)
		local item135 = choose(135)
		local item136 = choose(136)
		local item137 = choose(137)
		local item138 = choose(138)
		local item139 = choose(139)
		local item140 = choose(140)
		local item141 = choose(141)
		local item142 = choose(142)
		local item143 = choose(143)
		local item144 = choose(144)
		local item145 = choose(145)
		local item146 = choose(146)
		local item147 = choose(147)
		local item148 = choose(148)
		local item149 = choose(149)
		local item150 = choose(150)
		local item151 = choose(151)
		local item152 = choose(152)
		local item153 = choose(153)
		local item154 = choose(154)
		local item155 = choose(155)
		local item156 = choose(156)
		local item157 = choose(157)
		local item158 = choose(158)
		local item159 = choose(159)
		local item160 = choose(160)
		local item161 = choose(161)
		local item162 = choose(162)
		local item163 = choose(163)
		local item164 = choose(164)
		local item165 = choose(165)
		local item166 = choose(166)
		local item167 = choose(167)
		local item168 = choose(168)
		local item169 = choose(169)
		local item170 = choose(170)
		local item171 = choose(171)
		local item172 = choose(172)
		local item173 = choose(173)
		local item174 = choose(174)
		local item175 = choose(175)
		local item176 = choose(176)
		local item177 = choose(177)
		local item178 = choose(178)
		local item179 = choose(179)
		local item180 = choose(180)
		local item181 = choose(181)
		local item182 = choose(182)
		local item183 = choose(183)
		local item184 = choose(184)
		local item185 = choose(185)
		local item186 = choose(186)
		local item187 = choose(187)
		local item188 = choose(188)
		local item189 = choose(189)
		local item190 = choose(190)
		local item191 = choose(191)
		local item192 = choose(192)
		local item193 = choose(193)
		local item194 = choose(194)
		local item195 = choose(195)
		local item196 = choose(196)
		local item197 = choose(197)
		local item198 = choose(198)
		local item199 = choose(199)
		print(math.abs(x))
		print(item001, item002, item003, item004, item005, item006, item007, item008)
		print(item009, item010, item011, item012, item013, item014, item015, item016)
		print(item017, item018, item019, item020, item021, item022, item023, item024)
		print(item025, item026, item027, item028, item029, item030, item031, item032)
		print(item033, item034, item035, item036, item037, item038, item039, item040)
		print(item041, item042, item043, item044, item045, item046, item047, item048)
		print(item049, item050, item051, item052, item053, item054, item055, item056)
		print(item057, item058, item059, item060, item061, item062, item063, item064)
		print(item065, item066, item067, item068, item069, item070, item071, item072)
		print(item073, item074, item075, item076, item077, item078, item079, item080)
		print(item081, item082, item083, item084, item085, item086, item087, item088)
		print(item089, item090, item091, item092, item093, item094, item095, item096)
		print(item097, item098, item099, item100, item101, item102, item103, item104)
		print(item105, item106, item107, item108, item109, item110, item111, item112)
		print(item113, item114, item115, item116, item117, item118, item119, item120)
		print(item121, item122, item123, item124, item125, item126, item127, item128)
		print(item129, item130, item131, item132, item133, item134, item135, item136)
		print(item137, item138, item139, item140, item141, item142, item143, item144)
		print(item145, item146, item147, item148, item149, item150, item151, item152)
		print(item153, item154, item155, item156, item157, item158, item159, item160)
		print(item161, item162, item163, item164, item165, item166, item167, item168)
		print(item169, item170, item171, item172, item173, item174, item175, item176)
		print(item177, item178, item179, item180, item181, item182, item183, item184)
		print(item185, item186, item187, item188, item189, item190, item191, item192)
		print(item193, item194, item195, item196, item197, item198, item199)
	end
end
local f1 = make(-3)
local f2 = make(-4)
f1()
f2()

--== DD_R13U_ENV_N200
-- BV3.3 (fix_r4a_cdeh) gen_r13u.py env: a closure with 200 live locals around math.abs(upvalue), its
-- prototype created at two inlined sites.
local base = _G[string.reverse("vnefteg")](1)
_G[string.reverse("vneftes")](1, setmetatable({math = setmetatable({abs = function(v) return "abs?" .. tostring(v) end}, {__index = base.math})}, {__index = base}))
local function choose(value, ...)
	return value + select("#", ...)
end
local function make(x)
	return function()
		local item001 = choose(1)
		local item002 = choose(2)
		local item003 = choose(3)
		local item004 = choose(4)
		local item005 = choose(5)
		local item006 = choose(6)
		local item007 = choose(7)
		local item008 = choose(8)
		local item009 = choose(9)
		local item010 = choose(10)
		local item011 = choose(11)
		local item012 = choose(12)
		local item013 = choose(13)
		local item014 = choose(14)
		local item015 = choose(15)
		local item016 = choose(16)
		local item017 = choose(17)
		local item018 = choose(18)
		local item019 = choose(19)
		local item020 = choose(20)
		local item021 = choose(21)
		local item022 = choose(22)
		local item023 = choose(23)
		local item024 = choose(24)
		local item025 = choose(25)
		local item026 = choose(26)
		local item027 = choose(27)
		local item028 = choose(28)
		local item029 = choose(29)
		local item030 = choose(30)
		local item031 = choose(31)
		local item032 = choose(32)
		local item033 = choose(33)
		local item034 = choose(34)
		local item035 = choose(35)
		local item036 = choose(36)
		local item037 = choose(37)
		local item038 = choose(38)
		local item039 = choose(39)
		local item040 = choose(40)
		local item041 = choose(41)
		local item042 = choose(42)
		local item043 = choose(43)
		local item044 = choose(44)
		local item045 = choose(45)
		local item046 = choose(46)
		local item047 = choose(47)
		local item048 = choose(48)
		local item049 = choose(49)
		local item050 = choose(50)
		local item051 = choose(51)
		local item052 = choose(52)
		local item053 = choose(53)
		local item054 = choose(54)
		local item055 = choose(55)
		local item056 = choose(56)
		local item057 = choose(57)
		local item058 = choose(58)
		local item059 = choose(59)
		local item060 = choose(60)
		local item061 = choose(61)
		local item062 = choose(62)
		local item063 = choose(63)
		local item064 = choose(64)
		local item065 = choose(65)
		local item066 = choose(66)
		local item067 = choose(67)
		local item068 = choose(68)
		local item069 = choose(69)
		local item070 = choose(70)
		local item071 = choose(71)
		local item072 = choose(72)
		local item073 = choose(73)
		local item074 = choose(74)
		local item075 = choose(75)
		local item076 = choose(76)
		local item077 = choose(77)
		local item078 = choose(78)
		local item079 = choose(79)
		local item080 = choose(80)
		local item081 = choose(81)
		local item082 = choose(82)
		local item083 = choose(83)
		local item084 = choose(84)
		local item085 = choose(85)
		local item086 = choose(86)
		local item087 = choose(87)
		local item088 = choose(88)
		local item089 = choose(89)
		local item090 = choose(90)
		local item091 = choose(91)
		local item092 = choose(92)
		local item093 = choose(93)
		local item094 = choose(94)
		local item095 = choose(95)
		local item096 = choose(96)
		local item097 = choose(97)
		local item098 = choose(98)
		local item099 = choose(99)
		local item100 = choose(100)
		local item101 = choose(101)
		local item102 = choose(102)
		local item103 = choose(103)
		local item104 = choose(104)
		local item105 = choose(105)
		local item106 = choose(106)
		local item107 = choose(107)
		local item108 = choose(108)
		local item109 = choose(109)
		local item110 = choose(110)
		local item111 = choose(111)
		local item112 = choose(112)
		local item113 = choose(113)
		local item114 = choose(114)
		local item115 = choose(115)
		local item116 = choose(116)
		local item117 = choose(117)
		local item118 = choose(118)
		local item119 = choose(119)
		local item120 = choose(120)
		local item121 = choose(121)
		local item122 = choose(122)
		local item123 = choose(123)
		local item124 = choose(124)
		local item125 = choose(125)
		local item126 = choose(126)
		local item127 = choose(127)
		local item128 = choose(128)
		local item129 = choose(129)
		local item130 = choose(130)
		local item131 = choose(131)
		local item132 = choose(132)
		local item133 = choose(133)
		local item134 = choose(134)
		local item135 = choose(135)
		local item136 = choose(136)
		local item137 = choose(137)
		local item138 = choose(138)
		local item139 = choose(139)
		local item140 = choose(140)
		local item141 = choose(141)
		local item142 = choose(142)
		local item143 = choose(143)
		local item144 = choose(144)
		local item145 = choose(145)
		local item146 = choose(146)
		local item147 = choose(147)
		local item148 = choose(148)
		local item149 = choose(149)
		local item150 = choose(150)
		local item151 = choose(151)
		local item152 = choose(152)
		local item153 = choose(153)
		local item154 = choose(154)
		local item155 = choose(155)
		local item156 = choose(156)
		local item157 = choose(157)
		local item158 = choose(158)
		local item159 = choose(159)
		local item160 = choose(160)
		local item161 = choose(161)
		local item162 = choose(162)
		local item163 = choose(163)
		local item164 = choose(164)
		local item165 = choose(165)
		local item166 = choose(166)
		local item167 = choose(167)
		local item168 = choose(168)
		local item169 = choose(169)
		local item170 = choose(170)
		local item171 = choose(171)
		local item172 = choose(172)
		local item173 = choose(173)
		local item174 = choose(174)
		local item175 = choose(175)
		local item176 = choose(176)
		local item177 = choose(177)
		local item178 = choose(178)
		local item179 = choose(179)
		local item180 = choose(180)
		local item181 = choose(181)
		local item182 = choose(182)
		local item183 = choose(183)
		local item184 = choose(184)
		local item185 = choose(185)
		local item186 = choose(186)
		local item187 = choose(187)
		local item188 = choose(188)
		local item189 = choose(189)
		local item190 = choose(190)
		local item191 = choose(191)
		local item192 = choose(192)
		local item193 = choose(193)
		local item194 = choose(194)
		local item195 = choose(195)
		local item196 = choose(196)
		local item197 = choose(197)
		local item198 = choose(198)
		local item199 = choose(199)
		local item200 = choose(200)
		print(math.abs(x))
		print(item001, item002, item003, item004, item005, item006, item007, item008)
		print(item009, item010, item011, item012, item013, item014, item015, item016)
		print(item017, item018, item019, item020, item021, item022, item023, item024)
		print(item025, item026, item027, item028, item029, item030, item031, item032)
		print(item033, item034, item035, item036, item037, item038, item039, item040)
		print(item041, item042, item043, item044, item045, item046, item047, item048)
		print(item049, item050, item051, item052, item053, item054, item055, item056)
		print(item057, item058, item059, item060, item061, item062, item063, item064)
		print(item065, item066, item067, item068, item069, item070, item071, item072)
		print(item073, item074, item075, item076, item077, item078, item079, item080)
		print(item081, item082, item083, item084, item085, item086, item087, item088)
		print(item089, item090, item091, item092, item093, item094, item095, item096)
		print(item097, item098, item099, item100, item101, item102, item103, item104)
		print(item105, item106, item107, item108, item109, item110, item111, item112)
		print(item113, item114, item115, item116, item117, item118, item119, item120)
		print(item121, item122, item123, item124, item125, item126, item127, item128)
		print(item129, item130, item131, item132, item133, item134, item135, item136)
		print(item137, item138, item139, item140, item141, item142, item143, item144)
		print(item145, item146, item147, item148, item149, item150, item151, item152)
		print(item153, item154, item155, item156, item157, item158, item159, item160)
		print(item161, item162, item163, item164, item165, item166, item167, item168)
		print(item169, item170, item171, item172, item173, item174, item175, item176)
		print(item177, item178, item179, item180, item181, item182, item183, item184)
		print(item185, item186, item187, item188, item189, item190, item191, item192)
		print(item193, item194, item195, item196, item197, item198, item199, item200)
	end
end
local f1 = make(-3)
local f2 = make(-4)
f1()
f2()

--== DF_RDCF2_or_then_and_condition_printed_as_if_expression_condition
-- fix_close (2026-11-04 05:31), readability, NOT close family, NOT DA (identical on base and DA a3): found through the DA
-- identity matrix's `chain` context. `if (A or B) and C then .. end` prints as `if if A then C else B and C then` at O0g0-
-- O1g2 on v16j 9f81ae72, k16 789eb582, k43'' f273b9e4 and DA a3 76fbaa78 (O2 structured as written); same with `not B`;
-- `A and (B or C)` is printed as written. Behaviour correct. Owner/letter: lead (conditions / Structurer:chain family).
-- Decision point (instrumented copy, O0g1): Structurer:conditionalBody gets ONE 3-test chain (`condBody b=0 e=11
-- exits=9,7 nodes=3`), so structuring succeeds; the if-expression comes from building the condition from that chain:
-- bytecode `JUMPIFEQ x,1 -> 4 (test C)`, `JUMPIFNOT c -> 9 (false)`, then 4: `JUMPIFEQ y,3 -> 9`, 7: then-block. Test C is
-- shared by the two true paths of `x == 1 or c`; Structurer:chainCond emits `if A then C else B and C` instead of
-- factoring the shared successor as `(A or B) and C`.
--@ absent: if if
local function f(x, y, c)
	if (x == 1 or c) and y ~= 3 then
		return 1
	end
	return 0
end
print(f(1, 2, true), f(2, 2, false), f(2, 3, false), f(1, 3, true))

--== DG_CG1C_MV_SETMT
-- multi-variable local: Luau's TableShape predicts only `local t = <hint>` with ONE var and ONE value -> never sized
-- (O1/O2: NEWTABLE B=0); at O0g2 m1's debug local starts right after the CALL, like a fresh single local's
local MTN = {__newindex = function(s, k, v) rawset(s, k, v) end}
local z, m1 = 0, setmetatable({}, MTN)
m1.c = "w"
m1.on = "w"
m1.name = 27
local r = {} for k in pairs(m1) do r[#r + 1] = k end print(z, table.concat(r, ","))

--== DG_CG1C_MV_TABLE
local z, t = 0, {}
t.c = "w"
t.on = "w"
t.name = 27
local r = {} for k in pairs(t) do r[#r + 1] = k end print(z, table.concat(r, ","))

--== DG_CG1C_MV_TABLE_FIRST
-- the table is the FIRST of two values: its local starts after the second value's code (no CG1c proof either way)
local t, z = {}, 0
t.c = "w"
t.on = "w"
t.name = 27
local r = {} for k in pairs(t) do r[#r + 1] = k end print(z, table.concat(r, ","))

--== DH_WX01_folded_head_twin_obs
-- wrong-extent: q hand-writes P's head (if flag then OBS; t.n += 1 end) right before a genuine P(false, tt) whose inline folds that head away
function OBS(tag)
	local d = 0
	while debug.info(d + 1, "f") do
		d += 1
	end
	print(tag, d)
end
local function P(flag, t)
	if flag then
		OBS("w")
		t.n = t.n + 1
	end
	local a = t.n * 2
	local b = a + t.n
	local c = b * a + 1
	local d = c - b * 3
	local e = d + a * c
	local g = e % 7 + b
	return g
end
local function q(...)
	local f, tt = ...
	if f then
		OBS("w")
		tt.n = tt.n + 1
	end
	local r = P(false, tt)
	return r
end
print(q(true, { n = 1 }))
print(q(false, { n = 2 }))

--== DH_WX02_folded_head_twin_plain
-- wrong-extent without an observer: hand-written head + genuine folded inline (value-equal; checks what the matcher accepts)
local function P(flag, t)
	if flag then
		t.n = t.n + 1
	end
	local a = t.n * 2
	local b = a + t.n
	local c = b * a + 1
	local d = c - b * 3
	local e = d + a * c
	local g = e % 7 + b
	return g
end
local function q(...)
	local f, tt = ...
	if f then
		tt.n = tt.n + 1
	end
	local r = P(false, tt)
	return r
end
print(q(true, { n = 1 }))
print(q(false, { n = 2 }))

--== DH_WX03_folded_head_twin_obs_stmt
-- as WX01 with the call used as a statement and the result read from the table afterwards
function OBS(tag)
	local d = 0
	while debug.info(d + 1, "f") do
		d += 1
	end
	print(tag, d)
end
local function P(flag, t)
	if flag then
		OBS("w")
		t.n = t.n + 1
	end
	local a = t.n * 2
	local b = a + t.n
	local c = b * a + 1
	local d = c - b * 3
	local e = d + a * c
	t.m = e % 7 + b
end
local function q(...)
	local f, tt = ...
	if f then
		OBS("w")
		tt.n = tt.n + 1
	end
	P(false, tt)
	return tt.m
end
print(q(true, { n = 1 }))
print(q(false, { n = 2 }))

--== DJ_FN01_named_local_function_debug_name
local function hello()
	return 1
end
print(debug.info(hello, "n"), hello())

--== DJ_FN02_named_global_function_debug_name
function greet()
	return 2
end
print(debug.info(greet, "n"), greet())

--== DJ_FN03_anonymous_function_control
local f = function()
	return 3
end
print(debug.info(f, "n"), f())

--== DK_R4A_NEW22_ctor_record_function_renamed_by_name_collision_loses_debug_name
-- LETTER DK (lead 2026-11-04; owner read1, after DJ). hunt_r4a instance #10 (gen/fuzz_r4w.py "function names / frames" seed 46 O0g1, FUZZ_R4W_EXCLUDE=factory; reduced by hand;
-- probe12/ctor_name*.luau, names_min.luau). DEBUG-NAME family (CP's area). Luau names a constructor record-field function
-- after its key (`{new = function}` -> debug name "new"). At O0 the closure is computed into a temp register and the
-- printer materializes it as a new local (Printer:assign, closure in a new local: name = fctx:initDebugName(r, pc) or
-- sanitize(p.debugname), then fctx:uniqueName) and prints `{new = new}`; when `new` is already a visible local (here the
-- first table's), uniqueName gives `new2`: v16j printed `local function new2` (debug name "new2"); since read1's CP rule
-- (Printer:namedDef, k53+) `local new2 = function` (debug name ""). Both lose "new"; the inline item `new = function ..`
-- (the original's own form) keeps it.
-- expected (g1/g2): new new new new     actual k61: `new  new ` (O0g1, O0g2), v16j / WIP k16 / k28: `new new2 new new2`
-- VERIFIED (logs/names_min_builds.txt): normal + roblox O0g1-O0g2 mismatch on v16j 9f81ae72, WIP k16, k28 3f0e8871, chain_d
-- k61 728cc49d, k61u 6546b65e; forced fails O0g1-g2 too (R4A_NEW24's mechanism). Pre-existing.
local A = {new = function() return debug.info(1, "n") end}
local B = {new = function() return debug.info(1, "n") end}
print(debug.info(A.new, "n"), debug.info(B.new, "n"), A.new(), B.new())

--== DK_R4A_NEW22b_param_named_like_record_key
-- LETTER DK. hunt_r4a instance #10: NEW22 with the key's name taken by a parameter (O0g2: the parameter's debug-local name `init`).
-- expected: init init 7     actual k61: `  7` (O0g2), v16j: `init2 init2 7`; forced O0-O2 g1-g2 fails too.
local function mk(init)
	return {init = function() return debug.info(1, "n"), init end}
end
local o = mk(7)
print(debug.info(o.init, "n"), o.init())

--== DK_R4A_NEW22c_local_named_like_record_key_used_later
-- LETTER DK. hunt_r4a instance #10: NEW22 with the key's name taken by an earlier local that is read later (O0g2).
-- expected: new new 5     actual k61: `  5` (O0g2), v16j: `new2 new2 5`.
local new = 5
local A = {new = function() return debug.info(1, "n") end}
print(debug.info(A.new, "n"), A.new(), new)

--== DL_R4A_NEW23_named_handler_registered_through_O2_inlined_helper_g2
-- LETTER DL (lead 2026-11-04; owner fix_p, after DC; read1 ACKs). hunt_r4a instance #10 (probe12/names_n2b.luau N2r1; origin fuzz_r4w seed 41 O2g2). DEBUG-NAME family. At O2 Luau inlines
-- register(); the handler closure's register then carries the inlined parameter's debug-local name `fn` (g2 only), and
-- Printer:assign names the new local from fctx:initDebugName(r, pc) = "fn" instead of the prototype's debug name: v16j
-- printed `local function fn` (debug name "fn"), k53+ `local fn = function` (debug name "", namedDef("fn") false).
-- expected: onClick onClick     actual k61: ` ` (O2g2), v16j: `fn fn`. O0-O2 g0-g1 and O0/O1 g2 pass.
-- VERIFIED: normal O2g2 mismatch on v16j, k61u (probe12/names_n2b.luau); names_min.luau N2 (show(tag, f)) on v16j, WIP
-- k16, k28, k61, k61u (normal + roblox O2g2; forced O0-O2 g1-g2). Pre-existing.
local handlers = {}
local function register(name, fn)
	handlers[name] = fn
end
local function onClick()
	return debug.info(1, "n")
end
register("click", onClick)
print(debug.info(handlers.click, "n"), handlers.click())

--== DL_R4A_NEW23b_closure_passed_to_inlined_helper_param_used_later
-- LETTER DL. hunt_r4a instance #10: NEW23 with the closure also called directly afterwards. expected `f1 f1 / 1`, actual k61
-- `f1  / 1` (O2g2), v16j `f1 f / 1`.
local function show(tag, f)
	print(tag, debug.info(f, "n"))
end
local function f1()
	return 1
end
show("f1", f1)
print(f1())

--== DM_DFV_OPEN_or_and_local
-- OPEN (not fixed by DF d1): value context. `(x == 1 or c) and y ~= 3` assigned to a local prints as
-- `local v = if arg1 == 1 then arg2 ~= 3 else arg3 and arg2 ~= 3`: tryValueRegion's walkFrom lifts the shared `y ~= 3`
-- block once per path, so the region tree has two copies and nothing to reduce; a source if-expression
-- `if A then Y else B and Y` (two Y blocks) is indistinguishable without block provenance.
--@ absent: then
local M = setmetatable({}, nil)
function M.f(x, y, c)
	local v = (x == 1 or c) and y ~= 3
	return v
end
print(M.f(1, 2, nil), M.f(2, 2, 1), M.f(2, 3, 1), M.f(1, 3, nil), M.f(2, 2, nil))

--== DM_DFV_OPEN_or_and_return_locals
--@ absent: then
local M = setmetatable({}, nil)
function M.f(a, b, y)
	return (a or b) and y
end
print(M.f(1, nil, 3), M.f(nil, 1, false), M.f(nil, nil, 3), M.f(false, nil, 3))

--== DM_DFV_OPEN_or3_and_call_arg
--@ absent: then
local M = setmetatable({}, nil)
function M.g(...)
	return select("#", ...), ...
end
function M.f(a, b, c, y)
	return M.g((a or b or c) and y)
end
print(M.f(1, nil, nil, 3), M.f(nil, nil, 1, 4), M.f(nil, nil, nil, 5))

--== DN_DNR_chain_D4_W1
-- Independent chain depth 4, leaf body length 1.
local function step1(value)
	local function step2(value)
		local function step3(value)
			local function step4(value)
				value = (value + 1) % 100003
				return value
			end
			return step4(value + 3) * 1
		end
		return step3(value + 2) * 1
	end
	return step2(value + 1) * 1
end
print(step1(7), step1(11))

--== DN_DNR_chain_D8_W1
-- Independent chain depth 8, leaf body length 1.
local function step1(value)
	local function step2(value)
		local function step3(value)
			local function step4(value)
				local function step5(value)
					local function step6(value)
						local function step7(value)
							local function step8(value)
								value = (value + 1) % 100003
								return value
							end
							return step8(value + 7) * 1
						end
						return step7(value + 6) * 1
					end
					return step6(value + 5) * 1
				end
				return step5(value + 4) * 1
			end
			return step4(value + 3) * 1
		end
		return step3(value + 2) * 1
	end
	return step2(value + 1) * 1
end
print(step1(7), step1(11))

--== DN_DNR_chain_D12_W1
-- Independent chain depth 12, leaf body length 1.
local function step1(value)
	local function step2(value)
		local function step3(value)
			local function step4(value)
				local function step5(value)
					local function step6(value)
						local function step7(value)
							local function step8(value)
								local function step9(value)
									local function step10(value)
										local function step11(value)
											local function step12(value)
												value = (value + 1) % 100003
												return value
											end
											return step12(value + 11) * 1
										end
										return step11(value + 10) * 1
									end
									return step10(value + 9) * 1
								end
								return step9(value + 8) * 1
							end
							return step8(value + 7) * 1
						end
						return step7(value + 6) * 1
					end
					return step6(value + 5) * 1
				end
				return step5(value + 4) * 1
			end
			return step4(value + 3) * 1
		end
		return step3(value + 2) * 1
	end
	return step2(value + 1) * 1
end
print(step1(7), step1(11))

--== DN_DNR_chain_D16_W1
-- Independent chain depth 16, leaf body length 1.
local function step1(value)
	local function step2(value)
		local function step3(value)
			local function step4(value)
				local function step5(value)
					local function step6(value)
						local function step7(value)
							local function step8(value)
								local function step9(value)
									local function step10(value)
										local function step11(value)
											local function step12(value)
												local function step13(value)
													local function step14(value)
														local function step15(value)
															local function step16(value)
																value = (value + 1) % 100003
																return value
															end
															return step16(value + 15) * 1
														end
														return step15(value + 14) * 1
													end
													return step14(value + 13) * 1
												end
												return step13(value + 12) * 1
											end
											return step12(value + 11) * 1
										end
										return step11(value + 10) * 1
									end
									return step10(value + 9) * 1
								end
								return step9(value + 8) * 1
							end
							return step8(value + 7) * 1
						end
						return step7(value + 6) * 1
					end
					return step6(value + 5) * 1
				end
				return step5(value + 4) * 1
			end
			return step4(value + 3) * 1
		end
		return step3(value + 2) * 1
	end
	return step2(value + 1) * 1
end
print(step1(7), step1(11))

--== DN_DNR_chain_D20_W1
-- Independent chain depth 20, leaf body length 1.
local function step1(value)
	local function step2(value)
		local function step3(value)
			local function step4(value)
				local function step5(value)
					local function step6(value)
						local function step7(value)
							local function step8(value)
								local function step9(value)
									local function step10(value)
										local function step11(value)
											local function step12(value)
												local function step13(value)
													local function step14(value)
														local function step15(value)
															local function step16(value)
																local function step17(value)
																	local function step18(value)
																		local function step19(value)
																			local function step20(value)
																				value = (value + 1) % 100003
																				return value
																			end
																			return step20(value + 19) * 1
																		end
																		return step19(value + 18) * 1
																	end
																	return step18(value + 17) * 1
																end
																return step17(value + 16) * 1
															end
															return step16(value + 15) * 1
														end
														return step15(value + 14) * 1
													end
													return step14(value + 13) * 1
												end
												return step13(value + 12) * 1
											end
											return step12(value + 11) * 1
										end
										return step11(value + 10) * 1
									end
									return step10(value + 9) * 1
								end
								return step9(value + 8) * 1
							end
							return step8(value + 7) * 1
						end
						return step7(value + 6) * 1
					end
					return step6(value + 5) * 1
				end
				return step5(value + 4) * 1
			end
			return step4(value + 3) * 1
		end
		return step3(value + 2) * 1
	end
	return step2(value + 1) * 1
end
print(step1(7), step1(11))

--== DO_SAN01_underscore_run_local_function
-- read1 08:1x finding: sanitize() collapses runs of '_' -> `local my_helper = function`, debug.info name changes
local function my__helper(x) return x + 1 end
local t = {my__helper}
print(debug.info(t[1], "n"), t[1](1))

--== DO_SAN02_name_longer_than_40
-- sanitize() truncates names to 40 characters
local function aVeryLongLocalFunctionNameBeyondFortyChars_x(y) return y * 2 end
local t = {aVeryLongLocalFunctionNameBeyondFortyChars_x}
print(debug.info(t[1], "n"), t[1](2))

--== DO_SAN03_leading_double_underscore
local function __private(z) return z - 1 end
local t = {__private}
print(debug.info(t[1], "n"), t[1](3))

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

--== DR_FCI01_two_records_one_local_index_item
-- rev_deinline2 relaunch #10 (2026-11-05), found while designing CJ-b variants (out/review_tests_CJB.luau CJB13). PRE-EXISTING, outside
-- deinline2's scope (no inlining involved: fails at O1). Same config, normal + roblox, O1g0 O1g1 O1g2 O2g0 O2g1 O2g2 (forced passes); fails on
-- stable v16j 9f81ae72, WIP ab49921a (k16ct+CZ) and deinline2's 2602f095 (identical results). Hand-written program (no seed).
-- ROOT CAUSE (markConstructors, the `[n] = local` branch: `-- v11: SETTABLEN included ([n] = local; regress R009)`, 2602f095 line 1011):
-- a store whose value register is BELOW the table register is accepted only while `needHash() or tmplKeys ~= nil`. An index item that
-- inArray(j) places in the predicted array part (O1+: [1]..[aux]) needs no hash slot, but once the records have filled the declared hash
-- size B the branch rejects it; the store then reads the table register r, so the generic branch ends the scan. The literal is printed
-- `{records}` + `t[k] = v` stores -> recompiled NEWTABLE has aux 0 instead of aux N (Luau predicts no array for a non-empty literal's later
-- stores; TableShape only sizes `local t = {}`), the first index store rehashes the full hash part and the record nodes come back in a
-- different order -> pairs order differs at the SAME config. (A temp-valued index item passes via the `j.a > r` branch, which ignores
-- needHash; the cut is also latent for other key names, e.g. {a = 1, b = 2, [1] = i} is cut but its order happens to coincide.)
-- Not a twin case: FCI01's literal and its `local t = {}` + stores twin compile to IDENTICAL O1g0 / O2g0 bytecode (NEWTABLE B=2 aux=1, verified
-- with bcinfo), while the printed `{draw = 1, name = 2}` + `t[1] = i1` compiles to DUPTABLE (no array part): it matches neither text.
-- Suggested direction (TESTONLY check pending): accept `inArray(j)` stores in that branch: `(needHash() or tmplKeys ~= nil or inArray(j))`.
-- O1g0 normal: expected '1\t1=10,draw=1,name=2' got '1\t1=10,name=2,draw=1' (decompiled `{draw = 1, name = 2}` + `tbl[1] = ...`).
local i1 = tonumber("10")
local t = {draw = 1, name = 2, [1] = i1}
local keys = {}
for k, v in pairs(t) do
	table.insert(keys, tostring(k) .. "=" .. tostring(v))
end
print(#t, table.concat(keys, ","))

--== DR_FCI02_local_index_item_then_constant_items
-- same root cause as FCI01 (markConstructors `[n] = local` branch gated by needHash() for an inArray store).
-- O1g0 normal: expected '4\t0\t1=1,2=2,3=false,4=s,draw=1,name=1' got '...,4=s,name=1,draw=1' (decompiled `{draw = 1, name = 1}` + four index stores).
local cnt = 0
local i = tonumber("1")
local t = {draw = 1, name = 1, [1] = i, [2] = 2, [3] = false, [4] = "s"}
local keys = {}
for k, v in pairs(t) do
	table.insert(keys, tostring(k) .. "=" .. tostring(v))
end
print(#t, cnt, table.concat(keys, ","))

--== DR_FCI03_loop_variable_index_item
-- same root cause as FCI01 (markConstructors `[n] = local` branch gated by needHash() for an inArray store).
-- O1g0 normal: expected '4\t0\t1=1,2=2,3=false,4=s,draw=1,name=1' got '...,4=s,name=1,draw=1' (the value is the numeric-for variable).
local cnt = 0
for i = 1, 1 do
	local t = {draw = i, name = 1, [1] = i, [2] = 2, [3] = false, [4] = "s"}
	local keys = {}
	for k, v in pairs(t) do
		table.insert(keys, tostring(k) .. "=" .. tostring(v))
	end
	print(#t, cnt, table.concat(keys, ","))
end

--== DR_FCI04_parameter_index_item
-- same root cause as FCI01 (markConstructors `[n] = local` branch gated by needHash() for an inArray store).
-- O1g0 normal: expected '1 1=3,draw=1,name=2' got '1 1=3,name=2,draw=1' (the value is a parameter).
local function make(v)
	local t = {draw = 1, name = 2, [1] = v}
	local keys = {}
	for k, w in pairs(t) do
		table.insert(keys, tostring(k) .. "=" .. tostring(w))
	end
	return #t .. " " .. table.concat(keys, ",")
end
print(make(tonumber("3")))

--== DS_if_50
local T = {a = 1, b = 2, c = 3}
local function f(c)
	local acc = 0
	if c then
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
	end
	return acc
end
print(f(true), f(false))

--== DS_if_300
local T = {a = 1, b = 2, c = 3}
local function f(c)
	local acc = 0
	if c then
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
	end
	return acc
end
print(f(true), f(false))

--== DS_ifelse_50
local T = {a = 1, b = 2, c = 3}
local function f(c)
	local acc = 0
	if c then
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
	else
		acc = -1
	end
	return acc
end
print(f(true), f(false))

--== DS_ifelse_300
local T = {a = 1, b = 2, c = 3}
local function f(c)
	local acc = 0
	if c then
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
	else
		acc = -1
	end
	return acc
end
print(f(true), f(false))

--== DS_while_50
local T = {a = 1, b = 2, c = 3}
local function f(n)
	local acc, i = 0, 0
	while i < n do
		i += 1
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
	end
	return acc
end
print(f(0), f(2))

--== DS_while_300
local T = {a = 1, b = 2, c = 3}
local function f(n)
	local acc, i = 0, 0
	while i < n do
		i += 1
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
	end
	return acc
end
print(f(0), f(2))

--== DS_forn_50
local T = {a = 1, b = 2, c = 3}
local function f(n)
	local acc = 0
	for i = 1, n do
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
	end
	return acc
end
print(f(0), f(2))

--== DS_forn_300
local T = {a = 1, b = 2, c = 3}
local function f(n)
	local acc = 0
	for i = 1, n do
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
	end
	return acc
end
print(f(0), f(2))

--== DS_forg_50
local T = {a = 1, b = 2, c = 3}
local function f(t)
	local acc = 0
	for _, v in ipairs(t) do
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
	end
	return acc
end
print(f({}), f({1, 2}))

--== DS_forg_300
local T = {a = 1, b = 2, c = 3}
local function f(t)
	local acc = 0
	for _, v in ipairs(t) do
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
	end
	return acc
end
print(f({}), f({1, 2}))

--== DS_repeat_50
local T = {a = 1, b = 2, c = 3}
local function f(n)
	local acc, i = 0, 0
	repeat
		i += 1
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
	until i >= n
	return acc
end
print(f(0), f(2))

--== DS_repeat_300
local T = {a = 1, b = 2, c = 3}
local function f(n)
	local acc, i = 0, 0
	repeat
		i += 1
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
	until i >= n
	return acc
end
print(f(0), f(2))

--== DS_plain_50
local T = {a = 1, b = 2, c = 3}
local function f(c)
	local acc = 0
	do
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
	end
	return acc
end
print(f(true), f(false))

--== DS_plain_300
local T = {a = 1, b = 2, c = 3}
local function f(c)
	local acc = 0
	do
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
	end
	return acc
end
print(f(true), f(false))

--== DS_DSBIG_if_1000
local T = {a = 1, b = 2, c = 3}
local function f(c)
	local acc = 0
	if c then
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
	end
	return acc
end
print(f(true), f(false))

--== DS_DSBIG_ifelse_1000
local T = {a = 1, b = 2, c = 3}
local function f(c)
	local acc = 0
	if c then
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
	else
		acc = -1
	end
	return acc
end
print(f(true), f(false))

--== DS_DSBIG_plain_1000
local T = {a = 1, b = 2, c = 3}
local function f(c)
	local acc = 0
	do
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc * 1.0000001 - T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc * 1.0000001 - T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc * 1.0000001 - T.b
		acc = acc + T.c
		acc = acc + T.a
		acc = acc + T.b
		acc = acc + T.c
		acc = acc + T.a
	end
	return acc
end
print(f(true), f(false))

--== DT_DAL01_plain_upvalue_item_then_dead_upvalue_arg
-- rev_deinline2 relaunch #10 (2026-11-05 01:4x UTC). PRE-EXISTING, SAME CONFIG, all three modes (normal / forced / roblox), O2g0 O2g1 O2g2
-- (DAL05: O2g2 only). Fails identically on stable v16j 9f81ae72, WIP ab49921a (k16ct+CZ), deinline2 2602f095 and gen_r5d's chain base
-- k26_cx_p52 18619b7f (16/54 per mode on this file); guards out/guards_dead_arg_load_cut.luau pass 45/45 x3 on all four.
-- Found by my CJ-b fuzzer work/cjb/gen_cjb.py seed 22 (DAL06), then reduced by hand (work/cjb/dl*_probe.luau).
-- SHAPE: O2 inlines K(a) where K ignores its parameter and `a` is an UPVALUE of the function building the literal: Luau still evaluates the
-- argument into the parameter register (dead GETUPVAL, never read). An EARLIER constructor item reads memory or may run code (`b` upvalue,
-- `#log`, `cfg.n`, `tostring(1)`).
-- ROOT CAUSE (Lifter, 2602f095 lines): Lifter:set (2070) cannot inline the dead value (no use) and emits `R2 = upvalue a` as a statement;
-- Lifter:emit (1930) puts the pending constructor into `must` because `conflict = ... (effects.mem and (pe.sum.mem or pe.sum.side))` (two
-- memory reads keep their order: "reads of tables/globals can run metamethods") and Lifter:tryCtorBuffer refuses (`assign` with a `reg`
-- target) -> materialize(): the literal is written out at the inlined call (`local tbl = {id = v2, [1] = 1, [2] = missing}` +
-- `local v3 = v1` + `tbl[3] = 7`). The recompiled literal has aux 2 instead of 3 (array part sized for fewer items), so the later index
-- store goes through the hash / rehash: #t of a table with a nil hole and pairs order differ at the SAME config.
-- The ordering constraint is unnecessary here: an upvalue read cannot run code, and a DEAD read's value is unobservable.
-- CONTROLS (guards file): constant / import items only (DALG01: no conflict, the dead load is printed before the literal, which stays
-- whole), dead MOVE argument (DALG02: no memory read), dead global argument (DALG03: GETIMPORT = import, not mem), constant argument
-- (DALG04: no load), inlined call as the last item (DALG05).
-- O2g0 normal: expected '3\ntrue' got '1\ntrue' (printed `{id = v2, [1] = 1, [2] = missing}` + `local v3 = v1` + `tbl[3] = 7`).
local function K(v)
	return 7
end
local a = tonumber("3")
local b = tostring("b")
local ok = pcall(function()
	local t = {id = b, [1] = 1, [2] = missing, [3] = K(a)}
	print(#t)
end)
print(ok)

--== DT_DAL02_pairs_order_length_item_then_dead_upvalue_arg
-- same root cause as DAL01 (Lifter:emit orders the dead argument load after a memory-reading item; constructor cut).
-- O2g0 normal: expected '4\t1,2,3,4,id,name,draw' got '4\t1,2,3,4,draw,name,id' (no hole needed: the cut index items rehash the records).
local function K(v)
	return 7
end
local a = tonumber("3")
local log = {}
local ok = pcall(function()
	local t = {id = #log, name = 0, draw = 7, [1] = 1, [2] = 2, [3] = K(a), [4] = 2}
	local keys = {}
	for k in pairs(t) do
		table.insert(keys, tostring(k))
	end
	print(#t, table.concat(keys, ","))
end)
print(ok)

--== DT_DAL03_call_item_then_dead_upvalue_arg
-- same root cause as DAL01 (Lifter:emit orders the dead argument load after a memory-reading item; constructor cut).
-- O2g0 normal: expected '3\ntrue' got '1\ntrue' (earlier item = a call).
local function K(v)
	return 7
end
local a = tonumber("3")
local ok = pcall(function()
	local t = {id = tostring(1), [1] = 1, [2] = missing, [3] = K(a)}
	print(#t)
end)
print(ok)

--== DT_DAL04_field_item_then_dead_upvalue_arg
-- same root cause as DAL01 (Lifter:emit orders the dead argument load after a memory-reading item; constructor cut).
-- O2g0 normal: expected '3\ntrue' got '1\ntrue' (earlier item = a field read).
local function K(v)
	return 7
end
local a = tonumber("3")
local cfg = {n = 1}
local ok = pcall(function()
	local t = {id = cfg.n, [1] = 1, [2] = missing, [3] = K(a)}
	print(#t)
end)
print(ok)

--== DT_DAL05_g2_named_inlined_parameter
-- same root cause as DAL01 (Lifter:emit orders the dead argument load after a memory-reading item; constructor cut).
-- O2g2 only, normal: expected '3\ntrue' got '1\ntrue': K USES its parameter, but at g2 the inlined parameter has a debug local, so the
-- Lifter keeps `local v = a` as a statement -> same conflict and cut (`t[3] = v`). O2g0/g1 pass (the load is inlined into the item).
local function K(v)
	return v
end
local a = tonumber("3")
local log = {}
local ok = pcall(function()
	local t = {id = #log, [1] = 1, [2] = missing, [3] = K(a)}
	print(#t)
end)
print(ok)

--== DT_DALG01_constant_items_dead_upvalue_arg_hoisted
-- guard: constant / import items before the dead upvalue load -> no conflict; the literal stays whole (passes on every build).
local function K(v)
	return 7
end
local a = tonumber("3")
local ok = pcall(function()
	local t = {id = 0, [1] = 1, [2] = missing, [3] = K(a)}
	print(#t)
end)
print(ok)

--== DT_DALG02_dead_move_arg_no_memory_read
-- guard: dead MOVE argument (reassigned local) -> no memory read, no cut (passes on every build).
local function K(v)
	return 7
end
local log = {}
local ok = pcall(function()
	local a = tonumber("3")
	a = a + 1
	local t = {id = #log, [1] = 1, [2] = missing, [3] = K(a)}
	print(#t, a)
end)
print(ok)

--== DT_DALG03_dead_global_import_arg
-- guard: dead global argument (GETIMPORT is an import, not mem) -> no cut (passes on every build).
local function K(v)
	return 7
end
local log = {}
local ok = pcall(function()
	local t = {id = #log, [1] = 1, [2] = missing, [3] = K(someglobal)}
	print(#t)
end)
print(ok)

--== DT_DALG04_constant_argument
-- guard: constant argument, nothing loaded (passes on every build).
local function K(v)
	return 7
end
local ok = pcall(function()
	local t = {[1] = 1, [2] = missing, [3] = K(3)}
	print(#t)
end)
print(ok)

--== DT_DALG05_no_items_after_inline
-- guard: the inlined call is the last item, nothing to cut (passes on every build).
local function K(v)
	return 7
end
local a = tonumber("3")
local function build()
	return {name = 0, id = 0, draw = 7, [1] = 1, [2] = 2, [3] = 3, [4] = K(a)}
end
local t = build()
local keys = {}
for k, v in pairs(t) do
	table.insert(keys, tostring(k) .. "=" .. tostring(v))
end
print(#t, table.concat(keys, ","))

--== DV_ANDVAL_3
g0 = 0
g1 = 1
g2 = 2
local x = g0 and g1 and g2
print(x)

--== DV_ORVAL_3
local t = {}
local x = t[0] or t[1] or t[2] or 'none'
print(x)

--== DV_ANDOR_3
g0 = 0
g1 = 1
g2 = 2
local y = (g0 and g1) or (g1 and g2) or (g2 and g0)
print(y)

--== DV_ANDIF_3
g0 = 0
g1 = 1
g2 = 2
if g0 and g1 and g2 then print(1) else print(2) end

--== DV_ELSEIF_3
local x, y = tonumber('5'), 0
if x == 0 then y = -1
elseif x == 1 then y = 3
elseif x == 2 then y = 6
end
print(y)

--== DV_ELSEIF_CALL_3
local x = tonumber('7')
if x == 0 then print(0)
elseif x == 1 then print(1)
elseif x == 2 then print(2)
else print('other') end

--== DV_ELSEIF_VAL_3
local x, y = tonumber('3'), nil
if x == 0 then y = 0
elseif x == 1 then y = x and 1 or -1
elseif x == 2 then y = x and 2 or -2
end
print(y)

--== DV_IFEXPR_3
local x = tonumber('2')
local y = if x == 0 then 0 else if x == 1 then 7 else if x == 2 then 14 else -1
print(y)

--== DV_NESTED_3
g0 = 0
g1 = 1
g2 = 2
local function f(a, b)
	if a and b then
		return g0 and g1 and g2
	end
	return a or b
end
print(f(1, 2), f(nil, 3))

--== DV_ANDVAL_12
g0 = 0
g1 = 1
g2 = 2
g3 = 3
g4 = 4
g5 = 0
g6 = 1
g7 = 2
g8 = 3
g9 = 4
g10 = 0
g11 = 1
local x = g0 and g1 and g2 and g3 and g4 and g5 and g6 and g7 and g8 and g9 and g10 and g11
print(x)

--== DV_ORVAL_12
local t = {}
local x = t[0] or t[1] or t[2] or t[3] or t[4] or t[5] or t[6] or t[7] or t[8] or t[9] or t[10] or t[11] or 'none'
print(x)

--== DV_ANDOR_12
g0 = 0
g1 = 1
g2 = 2
g3 = 3
g4 = 4
g5 = 0
g6 = 1
g7 = 2
g8 = 3
g9 = 4
g10 = 0
g11 = 1
local y = (g0 and g1) or (g1 and g2) or (g2 and g3) or (g3 and g4) or (g4 and g5) or (g5 and g6) or (g6 and g7) or (g7 and g8) or (g8 and g9) or (g9 and g10) or (g10 and g11) or (g11 and g0)
print(y)

--== DV_ANDIF_12
g0 = 0
g1 = 1
g2 = 2
g3 = 3
g4 = 4
g5 = 0
g6 = 1
g7 = 2
g8 = 3
g9 = 4
g10 = 0
g11 = 1
if g0 and g1 and g2 and g3 and g4 and g5 and g6 and g7 and g8 and g9 and g10 and g11 then print(1) else print(2) end

--== DV_ELSEIF_12
local x, y = tonumber('5'), 0
if x == 0 then y = -1
elseif x == 1 then y = 3
elseif x == 2 then y = 6
elseif x == 3 then y = 9
elseif x == 4 then y = 12
elseif x == 5 then y = 15
elseif x == 6 then y = 18
elseif x == 7 then y = 21
elseif x == 8 then y = 24
elseif x == 9 then y = 27
elseif x == 10 then y = 30
elseif x == 11 then y = 33
end
print(y)

--== DV_ELSEIF_CALL_12
local x = tonumber('7')
if x == 0 then print(0)
elseif x == 1 then print(1)
elseif x == 2 then print(2)
elseif x == 3 then print(3)
elseif x == 4 then print(4)
elseif x == 5 then print(5)
elseif x == 6 then print(6)
elseif x == 7 then print(7)
elseif x == 8 then print(8)
elseif x == 9 then print(9)
elseif x == 10 then print(10)
elseif x == 11 then print(11)
else print('other') end

--== DV_ELSEIF_VAL_12
local x, y = tonumber('3'), nil
if x == 0 then y = 0
elseif x == 1 then y = x and 1 or -1
elseif x == 2 then y = x and 2 or -2
elseif x == 3 then y = x and 3 or -3
elseif x == 4 then y = x and 4 or -4
elseif x == 5 then y = x and 5 or -5
elseif x == 6 then y = x and 6 or -6
elseif x == 7 then y = x and 7 or -7
elseif x == 8 then y = x and 8 or -8
elseif x == 9 then y = x and 9 or -9
elseif x == 10 then y = x and 10 or -10
elseif x == 11 then y = x and 11 or -11
end
print(y)

--== DV_IFEXPR_12
local x = tonumber('2')
local y = if x == 0 then 0 else if x == 1 then 7 else if x == 2 then 14 else if x == 3 then 21 else if x == 4 then 28 else if x == 5 then 35 else if x == 6 then 42 else if x == 7 then 49 else if x == 8 then 56 else if x == 9 then 63 else if x == 10 then 70 else if x == 11 then 77 else -1
print(y)

--== DV_NESTED_12
g0 = 0
g1 = 1
g2 = 2
g3 = 3
g4 = 4
g5 = 0
g6 = 1
g7 = 2
g8 = 3
g9 = 4
g10 = 0
g11 = 1
local function f(a, b)
	if a and b then
		return g0 and g1 and g2 and g3 and g4 and g5 and g6 and g7 and g8 and g9 and g10 and g11
	end
	return a or b
end
print(f(1, 2), f(nil, 3))

--== DV_ANDVAL_40
g0 = 0
g1 = 1
g2 = 2
g3 = 3
g4 = 4
g5 = 0
g6 = 1
g7 = 2
g8 = 3
g9 = 4
g10 = 0
g11 = 1
g12 = 2
g13 = 3
g14 = 4
g15 = 0
g16 = 1
g17 = 2
g18 = 3
g19 = 4
g20 = 0
g21 = 1
g22 = 2
g23 = 3
g24 = 4
g25 = 0
g26 = 1
g27 = 2
g28 = 3
g29 = 4
g30 = 0
g31 = 1
g32 = 2
g33 = 3
g34 = 4
g35 = 0
g36 = 1
g37 = 2
g38 = 3
g39 = 4
local x = g0 and g1 and g2 and g3 and g4 and g5 and g6 and g7 and g8 and g9 and g10 and g11 and g12 and g13 and g14 and g15 and g16 and g17 and g18 and g19 and g20 and g21 and g22 and g23 and g24 and g25 and g26 and g27 and g28 and g29 and g30 and g31 and g32 and g33 and g34 and g35 and g36 and g37 and g38 and g39
print(x)

--== DV_ORVAL_40
local t = {}
local x = t[0] or t[1] or t[2] or t[3] or t[4] or t[5] or t[6] or t[7] or t[8] or t[9] or t[10] or t[11] or t[12] or t[13] or t[14] or t[15] or t[16] or t[17] or t[18] or t[19] or t[20] or t[21] or t[22] or t[23] or t[24] or t[25] or t[26] or t[27] or t[28] or t[29] or t[30] or t[31] or t[32] or t[33] or t[34] or t[35] or t[36] or t[37] or t[38] or t[39] or 'none'
print(x)

--== DV_ANDOR_40
g0 = 0
g1 = 1
g2 = 2
g3 = 3
g4 = 4
g5 = 0
g6 = 1
g7 = 2
g8 = 3
g9 = 4
g10 = 0
g11 = 1
g12 = 2
g13 = 3
g14 = 4
g15 = 0
g16 = 1
g17 = 2
g18 = 3
g19 = 4
g20 = 0
g21 = 1
g22 = 2
g23 = 3
g24 = 4
g25 = 0
g26 = 1
g27 = 2
g28 = 3
g29 = 4
g30 = 0
g31 = 1
g32 = 2
g33 = 3
g34 = 4
g35 = 0
g36 = 1
g37 = 2
g38 = 3
g39 = 4
local y = (g0 and g1) or (g1 and g2) or (g2 and g3) or (g3 and g4) or (g4 and g5) or (g5 and g6) or (g6 and g7) or (g7 and g8) or (g8 and g9) or (g9 and g10) or (g10 and g11) or (g11 and g12) or (g12 and g13) or (g13 and g14) or (g14 and g15) or (g15 and g16) or (g16 and g17) or (g17 and g18) or (g18 and g19) or (g19 and g20) or (g20 and g21) or (g21 and g22) or (g22 and g23) or (g23 and g24) or (g24 and g25) or (g25 and g26) or (g26 and g27) or (g27 and g28) or (g28 and g29) or (g29 and g30) or (g30 and g31) or (g31 and g32) or (g32 and g33) or (g33 and g34) or (g34 and g35) or (g35 and g36) or (g36 and g37) or (g37 and g38) or (g38 and g39) or (g39 and g0)
print(y)

--== DV_ANDIF_40
g0 = 0
g1 = 1
g2 = 2
g3 = 3
g4 = 4
g5 = 0
g6 = 1
g7 = 2
g8 = 3
g9 = 4
g10 = 0
g11 = 1
g12 = 2
g13 = 3
g14 = 4
g15 = 0
g16 = 1
g17 = 2
g18 = 3
g19 = 4
g20 = 0
g21 = 1
g22 = 2
g23 = 3
g24 = 4
g25 = 0
g26 = 1
g27 = 2
g28 = 3
g29 = 4
g30 = 0
g31 = 1
g32 = 2
g33 = 3
g34 = 4
g35 = 0
g36 = 1
g37 = 2
g38 = 3
g39 = 4
if g0 and g1 and g2 and g3 and g4 and g5 and g6 and g7 and g8 and g9 and g10 and g11 and g12 and g13 and g14 and g15 and g16 and g17 and g18 and g19 and g20 and g21 and g22 and g23 and g24 and g25 and g26 and g27 and g28 and g29 and g30 and g31 and g32 and g33 and g34 and g35 and g36 and g37 and g38 and g39 then print(1) else print(2) end

--== DV_ELSEIF_40
local x, y = tonumber('5'), 0
if x == 0 then y = -1
elseif x == 1 then y = 3
elseif x == 2 then y = 6
elseif x == 3 then y = 9
elseif x == 4 then y = 12
elseif x == 5 then y = 15
elseif x == 6 then y = 18
elseif x == 7 then y = 21
elseif x == 8 then y = 24
elseif x == 9 then y = 27
elseif x == 10 then y = 30
elseif x == 11 then y = 33
elseif x == 12 then y = 36
elseif x == 13 then y = 39
elseif x == 14 then y = 42
elseif x == 15 then y = 45
elseif x == 16 then y = 48
elseif x == 17 then y = 51
elseif x == 18 then y = 54
elseif x == 19 then y = 57
elseif x == 20 then y = 60
elseif x == 21 then y = 63
elseif x == 22 then y = 66
elseif x == 23 then y = 69
elseif x == 24 then y = 72
elseif x == 25 then y = 75
elseif x == 26 then y = 78
elseif x == 27 then y = 81
elseif x == 28 then y = 84
elseif x == 29 then y = 87
elseif x == 30 then y = 90
elseif x == 31 then y = 93
elseif x == 32 then y = 96
elseif x == 33 then y = 99
elseif x == 34 then y = 102
elseif x == 35 then y = 105
elseif x == 36 then y = 108
elseif x == 37 then y = 111
elseif x == 38 then y = 114
elseif x == 39 then y = 117
end
print(y)

--== DV_ELSEIF_CALL_40
local x = tonumber('7')
if x == 0 then print(0)
elseif x == 1 then print(1)
elseif x == 2 then print(2)
elseif x == 3 then print(3)
elseif x == 4 then print(4)
elseif x == 5 then print(5)
elseif x == 6 then print(6)
elseif x == 7 then print(7)
elseif x == 8 then print(8)
elseif x == 9 then print(9)
elseif x == 10 then print(10)
elseif x == 11 then print(11)
elseif x == 12 then print(12)
elseif x == 13 then print(13)
elseif x == 14 then print(14)
elseif x == 15 then print(15)
elseif x == 16 then print(16)
elseif x == 17 then print(17)
elseif x == 18 then print(18)
elseif x == 19 then print(19)
elseif x == 20 then print(20)
elseif x == 21 then print(21)
elseif x == 22 then print(22)
elseif x == 23 then print(23)
elseif x == 24 then print(24)
elseif x == 25 then print(25)
elseif x == 26 then print(26)
elseif x == 27 then print(27)
elseif x == 28 then print(28)
elseif x == 29 then print(29)
elseif x == 30 then print(30)
elseif x == 31 then print(31)
elseif x == 32 then print(32)
elseif x == 33 then print(33)
elseif x == 34 then print(34)
elseif x == 35 then print(35)
elseif x == 36 then print(36)
elseif x == 37 then print(37)
elseif x == 38 then print(38)
elseif x == 39 then print(39)
else print('other') end

--== DV_ELSEIF_VAL_40
local x, y = tonumber('3'), nil
if x == 0 then y = 0
elseif x == 1 then y = x and 1 or -1
elseif x == 2 then y = x and 2 or -2
elseif x == 3 then y = x and 3 or -3
elseif x == 4 then y = x and 4 or -4
elseif x == 5 then y = x and 5 or -5
elseif x == 6 then y = x and 6 or -6
elseif x == 7 then y = x and 7 or -7
elseif x == 8 then y = x and 8 or -8
elseif x == 9 then y = x and 9 or -9
elseif x == 10 then y = x and 10 or -10
elseif x == 11 then y = x and 11 or -11
elseif x == 12 then y = x and 12 or -12
elseif x == 13 then y = x and 13 or -13
elseif x == 14 then y = x and 14 or -14
elseif x == 15 then y = x and 15 or -15
elseif x == 16 then y = x and 16 or -16
elseif x == 17 then y = x and 17 or -17
elseif x == 18 then y = x and 18 or -18
elseif x == 19 then y = x and 19 or -19
elseif x == 20 then y = x and 20 or -20
elseif x == 21 then y = x and 21 or -21
elseif x == 22 then y = x and 22 or -22
elseif x == 23 then y = x and 23 or -23
elseif x == 24 then y = x and 24 or -24
elseif x == 25 then y = x and 25 or -25
elseif x == 26 then y = x and 26 or -26
elseif x == 27 then y = x and 27 or -27
elseif x == 28 then y = x and 28 or -28
elseif x == 29 then y = x and 29 or -29
elseif x == 30 then y = x and 30 or -30
elseif x == 31 then y = x and 31 or -31
elseif x == 32 then y = x and 32 or -32
elseif x == 33 then y = x and 33 or -33
elseif x == 34 then y = x and 34 or -34
elseif x == 35 then y = x and 35 or -35
elseif x == 36 then y = x and 36 or -36
elseif x == 37 then y = x and 37 or -37
elseif x == 38 then y = x and 38 or -38
elseif x == 39 then y = x and 39 or -39
end
print(y)

--== DV_IFEXPR_40
local x = tonumber('2')
local y = if x == 0 then 0 else if x == 1 then 7 else if x == 2 then 14 else if x == 3 then 21 else if x == 4 then 28 else if x == 5 then 35 else if x == 6 then 42 else if x == 7 then 49 else if x == 8 then 56 else if x == 9 then 63 else if x == 10 then 70 else if x == 11 then 77 else if x == 12 then 84 else if x == 13 then 91 else if x == 14 then 98 else if x == 15 then 105 else if x == 16 then 112 else if x == 17 then 119 else if x == 18 then 126 else if x == 19 then 133 else if x == 20 then 140 else if x == 21 then 147 else if x == 22 then 154 else if x == 23 then 161 else if x == 24 then 168 else if x == 25 then 175 else if x == 26 then 182 else if x == 27 then 189 else if x == 28 then 196 else if x == 29 then 203 else if x == 30 then 210 else if x == 31 then 217 else if x == 32 then 224 else if x == 33 then 231 else if x == 34 then 238 else if x == 35 then 245 else if x == 36 then 252 else if x == 37 then 259 else if x == 38 then 266 else if x == 39 then 273 else -1
print(y)

--== DV_NESTED_40
g0 = 0
g1 = 1
g2 = 2
g3 = 3
g4 = 4
g5 = 0
g6 = 1
g7 = 2
g8 = 3
g9 = 4
g10 = 0
g11 = 1
g12 = 2
g13 = 3
g14 = 4
g15 = 0
g16 = 1
g17 = 2
g18 = 3
g19 = 4
g20 = 0
g21 = 1
g22 = 2
g23 = 3
g24 = 4
g25 = 0
g26 = 1
g27 = 2
g28 = 3
g29 = 4
g30 = 0
g31 = 1
g32 = 2
g33 = 3
g34 = 4
g35 = 0
g36 = 1
g37 = 2
g38 = 3
g39 = 4
local function f(a, b)
	if a and b then
		return g0 and g1 and g2 and g3 and g4 and g5 and g6 and g7 and g8 and g9 and g10 and g11 and g12 and g13 and g14 and g15 and g16 and g17 and g18 and g19 and g20 and g21 and g22 and g23 and g24 and g25 and g26 and g27 and g28 and g29 and g30 and g31 and g32 and g33 and g34 and g35 and g36 and g37 and g38 and g39
	end
	return a or b
end
print(f(1, 2), f(nil, 3))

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

--== DX_R5B_NEW9_one_line_callee_left_inlined_by_BQ4_1_its_parameter_copies_stay_live_255_registers
-- gen_r5b NEW9 (letter pending). CHAIN REGRESSION from #44 deinline2 BQ4.1 a3400f05 (integ k24 4d284a2b and every later chain
-- build: delivered k44 502149c7, chain_d top k69 b27f6417, k69 + DP 71ca08ea); passes integ k23 75b3a3d8 (27/27) and the WIP
-- build under test ab49921a (27/27); stable v16j 9f81ae72, k12 4709b18e and b2e4b910 pass O2g2 (they fail g0/g1 here with
-- "Out of local registers ... exceeded limit 200" = the stable line's known 200-local scope line, not this finding).
-- Verify: `cd tests && PYTHONPATH=$PWD python harness_r3.py ../tasks/gen_r5b/work/chain-k69.luau ../tasks/gen_r5b/out/found.luau
-- normal forced roblox --filter R5B_NEW9`; matrix `sh tasks/gen_r5b/work/p146/run_p146_matrix.sh` -> logs/new9-matrix.txt.
-- Found by: fuzz_r5b.py family press3, seed 146 (job gen_r5b-pr3 part p3wip_0000 showed its pre-existing O0g2 failure; O2g2 fails
-- on k44 / k69 and passes on v16j / WIP); bisect over integ's builds (k16..k23 pass, k24..k69 fail; and k12 / b2e4b910 pass,
-- a3400f05 fails); reduced (work/reduce_regression.py k24 vs k23, O2g2) to 224 lines; this entry is hand-written
-- (work/p146/mk_hand4.py 6 142 99).
-- Original: run declares w (written later), makes 6 calls y_j = g(w, q) of the one-line local function g while Luau's
-- register top is <= 128 (so O2 inlines them), then 142 locals, a 99-operand concatenation and a checksum that reads every
-- local. Prints `145 10863 96 9` / `142 10437 162 16` (tab-separated) at all nine configs.
-- Observed (k24 / k44 / k69, normal + roblox, O2g2; forced passes): recompile "Out of registers when trying to allocate 99
-- registers: exceeded limit 255". k69 prints `local a = w` / `local y1 = (a * 2 + q) % 1009` / `w += 1` / `local a2 = w` / ...
-- (k23 prints `local y1 = g(w, q)`).
-- Root cause (two decisions): (1) BQ4.1's matchInlined (k24) accepts a site only with `lineProven`, a matched line of the
-- callee that is not in diAmbiguousLines; decompileOnce marks every function's linedefined AND last code line ambiguous, so a
-- callee whose whole body is one line (the usual small helper) is never proven and none of its O2-inlined calls is restored
-- (with a two-line body -- control in work/p146/new9_cases.luau -- k24 restores `g(w, q)` and passes). (2) The body is then
-- printed in place, and at g2 the inliner's copy of the written argument w has its own debug local (`a r4 [2,5)`, `a r5
-- [7,10)`: live only during the inlined body; the next local reuses the register). The printer declares it as
-- `local a = w` in the function scope and never ends it at the debug local's endpc, so every such call keeps one more register
-- live to the end of run than the original did. Nothing checks Luau's 255-register budget (ledger AO class), so the
-- concatenation's 99 consecutive registers no longer fit. One extra register per call: k24 fails exactly in the M-wide window
-- of local counts just below the original's own limit (work/p146/mk_hand4.py scan: M = 1 -> N 151; 2 -> 149-150; 3 -> 147-149;
-- 4 -> 145-148; 6 -> 141-146; K = 99).
local function g(a, b)
    return (a * 2 + b) % 1009
end
local function run(p, q)
    local w = p
    local y1 = g(w, q)
    w += 1
    local y2 = g(w, q)
    w += 1
    local y3 = g(w, q)
    w += 1
    local y4 = g(w, q)
    w += 1
    local y5 = g(w, q)
    w += 1
    local y6 = g(w, q)
    w += 1
    local x1, x2, x3, x4, x5, x6, x7, x8, x9, x10 = q + 1, q + 2, q + 3, q + 4, q + 5, q + 6, q + 7, q + 8, q + 9, q + 10
    local x11, x12, x13, x14, x15, x16, x17, x18, x19, x20 = q + 11, q + 12, q + 13, q + 14, q + 15, q + 16, q + 17, q + 18, q + 19, q + 20
    local x21, x22, x23, x24, x25, x26, x27, x28, x29, x30 = q + 21, q + 22, q + 23, q + 24, q + 25, q + 26, q + 27, q + 28, q + 29, q + 30
    local x31, x32, x33, x34, x35, x36, x37, x38, x39, x40 = q + 31, q + 32, q + 33, q + 34, q + 35, q + 36, q + 37, q + 38, q + 39, q + 40
    local x41, x42, x43, x44, x45, x46, x47, x48, x49, x50 = q + 41, q + 42, q + 43, q + 44, q + 45, q + 46, q + 47, q + 48, q + 49, q + 50
    local x51, x52, x53, x54, x55, x56, x57, x58, x59, x60 = q + 51, q + 52, q + 53, q + 54, q + 55, q + 56, q + 57, q + 58, q + 59, q + 60
    local x61, x62, x63, x64, x65, x66, x67, x68, x69, x70 = q + 61, q + 62, q + 63, q + 64, q + 65, q + 66, q + 67, q + 68, q + 69, q + 70
    local x71, x72, x73, x74, x75, x76, x77, x78, x79, x80 = q + 71, q + 72, q + 73, q + 74, q + 75, q + 76, q + 77, q + 78, q + 79, q + 80
    local x81, x82, x83, x84, x85, x86, x87, x88, x89, x90 = q + 81, q + 82, q + 83, q + 84, q + 85, q + 86, q + 87, q + 88, q + 89, q + 90
    local x91, x92, x93, x94, x95, x96, x97, x98, x99, x100 = q + 91, q + 92, q + 93, q + 94, q + 95, q + 96, q + 97, q + 98, q + 99, q + 100
    local x101, x102, x103, x104, x105, x106, x107, x108, x109, x110 = q + 101, q + 102, q + 103, q + 104, q + 105, q + 106, q + 107, q + 108, q + 109, q + 110
    local x111, x112, x113, x114, x115, x116, x117, x118, x119, x120 = q + 111, q + 112, q + 113, q + 114, q + 115, q + 116, q + 117, q + 118, q + 119, q + 120
    local x121, x122, x123, x124, x125, x126, x127, x128, x129, x130 = q + 121, q + 122, q + 123, q + 124, q + 125, q + 126, q + 127, q + 128, q + 129, q + 130
    local x131, x132, x133, x134, x135, x136, x137, x138, x139, x140 = q + 131, q + 132, q + 133, q + 134, q + 135, q + 136, q + 137, q + 138, q + 139, q + 140
    local x141, x142 = q + 141, q + 142
    local s = x1 .. "," .. x2 .. "," .. x3 .. "," .. x4 .. "," .. x5 .. "," .. x6 .. "," .. x7 .. "," .. x8 .. "," .. x9 .. "," .. x10 .. "," .. x11 .. "," .. x12 .. "," .. x13 .. "," .. x14 .. "," .. x15 .. "," .. x16 .. "," .. x17 .. "," .. x18 .. "," .. x19 .. "," .. x20 .. "," .. x21 .. "," .. x22 .. "," .. x23 .. "," .. x24 .. "," .. x25 .. "," .. x26 .. "," .. x27 .. "," .. x28 .. "," .. x29 .. "," .. x30 .. "," .. x31 .. "," .. x32 .. "," .. x33 .. "," .. x34 .. "," .. x35 .. "," .. x36 .. "," .. x37 .. "," .. x38 .. "," .. x39 .. "," .. x40 .. "," .. x41 .. "," .. x42 .. "," .. x43 .. "," .. x44 .. "," .. x45 .. "," .. x46 .. "," .. x47 .. "," .. x48 .. "," .. x49 .. "," .. x50
    local t = 0
    t += x1 + x2 + x3 + x4 + x5 + x6 + x7 + x8 + x9 + x10 + x11 + x12 + x13 + x14 + x15 + x16 + x17 + x18 + x19 + x20
    t += x21 + x22 + x23 + x24 + x25 + x26 + x27 + x28 + x29 + x30 + x31 + x32 + x33 + x34 + x35 + x36 + x37 + x38 + x39 + x40
    t += x41 + x42 + x43 + x44 + x45 + x46 + x47 + x48 + x49 + x50 + x51 + x52 + x53 + x54 + x55 + x56 + x57 + x58 + x59 + x60
    t += x61 + x62 + x63 + x64 + x65 + x66 + x67 + x68 + x69 + x70 + x71 + x72 + x73 + x74 + x75 + x76 + x77 + x78 + x79 + x80
    t += x81 + x82 + x83 + x84 + x85 + x86 + x87 + x88 + x89 + x90 + x91 + x92 + x93 + x94 + x95 + x96 + x97 + x98 + x99 + x100
    t += x101 + x102 + x103 + x104 + x105 + x106 + x107 + x108 + x109 + x110 + x111 + x112 + x113 + x114 + x115 + x116 + x117 + x118 + x119 + x120
    t += x121 + x122 + x123 + x124 + x125 + x126 + x127 + x128 + x129 + x130 + x131 + x132 + x133 + x134 + x135 + x136 + x137 + x138 + x139 + x140
    t += x141 + x142
    return #s, t, y1 + y2 + y3 + y4 + y5 + y6, w
end
print(run(3, 5))
print(run(10, 2))

--== DY_R4A_NEW25_capturedVal_set_in_copied_merge_tail_turns_sibling_writes_into_new_locals
-- hunt_r4a instance #11 (2026-11-05), from metamorphic mutant R086_RR1_17_..._F__esc (job hr4a_mut69: gen_r5b exprs seed 3934
-- = regress R086 RR1_17 with an escaping capture of F's parameters; the unmutated case passes 9/9), reduced by reduce3 +
-- hand (probe14/esc_D0.luau). WRONG VALUE, normal + roblox O2g0 / O2g1 / O2g2 (forced passes), PRE-EXISTING on EVERY build:
-- stable v16j 9f81ae72, k5 e4a24fcc, WIP ab49921a, integ k28 3f0e8871, chain_d k61 728cc49d, k69 b27f6417, k70 9e38e49d,
-- fix_scopes k69_dp 71ca08ea, fix_gij exp_bb2 f721fd2c.
-- expected (every config): `` / `` / `g1=9 g1=9`; printed program at O2: `g1=nil g1=nil`.
-- At O2 log / F / R / M1 are inlined into run. Bytecode (O2g0, run): R2 = the and/or value, written on three paths
-- (pc 8 `t.x`, pc 11 `9`, pc 15 M1's inlined `2`), read by the inlined log at pc 22-23, then REUSED for the inlined F's
-- parameter v (pc 32 = R(..)'s result) which F's closure captures BY VALUE (pc 40). The structurer copies the merge tail
-- (pc 16-42) into the `if v1 then` branch of the first path (JUMPIF R2 -> 16) and prints the rest after the if.
-- Printed (k69 O2g0): `local v1; if a < b then if b < t.y then v1 = t.x; if v1 then <copied tail: log(v1); v1 = R(..);
-- closure captures v1; return> end end; local v2 = 9 else local v2 = t[1]; local v3 = 2 end; log(v1) ..` -> the writes of
-- the two other paths become block-local `local`s and the log after the if reads v1 = nil.
-- ROOT CAUSE: Printer:capNames (k69 L11131-11146; v16j L7538) sets var.capturedVal = true PERMANENTLY, in PRINT order, when a
-- closure captures the variable by value ("a later write is a new local"); FuncCtx:activeVar (k69 L9838) / Printer:assign
-- (L13467: `if var and var.capturedVal then var = nil`) then refuse every later-PRINTED write -- including writes in
-- SIBLING branches that execution can never reach after the capture (here the capture is in a copied merge tail ending in
-- `return`). The printer already undoes the analogous per-branch state for closes (Printer:stmt `if`: fix_close's
-- closeLog / undoBranch, ledger AX); capturedVal has no such undo (cf. AH: read1's splitStaysInBlock for the g2 dead flag).
-- TRIAGE (not a fix): dbg/triage_k69_capval_62d66380.luau = k69 + capturedVal logged in capNames and undone per if-branch,
-- re-applied after the if only for branches that can reach later code (normal / break / continue): this case 27/27.
local ESC = {}
local events = {}
local function log(tag, v)
	events[#events + 1] = tag .. "=" .. tostring(v)
end
local function F(tag, v)
	ESC[#ESC + 1] = function() return tag, v end
end
local function R(tag, ...)
end
local t = {x = 1, y = 2, 5, 6, 7}
local function M1(v)
	return 2
end
local function run(p1, p2)
	log("g1", (p2 > p1) and (p2 < t.y and t.x or 9) or M1(t[1]))
	F("f1", R("r1", 1))
end
print(run(4, 7))
print(run(1, 2))
print(table.concat(events, " "))

--== DZ_HF_N1_recursion_refused_call_reinlined
-- rev_fix_p hunt (lead 2026-11-05 02:4x) NEW N1 "recursion-refused call re-inlined" (CA family, new mechanism: Luau's
-- no-recursive-inlining rule, not cost drift). Config: normal + roblox O2g0 / O2g1 / O2g2 (forced passes: registers are written).
-- expected `false	true`, actual `false	false` on stable v16j 9f81ae72, WIP ab49921a, integ k71 49019597 (and k71 + DL2).
-- Root cause: at O2 Luau inlines the single-result call `f(1)` one level; inside that copy the recursive call `f(0)` stays a real
-- CALL (Luau refuses to inline f inside its own inline frame). The decompiler prints the copy in main (`local r1 = f(0)`) and f
-- as `local function f` (Printer:assign new-local closure path; CP's namedDef keeps the named form): at the O2 recompile that call
-- site is no longer inside an inline frame of f, so Luau inlines it -> debug.info(1, "f") runs in main. Fuzz witnesses (fuzz_dlr,
-- work/dl/tools): seeds 30041 / 30202 / 30225 / 30347 O2g0 and 30076 O2g1 (pass on WIP only by accident: WIP merges the closure
-- into an older live variable, `function v2(...)`, which is written and never inlined).
local function f(n)
	if n > 0 then
		return f(n - 1)
	end
	return debug.info(1, "f")
end
local r0 = f(0)
local r1 = f(1)
print(r0 == f, r1 == f)

--== DZ_HF_N1b_recursion_refused_call_reinlined_arity
-- N1 observed through debug.info(1, "a") only (no identity, no names). Normal + roblox O2g0-g2; expected `1	10`, actual `1	1` on
-- v16j, WIP, k71. Same root cause as HF_N1.
local function f(n)
	if n > 0 then
		return f(n - 1)
	end
	local a, va = debug.info(1, "a")
	return a * 10 + (va and 1 or 0)
end
local x0 = f(0)
local x1 = f(1)
print(x0, x1)

--== RD1_RD2_r15_shadow_numbered
-- readability case (no behaviour bug: the probe passes all configs; judge the printed code).
-- RD1: source `do ... end` scopes are not recovered (the two `do` blocks are flattened into one scope);
-- RD2: numbered copies of source names (`acc2` inside sum although the outer acc is unused there; `ok2, err2`).
-- Look at O0g2 / O1g2 / O2g2.
-- Source: gen_r4b REPORT section 6 (AG/gen_r4b/REPORT.md) probe rd/p5/r15_shadow_numbered.luau (shipped as extra/gen_r4b_rd/p5/r15_shadow_numbered.luau).
-- Readability backlog.
local acc = 0
for i = 1, 3 do
	acc += i
end
local function sum(list)
	local acc = 0
	for i, v in ipairs(list) do
		acc += i * v
	end
	return acc
end
do
	local ok, err = pcall(sum, {1, 2})
	print(ok, err)
end
do
	local ok, err = pcall(sum, {3})
	print(ok, err)
end
print(acc)

--== RD2_RD1_RD2_r15_shadow_numbered
-- readability case (no behaviour bug: the probe passes all configs; judge the printed code).
-- RD1: source `do ... end` scopes are not recovered (the two `do` blocks are flattened into one scope);
-- RD2: numbered copies of source names (`acc2` inside sum although the outer acc is unused there; `ok2, err2`).
-- Look at O0g2 / O1g2 / O2g2.
-- Source: gen_r4b REPORT section 6 (AG/gen_r4b/REPORT.md) probe rd/p5/r15_shadow_numbered.luau (shipped as extra/gen_r4b_rd/p5/r15_shadow_numbered.luau).
-- Readability backlog.
local acc = 0
for i = 1, 3 do
	acc += i
end
local function sum(list)
	local acc = 0
	for i, v in ipairs(list) do
		acc += i * v
	end
	return acc
end
do
	local ok, err = pcall(sum, {1, 2})
	print(ok, err)
end
do
	local ok, err = pcall(sum, {3})
	print(ok, err)
end
print(acc)

--== RD8_r13_alias
-- readability case (no behaviour bug: the probe passes all configs; judge the printed code).
-- RD8: the alias local `local k = factor` vanishes at O1+ (`out[i] = v * factor`); O0g2 keeps it.
-- Source: gen_r4b REPORT section 6 (AG/gen_r4b/REPORT.md) probe rd/p5/r13_alias.luau (shipped as extra/gen_r4b_rd/p5/r13_alias.luau).
-- Readability backlog.
local function scale(values, factor)
	local k = factor
	local out = {}
	for i, v in ipairs(values) do
		out[i] = v * k
	end
	return out
end
print(table.concat(scale({1, 2, 3}, 10), ","))

--== RD9_c8_return_closure
-- readability case (no behaviour bug: the probe passes all configs; judge the printed code).
-- RD9: a returned closure that captures a local by reference becomes `local function fn1(n) ... end return fn1`
-- (O0g2 = O1g2; the CLOSEUPVALS between NEWCLOSURE and RETURN materializes the closure).
-- Source: gen_r4b REPORT section 6 (AG/gen_r4b/REPORT.md) probe rd/p4/c8_return_closure.luau (shipped as extra/gen_r4b_rd/p4/c8_return_closure.luau).
-- Readability backlog.
local function memoize(fn)
	local cache = {}
	local hits = 0
	return function(n)
		local v = cache[n]
		if v == nil then
			v = fn(n)
			cache[n] = v
		else
			hits += 1
		end
		return v, hits
	end
end
local sq = memoize(function(x) return x * x end)
print(sq(3), sq(3))

--== RD9_c9_return_closure_noref
-- readability case (no behaviour bug: the probe passes all configs; judge the printed code).
-- RD9 control: a by-value closure stays `return function(n) ... end`.
-- Source: gen_r4b REPORT section 6 (AG/gen_r4b/REPORT.md) probe rd/p4/c9_return_closure_noref.luau (shipped as extra/gen_r4b_rd/p4/c9_return_closure_noref.luau).
-- Readability backlog.
local function adder(k)
	return function(n)
		return n + k
	end
end
print(adder(2)(3))

--== RD11_r9_inlined_early_return
-- readability case (no behaviour bug: the probe passes all configs; judge the printed code).
-- RD11: O2 inlines `find`; its `return i` inside the loop made the structurer give up and print `check` with the
-- normal-mode state-machine fallback (`_pc` dispatch) at O2g2 (seed-22 class; see also fix_s22, merged k3).
-- Source: gen_r4b REPORT section 6 (AG/gen_r4b/REPORT.md) probe rd/p5/r9_inlined_early_return.luau (shipped as extra/gen_r4b_rd/p5/r9_inlined_early_return.luau).
-- Readability backlog.
local function find(t, x)
	for i, v in ipairs(t) do
		if v == x then
			return i
		end
	end
	return nil
end
local function check(list)
	local a = find(list, 3)
	local b = find(list, 9)
	return a, b
end
print(check({1, 2, 3}))

--== RD13_RD10_RD13_r_underscore
-- readability case (no behaviour bug: the probe passes all configs; judge the printed code).
-- RD10: `local _, n = string.gsub(...)` is printed `local v1, n = ...` (all O at g2);
-- RD13: `x * -10, x // -2` is printed `x * (-10), x // (-2)` at O1/O2 (folded negative constants parenthesized).
-- Source: gen_r4b REPORT section 6 (AG/gen_r4b/REPORT.md) probe rd/r_underscore.luau (shipped as extra/gen_r4b_rd/r_underscore.luau).
-- Readability backlog.
local function countVowels(s)
	local _, n = string.gsub(s, "[aeiou]", "")
	return n
end
local function neg(x)
	return x * -10, x // -2
end
print(countVowels("banana"), neg(3))

--== RD_survey_SV01_swap_indexed_targets
-- survey MULTI_assign_split/lost: Luau's multiple assignment to indexed targets prints as temporaries + stores
-- (k23 at every O: `local v1 = t[j]` / `local v2 = t[i]` / `t[i] = v1` / `t[j] = v2`)
--@ configs: O0g2 O1g2 O2g2
--@ present: t[i], t[j] = t[j], t[i]
--@ absent: local v1 = t[j]
local function rev(t)
	local i, j = 1, #t
	while i < j do
		t[i], t[j] = t[j], t[i]
		i += 1
		j -= 1
	end
	return t
end
print(table.concat(rev({ 1, 2, 3, 4, 5 }), ","))

--== RD_survey_SV02_swap_field_targets
-- survey MULTI_assign_split: k23 prints `local y = p.y` / `local x = p.x` / `p.x = y` / `p.y = x`
--@ configs: O0g2 O1g2 O2g2
--@ present: p.x, p.y = p.y, p.x
--@ absent: local y = p.y
local function swap(p)
	p.x, p.y = p.y, p.x
	return p.x, p.y
end
print(swap({ x = 1, y = 2 }))

--== RD_survey_SV03_multi_assign_locals_without_debug_info
-- survey MULTI_assign_lost: without local debug info (g0) k23 splits `a, b = b, a + b` into `local v1 = arg2` /
-- `arg2 = arg1 + arg2` / `return v1, arg2` (g2 keeps it)
--@ configs: O0g0 O1g0 O2g0
--@ present: arg1, arg2 = arg2, arg1 + arg2
--@ absent: local v1 = arg2
local function f(a, b)
	a, b = b, a + b
	return a, b
end
print(f(1, 2))

--== RD_survey_SV04_insertion_sort_swap_O0
-- survey MULTI_assign_split (fuzz_r4b seed 0/6 shape): at O0 the swap also copies the table into temporaries
-- (`local v1 = stack` / `local v2 = stack` ...)
--@ configs: O0g2
--@ present: stack[hi - 1], stack[hi] = stack[hi], stack[hi - 1]
--@ absent: local v1 = stack
local function isort(stack)
	for i = 2, #stack do
		local hi = i
		while hi > 1 and stack[hi - 1] > stack[hi] do
			stack[hi - 1], stack[hi] = stack[hi], stack[hi - 1]
			hi -= 1
		end
	end
	return table.concat(stack, ",")
end
print(isort({ 5, 2, 4, 1, 3 }))

--== RD_survey_SV05_while_loop_before_shared_return
-- survey LOOP_whiletrue_return / ELSEIF: at O1/O2 k23 copies the shared `return n` into the loop exit and prints
-- `while true do if not (n > 0) or n % 7 == 0 then return n end n -= 1 end` (O0 keeps the source shape)
--@ configs: O0g2 O1g2
--@ present: while n > 0 and n % 7 ~= 0 do
--@ absent: while true do
local function f(key, n)
	if key then
		while n > 0 and n % 7 ~= 0 do
			n -= 1
		end
	else
		n = -n
	end
	return n
end
print(f(true, 20), f(false, 3))

--== RD_survey_SV06_repeat_loop_in_elseif_arm
-- survey LOOP_repeat_as_while / ELSEIF_lost: at O1 the if/elseif/else becomes early returns and the repeat loop
-- `while true do ... if whole < 5 or attempt >= 2 then return whole end end`
--@ configs: O0g2 O1g2
--@ present: until whole < 5 or attempt >= 2
--@ present: elseif string.find(key, ".", 1, true) ~= nil then
--@ absent: while true do
local function f(key, whole)
	if key == "a" then
		whole += 1
	elseif string.find(key, ".", 1, true) ~= nil then
		local attempt = 0
		repeat
			attempt += 1
			whole //= 3
		until whole < 5 or attempt >= 2
	else
		whole -= 1
	end
	return whole
end
print(f("a", 100), f("x.y", 100), f("b", 100))

--== RD_survey_SV07_repeat_loop_with_captured_locals
-- survey LOOP_repeat_as_while (fuzz_r1 seed 1 shape): a repeat loop whose body locals are captured by closures
-- prints as `while true do ... if g >= 2 or u > 7 then break end end`, even at O0
--@ configs: O0g2 O1g2 O2g2
--@ present: until g >= 2 or u > 7
--@ absent: while true do
local F = {}
local g = 0
repeat
	g += 1
	local u = g * 3
	F[#F + 1] = function()
		return u
	end
	local c = #F
	F[#F + 1] = function()
		c += 1
		return c
	end
until g >= 2 or u > 7
print(#F, F[1](), F[2](), F[3](), F[4]())

--== RD_survey_SV08_elseif_chain_with_returning_arms
-- survey ELSEIF_lost: arms that end in `return` lose their `elseif` (k23 prints separate `if ... end` blocks, even at
-- O0)
--@ configs: O0g2 O1g2
--@ present: elseif t == "string" then
--@ present: elseif t == "table" then
local function kind(v)
	local t = type(v)
	if t == "number" then
		if v ~= v then
			return "nan"
		end
		return "n" .. v
	elseif t == "string" then
		return "s:" .. v
	elseif t == "table" then
		return "t" .. #v
	end
	return t
end
print(kind(1), kind("x"), kind({ 1 }), kind(true), kind(0 / 0))

--== RD_survey_SV09_returned_closure_stays_anonymous
-- survey FN_names: a returned anonymous closure that captures by reference prints as `local function fn1(n) ...
-- end return fn1`
--@ configs: O0g2 O1g2 O2g2 O1g1
--@ present: return function(n)
--@ absent: local function fn1
local function memoize(fn)
	local cache = {}
	local hits = 0
	return function(n)
		local v = cache[n]
		if v ~= nil then
			hits += 1
			return v, hits
		end
		v = fn(n)
		cache[n] = v
		return v, hits
	end
end
local sq = memoize(function(n)
	return n * n
end)
print(sq(3), sq(3), sq(4))

--== RD_survey_SV10_empty_if_from_folded_and_or
-- survey EMPTY_if_pure: Luau O1 folds `picked and false or true` to a test of `picked` with both outcomes true;
-- k23 prints `if picked then end` (O0 prints `not picked or true`)
--@ configs: O1g2 O2g2
--@ absent: if picked then
local function g(x)
	local picked = x > 1
	local choice = picked and false or true
	return choice, picked
end
print(g(2), g(0))

--== RD_survey_SV11_compound_assignment_rhs_not_parenthesized
-- survey PAREN_compound: k23 prints `value += (step or 1)`, `total += (a + (b or 0))`
--@ present: value += step or 1
--@ absent: += (
local function bump(value, step, a, b)
	value += step or 1
	local total = 0
	total += a + (b or 0)
	return value, total
end
print(bump(1, nil, 2, nil), bump(1, 5, 2, 3))

--== RD_survey_SV12_interpolated_string_tail_argument
-- survey PAREN_simple: an interpolated string as the last argument keeps the single-result parentheses of the
-- string.format call it compiles to (`log("x", (`...`))`), although the interpolated form always truncates
--@ present: print("id", `n={n}`)
--@ absent: (`n=
local function show(n)
	print("id", `n={n}`)
end
show(3)

--== RD_survey_SV13_forward_declared_local_without_nil
-- survey LOCAL_nil_init: `local fib` prints as `local fib = nil`
--@ configs: O0g2 O1g2
--@ absent: local fib = nil
local fib
fib = function(n)
	if n < 2 then
		return n
	end
	return fib(n - 1) + fib(n - 2)
end
print(fib(10))

--== RD_survey_SV14_nested_function_reuses_loop_name
-- survey NAME_numbered: a nested function's loop variable shadowing an enclosing `i` prints as `i2`, although the
-- nested function never reads the outer `i`
--@ configs: O0g2 O1g2
--@ present: for i = 1, 3 do
--@ absent: i2
for i = 1, 2 do
	local f = function()
		local acc = 0
		for i = 1, 3 do
			acc += i
		end
		return acc
	end
	print(i, f())
end

--== RD_survey_SV15_compound_assignment_on_upvalue_field_O0
-- survey COMPOUND_temp (fuzz_r4b seed 15): at O0 a compound field assignment through an UPVALUE table copies the
-- table into a register; k23 prints `local v1 = self` / `v1.status ..= self.name`
--@ configs: O0g2 O0g1
--@ present: .status ..= 
--@ absent: local v1 = self
--@ absent: v1.status ..=
local Obj = {}
Obj.__index = Obj
function Obj:mark()
	local ok = pcall(function()
		self.status ..= self.name
		self.status = self.status:sub(1, 40)
	end)
	return ok, self.status
end
print(setmetatable({ status = "s:", name = "n" }, Obj):mark())

--== RD_survey_SV16_unused_constructor_local_in_branch
-- survey NAME_lost_g2 (fuzz_r4b seed 1: `local labels = {...}` printed `v1 = {...}`, stored into the register of the
-- branch condition's operand `1000 * guard`, now an unrelated variable); read1's RDB1 candidate restores ctor names
--@ configs: O0g2 O1g2
--@ present: local labels = {"a", "b"}
local function bumpLog(s, n)
	return n
end
local function f(guard)
	if guard == 0 then
		print("zero")
	elseif 1000 * guard >= bumpLog("boss", 8) - guard then
		local labels = { "a", "b" }
	else
		local rounds = 0
		repeat
			rounds += 1
		until rounds >= 2
	end
	return guard
end
print(f(1), f(-1), f(0))

--== RD_survey_SV17_unused_local_function_is_printed
-- survey UNUSED_local_function: a local function that is never called is in the bytecode (its function body is a
-- prototype of the chunk) but k23 drops it from the output entirely (r4b: 311 of 315 such functions in 144 of 151
-- programs; suite 44 of 44), leaving `local SEED = 1` without any use
--@ configs: O0g2 O1g2 O2g2
--@ present: local function rand(n)
--@ present: SEED = (SEED * 7 + 3) % 100
local SEED = 1
local function rand(n)
	SEED = (SEED * 7 + 3) % 100
	return SEED % n + 1
end
local function used(x)
	return x * 2
end
print(used(4))

--== RD_survey_SV18_return_call_with_closure_capturing_by_reference
-- survey MULTRET_emu: returning a call while a local is captured by reference makes Luau emit CLOSEUPVALS before
-- RETURN; k23 prints `local v1 = table.pack(run(function() ... end))` / `return table.unpack(v1, 1, v1.n)`
--@ configs: O0g2 O1g2 O2g2
--@ present: return run(function()
--@ absent: table.pack
local function run(g)
	return g() + g(), "two"
end
local function mk()
	local hits = 0
	return run(function()
		hits += 1
		return hits
	end)
end
print(mk())

--== RD_survey_SV19_if_expression_keeps_condition
-- survey IFEXPR_swapped: `if id ~= nil then A else B` prints as `if id == nil then B else A`
--@ configs: O0g2 O1g2
--@ present: if id ~= nil then "T<" .. tostring(id) .. ">" else "T"
local function tag(id)
	return if id ~= nil then "T<" .. tostring(id) .. ">" else "T"
end
print(tag(5), tag(nil))

