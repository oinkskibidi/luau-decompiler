--== AO_S384_LOCAL_LIMIT
-- Reduced fuzz_r5 seed 384. All 194 items are live through the call, alongside
-- c and getc. Spilling print and its arguments exceeded 200 locals at O2.
-- The original errors before entering the closure; recompilation is the oracle.
local mine = setmetatable({}, {__index = base})
local function f(x)
    return x
end
local function g(p, q)
end
local function choose(value, ...)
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
        local c = 5
        c -= x
        local function getc()
            return c
        end
        print(math.abs(-7), math.floor(g(1.5, 2)), string.len("abc"), getc(), type(c), math.abs(c), type(f(2)), math.max(c, f(4)), math.abs(f(-3)), math.abs(x))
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
        print(item193, item194)
    end
end
local f2 = make(4)
print(g1(), f2()())

--== AO_S384_EXECUTE
-- Parameters keep O2 from inlining f while still recognizing its single result.
-- Observe the callee, argument effects, adjusted inner results and open tail.
local function sink(...)
    print(select("#", ...), ...)
end
local function callee()
    print("callee")
    return sink
end
local function g(p, q)
    print("g", p, q)
    return p + q, 99
end
local function f(n)
    print("f", n)
    return n
end
local function tail()
    print("tail")
    return 8, nil, 9
end
local function run(x,
    a1,a2,a3,a4,a5,a6,a7,a8,a9,a10,a11,a12,a13,a14,a15,a16,
    b1,b2,b3,b4,b5,b6,b7,b8,b9,b10,b11,b12,b13,b14,b15,b16,
    d1,d2,d3,d4,d5,d6,d7,d8,d9,d10,d11,d12,d13,d14,d15,d16,
    e1,e2,e3,e4,e5,e6,e7,e8,e9,e10,e11,e12,e13,e14,e15,e16,
    h1,h2,h3,h4,h5,h6,h7,h8,h9,h10,h11,h12,h13,h14,h15,h16,
    i1,i2,i3,i4,i5,i6,i7,i8,i9,i10,i11,i12,i13,i14,i15,i16,
    j1,j2,j3,j4,j5,j6,j7,j8,j9,j10,j11,j12,j13,j14,j15,j16,
    k1,k2,k3,k4,k5,k6,k7,k8,k9,k10,k11,k12,k13,k14,k15,k16)
    local c = 5
    c -= x
    local function getc() print("getc", c) return c end
    callee()(math.floor(g(1.5, 2)), getc(), type(f(2)), math.max(c, f(4)), math.abs(f(-3)), tail())
end
run(4)

--== AO_S384_DIRECT_WRITER
-- O0 snapshots c before f; FASTCALL2 reads the new c. Keep the O2 snapshot
-- after f even when recompiling the printed program at O0.
local function run(x, ...)
    local c = 5
    c -= x
    local function f(n, ...)
        c += 10
        print("write", c)
        return n, 99
    end
    print(math.max(c, (f(4))), c)
end
run(4)

--== AO_S384_NESTED_WRITER
-- f forwards the cell through CAPTURE UPVAL. Only the nested closure writes.
local function run(x, ...)
    local c = 5
    c -= x
    local function f(n, ...)
        local function bump(...)
            c += 10
            print("nested", c)
        end
        bump()
        return n, 99
    end
    print(math.max(c, (f(4))), c)
end
run(4)

--== AO_S384_OTHER_CELL
-- A writer of another cell must not cause the read-only copy of c to spill.
local function run(x, ...)
    local c, other = 5, 0
    c -= x
    local function getc(...) return c end
    local function f(n, ...)
        other += 10
        print("other", other)
        return n, 99
    end
    print(getc(), math.max(c, (f(4))), other)
end
run(4)
