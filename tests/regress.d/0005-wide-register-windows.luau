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

--== AO_wide_later_use
-- The stores produce short-lived RHS temporaries. The earlier binding that
-- looks dead at the wide call must remain visible to the following print.
function read(n) return n end
local function run(a1,a2,a3,a4,a5,a6,a7,a8,a9,a10,a11,a12,a13,a14,a15,a16,a17,a18,a19,a20,
    b1,b2,b3,b4,b5,b6,b7,b8,b9,b10,b11,b12,b13,b14,b15,b16,b17,b18,b19,b20,
    c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16,c17,c18,c19,c20,
    d1,d2,d3,d4,d5,d6,d7,d8,d9,d10,d11,d12,d13,d14,d15,d16,d17,d18,d19,d20,
    e1,e2,e3,e4,e5,e6,e7,e8,e9,e10,e11,e12,e13,e14,e15,e16,e17,e18,e19,e20,
    f1,f2,f3,f4,f5,f6,f7,f8,f9,f10,f11,f12,f13,f14,f15,f16,f17,f18,f19,f20)
    local keep = read(a1)
    local t = {}
    t.a,t.b,t.c,t.d,t.e,t.f,t.g,t.h,t.i,t.j,t.k,t.l =
        read(1),read(2),read(3),read(4),read(5),read(6),read(7),read(8),read(9),read(10),read(11),read(12)
    print(t.a, t.l, 1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,
        21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,
        41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,
        61,62,63,64,65,66,67,68,69,70,71,72,73,74,75,76,77,78,79,80,
        81,82,83,84,85,86,87,88,89,90,91,92,93,94,95,96,97,98,99,100,
        101,102,103,104,105,106,107,108,109,110,111,112,113,114,115,116,117,118,119,120,121,122,123,124)
    print(keep)
end
run(42)

--== AO_wide_escaping_closure
-- The closure escapes the short-lived group, but its captured binding
-- only needs to be visible where the function is defined.
function read(n) return n end
local function run(a1,a2,a3,a4,a5,a6,a7,a8,a9,a10,a11,a12,a13,a14,a15,a16,a17,a18,a19,a20,
    b1,b2,b3,b4,b5,b6,b7,b8,b9,b10,b11,b12,b13,b14,b15,b16,b17,b18,b19,b20,
    c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16,c17,c18,c19,c20,
    d1,d2,d3,d4,d5,d6,d7,d8,d9,d10,d11,d12,d13,d14,d15,d16,d17,d18,d19,d20,
    e1,e2,e3,e4,e5,e6,e7,e8,e9,e10,e11,e12,e13,e14,e15,e16,e17,e18,e19,e20,
    f1,f2,f3,f4,f5,f6,f7,f8,f9,f10,f11,f12,f13,f14,f15,f16,f17,f18,f19,f20)
    local saved
    do
        local t = {}
        t.a,t.b,t.c,t.d,t.e,t.f,t.g,t.h,t.i,t.j,t.k,t.l =
            read(1),read(2),read(3),read(4),read(5),read(6),read(7),read(8),read(9),read(10),read(11),read(12)
        saved = function() return t.a + t.l + a1 end
    end
    print(1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,
        21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,
        41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,
        61,62,63,64,65,66,67,68,69,70,71,72,73,74,75,76,77,78,79,80,
        81,82,83,84,85,86,87,88,89,90,91,92,93,94,95,96,97,98,99,100,
        101,102,103,104,105,106,107,108,109,110,111,112,113,114,115,116,117,118,119,120,121,122,123,124,125,126)
    print(saved())
end
run(42)

--== AO_wide_repeat_condition
-- The until condition is printed after the body, but still reads its local.
function read(n) return n end
local function run(a1,a2,a3,a4,a5,a6,a7,a8,a9,a10,a11,a12,a13,a14,a15,a16,a17,a18,a19,a20,
    b1,b2,b3,b4,b5,b6,b7,b8,b9,b10,b11,b12,b13,b14,b15,b16,b17,b18,b19,b20,
    c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16,c17,c18,c19,c20,
    d1,d2,d3,d4,d5,d6,d7,d8,d9,d10,d11,d12,d13,d14,d15,d16,d17,d18,d19,d20,
    e1,e2,e3,e4,e5,e6,e7,e8,e9,e10,e11,e12,e13,e14,e15,e16,e17,e18,e19,e20,
    f1,f2,f3,f4,f5,f6,f7,f8,f9,f10,f11,f12,f13,f14,f15,f16,f17,f18,f19,f20)
    repeat
        local stop = read(a1)
        local t = {}
        t.a,t.b,t.c,t.d,t.e,t.f,t.g,t.h,t.i,t.j,t.k,t.l =
            read(1),read(2),read(3),read(4),read(5),read(6),read(7),read(8),read(9),read(10),read(11),read(12)
        print(t.a, t.l, 1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,
            21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,
            41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,
            61,62,63,64,65,66,67,68,69,70,71,72,73,74,75,76,77,78,79,80,
            81,82,83,84,85,86,87,88,89,90,91,92,93,94,95,96,97,98,99,100,
            101,102,103,104,105,106,107,108,109,110,111,112,113,114,115,116,117,118,119,120,121,122,123,124)
        a1 -= 1
    until stop == 1 or a1 < 0
    print(a1)
end
run(2)
