--== RU1P_01
-- U1e: retain unused function declarations without changing local scope or register pressure.
-- read1 U1b guard (planner hook H1): 60 never-called local functions in a source do-block (printed flattened, U1
-- prints them) before 150 locals used at the end; y1, y8, y15, y22, y29 appear later as FIELDS (t.y1, ...): v13b's
-- token safety net rejected the merged wrap of all 60 (U1 e999d319 at g1/g2: 211 active locals -> `Out of local
-- registers`); H1 wraps the groups between those five. bc92e7e8 prints none of the 60 functions (passes).
local t = {}
do
	local function y1(v) return v + 1 end
	local function y2(v) return v + 2 end
	local function y3(v) return v + 3 end
	local function y4(v) return v + 4 end
	local function y5(v) return v + 5 end
	local function y6(v) return v + 6 end
	local function y7(v) return v + 7 end
	local function y8(v) return v + 8 end
	local function y9(v) return v + 9 end
	local function y10(v) return v + 10 end
	local function y11(v) return v + 11 end
	local function y12(v) return v + 12 end
	local function y13(v) return v + 13 end
	local function y14(v) return v + 14 end
	local function y15(v) return v + 15 end
	local function y16(v) return v + 16 end
	local function y17(v) return v + 17 end
	local function y18(v) return v + 18 end
	local function y19(v) return v + 19 end
	local function y20(v) return v + 20 end
	local function y21(v) return v + 21 end
	local function y22(v) return v + 22 end
	local function y23(v) return v + 23 end
	local function y24(v) return v + 24 end
	local function y25(v) return v + 25 end
	local function y26(v) return v + 26 end
	local function y27(v) return v + 27 end
	local function y28(v) return v + 28 end
	local function y29(v) return v + 29 end
	local function y30(v) return v + 30 end
	local function x1(v) return v * 1 end
	local function x2(v) return v * 2 end
	local function x3(v) return v * 3 end
	local function x4(v) return v * 4 end
	local function x5(v) return v * 5 end
	local function x6(v) return v * 6 end
	local function x7(v) return v * 7 end
	local function x8(v) return v * 8 end
	local function x9(v) return v * 9 end
	local function x10(v) return v * 10 end
	local function x11(v) return v * 11 end
	local function x12(v) return v * 12 end
	local function x13(v) return v * 13 end
	local function x14(v) return v * 14 end
	local function x15(v) return v * 15 end
	local function x16(v) return v * 16 end
	local function x17(v) return v * 17 end
	local function x18(v) return v * 18 end
	local function x19(v) return v * 19 end
	local function x20(v) return v * 20 end
	local function x21(v) return v * 21 end
	local function x22(v) return v * 22 end
	local function x23(v) return v * 23 end
	local function x24(v) return v * 24 end
	local function x25(v) return v * 25 end
	local function x26(v) return v * 26 end
	local function x27(v) return v * 27 end
	local function x28(v) return v * 28 end
	local function x29(v) return v * 29 end
	local function x30(v) return v * 30 end
end
local a1 = #t + 1
local a2 = #t + 2
local a3 = #t + 3
local a4 = #t + 4
local a5 = #t + 5
local a6 = #t + 6
local a7 = #t + 7
local a8 = #t + 8
local a9 = #t + 9
local a10 = #t + 10
local a11 = #t + 11
local a12 = #t + 12
local a13 = #t + 13
local a14 = #t + 14
local a15 = #t + 15
local a16 = #t + 16
local a17 = #t + 17
local a18 = #t + 18
local a19 = #t + 19
local a20 = #t + 20
local a21 = #t + 21
local a22 = #t + 22
local a23 = #t + 23
local a24 = #t + 24
local a25 = #t + 25
local a26 = #t + 26
local a27 = #t + 27
local a28 = #t + 28
local a29 = #t + 29
local a30 = #t + 30
local a31 = #t + 31
local a32 = #t + 32
local a33 = #t + 33
local a34 = #t + 34
local a35 = #t + 35
local a36 = #t + 36
local a37 = #t + 37
local a38 = #t + 38
local a39 = #t + 39
local a40 = #t + 40
local a41 = #t + 41
local a42 = #t + 42
local a43 = #t + 43
local a44 = #t + 44
local a45 = #t + 45
local a46 = #t + 46
local a47 = #t + 47
local a48 = #t + 48
local a49 = #t + 49
local a50 = #t + 50
local a51 = #t + 51
local a52 = #t + 52
local a53 = #t + 53
local a54 = #t + 54
local a55 = #t + 55
local a56 = #t + 56
local a57 = #t + 57
local a58 = #t + 58
local a59 = #t + 59
local a60 = #t + 60
local a61 = #t + 61
local a62 = #t + 62
local a63 = #t + 63
local a64 = #t + 64
local a65 = #t + 65
local a66 = #t + 66
local a67 = #t + 67
local a68 = #t + 68
local a69 = #t + 69
local a70 = #t + 70
local a71 = #t + 71
local a72 = #t + 72
local a73 = #t + 73
local a74 = #t + 74
local a75 = #t + 75
local a76 = #t + 76
local a77 = #t + 77
local a78 = #t + 78
local a79 = #t + 79
local a80 = #t + 80
local a81 = #t + 81
local a82 = #t + 82
local a83 = #t + 83
local a84 = #t + 84
local a85 = #t + 85
local a86 = #t + 86
local a87 = #t + 87
local a88 = #t + 88
local a89 = #t + 89
local a90 = #t + 90
local a91 = #t + 91
local a92 = #t + 92
local a93 = #t + 93
local a94 = #t + 94
local a95 = #t + 95
local a96 = #t + 96
local a97 = #t + 97
local a98 = #t + 98
local a99 = #t + 99
local a100 = #t + 100
local a101 = #t + 101
local a102 = #t + 102
local a103 = #t + 103
local a104 = #t + 104
local a105 = #t + 105
local a106 = #t + 106
local a107 = #t + 107
local a108 = #t + 108
local a109 = #t + 109
local a110 = #t + 110
local a111 = #t + 111
local a112 = #t + 112
local a113 = #t + 113
local a114 = #t + 114
local a115 = #t + 115
local a116 = #t + 116
local a117 = #t + 117
local a118 = #t + 118
local a119 = #t + 119
local a120 = #t + 120
local a121 = #t + 121
local a122 = #t + 122
local a123 = #t + 123
local a124 = #t + 124
local a125 = #t + 125
local a126 = #t + 126
local a127 = #t + 127
local a128 = #t + 128
local a129 = #t + 129
local a130 = #t + 130
local a131 = #t + 131
local a132 = #t + 132
local a133 = #t + 133
local a134 = #t + 134
local a135 = #t + 135
local a136 = #t + 136
local a137 = #t + 137
local a138 = #t + 138
local a139 = #t + 139
local a140 = #t + 140
local a141 = #t + 141
local a142 = #t + 142
local a143 = #t + 143
local a144 = #t + 144
local a145 = #t + 145
local a146 = #t + 146
local a147 = #t + 147
local a148 = #t + 148
local a149 = #t + 149
local a150 = #t + 150
t.total = 0
t.total += a1
t.total += a2
t.total += a3
t.total += a4
t.total += a5
t.total += a6
t.total += a7
t.total += a8
t.total += a9
t.total += a10
t.total += a11
t.total += a12
t.total += a13
t.total += a14
t.total += a15
t.total += a16
t.total += a17
t.total += a18
t.total += a19
t.total += a20
t.total += a21
t.total += a22
t.total += a23
t.total += a24
t.total += a25
t.total += a26
t.total += a27
t.total += a28
t.total += a29
t.total += a30
t.total += a31
t.total += a32
t.total += a33
t.total += a34
t.total += a35
t.total += a36
t.total += a37
t.total += a38
t.total += a39
t.total += a40
t.total += a41
t.total += a42
t.total += a43
t.total += a44
t.total += a45
t.total += a46
t.total += a47
t.total += a48
t.total += a49
t.total += a50
t.total += a51
t.total += a52
t.total += a53
t.total += a54
t.total += a55
t.total += a56
t.total += a57
t.total += a58
t.total += a59
t.total += a60
t.total += a61
t.total += a62
t.total += a63
t.total += a64
t.total += a65
t.total += a66
t.total += a67
t.total += a68
t.total += a69
t.total += a70
t.total += a71
t.total += a72
t.total += a73
t.total += a74
t.total += a75
t.total += a76
t.total += a77
t.total += a78
t.total += a79
t.total += a80
t.total += a81
t.total += a82
t.total += a83
t.total += a84
t.total += a85
t.total += a86
t.total += a87
t.total += a88
t.total += a89
t.total += a90
t.total += a91
t.total += a92
t.total += a93
t.total += a94
t.total += a95
t.total += a96
t.total += a97
t.total += a98
t.total += a99
t.total += a100
t.total += a101
t.total += a102
t.total += a103
t.total += a104
t.total += a105
t.total += a106
t.total += a107
t.total += a108
t.total += a109
t.total += a110
t.total += a111
t.total += a112
t.total += a113
t.total += a114
t.total += a115
t.total += a116
t.total += a117
t.total += a118
t.total += a119
t.total += a120
t.total += a121
t.total += a122
t.total += a123
t.total += a124
t.total += a125
t.total += a126
t.total += a127
t.total += a128
t.total += a129
t.total += a130
t.total += a131
t.total += a132
t.total += a133
t.total += a134
t.total += a135
t.total += a136
t.total += a137
t.total += a138
t.total += a139
t.total += a140
t.total += a141
t.total += a142
t.total += a143
t.total += a144
t.total += a145
t.total += a146
t.total += a147
t.total += a148
t.total += a149
t.total += a150
print(t.total, t.y1, t.y8, t.y15, t.y22, t.y29)

--== RU1P_02
-- read1 U1b guard: as RU1P_01 with the functions interleaved (y1, x1, y2, x2, ...): H1 splits the run at the five
-- groups whose names appear later (y1, y8, y15, y22, y29) and wraps the runs between them.
local t = {}
do
	local function y1(v) return v + 1 end
	local function x1(v) return v * 1 end
	local function y2(v) return v + 2 end
	local function x2(v) return v * 2 end
	local function y3(v) return v + 3 end
	local function x3(v) return v * 3 end
	local function y4(v) return v + 4 end
	local function x4(v) return v * 4 end
	local function y5(v) return v + 5 end
	local function x5(v) return v * 5 end
	local function y6(v) return v + 6 end
	local function x6(v) return v * 6 end
	local function y7(v) return v + 7 end
	local function x7(v) return v * 7 end
	local function y8(v) return v + 8 end
	local function x8(v) return v * 8 end
	local function y9(v) return v + 9 end
	local function x9(v) return v * 9 end
	local function y10(v) return v + 10 end
	local function x10(v) return v * 10 end
	local function y11(v) return v + 11 end
	local function x11(v) return v * 11 end
	local function y12(v) return v + 12 end
	local function x12(v) return v * 12 end
	local function y13(v) return v + 13 end
	local function x13(v) return v * 13 end
	local function y14(v) return v + 14 end
	local function x14(v) return v * 14 end
	local function y15(v) return v + 15 end
	local function x15(v) return v * 15 end
	local function y16(v) return v + 16 end
	local function x16(v) return v * 16 end
	local function y17(v) return v + 17 end
	local function x17(v) return v * 17 end
	local function y18(v) return v + 18 end
	local function x18(v) return v * 18 end
	local function y19(v) return v + 19 end
	local function x19(v) return v * 19 end
	local function y20(v) return v + 20 end
	local function x20(v) return v * 20 end
	local function y21(v) return v + 21 end
	local function x21(v) return v * 21 end
	local function y22(v) return v + 22 end
	local function x22(v) return v * 22 end
	local function y23(v) return v + 23 end
	local function x23(v) return v * 23 end
	local function y24(v) return v + 24 end
	local function x24(v) return v * 24 end
	local function y25(v) return v + 25 end
	local function x25(v) return v * 25 end
	local function y26(v) return v + 26 end
	local function x26(v) return v * 26 end
	local function y27(v) return v + 27 end
	local function x27(v) return v * 27 end
	local function y28(v) return v + 28 end
	local function x28(v) return v * 28 end
	local function y29(v) return v + 29 end
	local function x29(v) return v * 29 end
	local function y30(v) return v + 30 end
	local function x30(v) return v * 30 end
end
local a1 = #t + 1
local a2 = #t + 2
local a3 = #t + 3
local a4 = #t + 4
local a5 = #t + 5
local a6 = #t + 6
local a7 = #t + 7
local a8 = #t + 8
local a9 = #t + 9
local a10 = #t + 10
local a11 = #t + 11
local a12 = #t + 12
local a13 = #t + 13
local a14 = #t + 14
local a15 = #t + 15
local a16 = #t + 16
local a17 = #t + 17
local a18 = #t + 18
local a19 = #t + 19
local a20 = #t + 20
local a21 = #t + 21
local a22 = #t + 22
local a23 = #t + 23
local a24 = #t + 24
local a25 = #t + 25
local a26 = #t + 26
local a27 = #t + 27
local a28 = #t + 28
local a29 = #t + 29
local a30 = #t + 30
local a31 = #t + 31
local a32 = #t + 32
local a33 = #t + 33
local a34 = #t + 34
local a35 = #t + 35
local a36 = #t + 36
local a37 = #t + 37
local a38 = #t + 38
local a39 = #t + 39
local a40 = #t + 40
local a41 = #t + 41
local a42 = #t + 42
local a43 = #t + 43
local a44 = #t + 44
local a45 = #t + 45
local a46 = #t + 46
local a47 = #t + 47
local a48 = #t + 48
local a49 = #t + 49
local a50 = #t + 50
local a51 = #t + 51
local a52 = #t + 52
local a53 = #t + 53
local a54 = #t + 54
local a55 = #t + 55
local a56 = #t + 56
local a57 = #t + 57
local a58 = #t + 58
local a59 = #t + 59
local a60 = #t + 60
local a61 = #t + 61
local a62 = #t + 62
local a63 = #t + 63
local a64 = #t + 64
local a65 = #t + 65
local a66 = #t + 66
local a67 = #t + 67
local a68 = #t + 68
local a69 = #t + 69
local a70 = #t + 70
local a71 = #t + 71
local a72 = #t + 72
local a73 = #t + 73
local a74 = #t + 74
local a75 = #t + 75
local a76 = #t + 76
local a77 = #t + 77
local a78 = #t + 78
local a79 = #t + 79
local a80 = #t + 80
local a81 = #t + 81
local a82 = #t + 82
local a83 = #t + 83
local a84 = #t + 84
local a85 = #t + 85
local a86 = #t + 86
local a87 = #t + 87
local a88 = #t + 88
local a89 = #t + 89
local a90 = #t + 90
local a91 = #t + 91
local a92 = #t + 92
local a93 = #t + 93
local a94 = #t + 94
local a95 = #t + 95
local a96 = #t + 96
local a97 = #t + 97
local a98 = #t + 98
local a99 = #t + 99
local a100 = #t + 100
local a101 = #t + 101
local a102 = #t + 102
local a103 = #t + 103
local a104 = #t + 104
local a105 = #t + 105
local a106 = #t + 106
local a107 = #t + 107
local a108 = #t + 108
local a109 = #t + 109
local a110 = #t + 110
local a111 = #t + 111
local a112 = #t + 112
local a113 = #t + 113
local a114 = #t + 114
local a115 = #t + 115
local a116 = #t + 116
local a117 = #t + 117
local a118 = #t + 118
local a119 = #t + 119
local a120 = #t + 120
local a121 = #t + 121
local a122 = #t + 122
local a123 = #t + 123
local a124 = #t + 124
local a125 = #t + 125
local a126 = #t + 126
local a127 = #t + 127
local a128 = #t + 128
local a129 = #t + 129
local a130 = #t + 130
local a131 = #t + 131
local a132 = #t + 132
local a133 = #t + 133
local a134 = #t + 134
local a135 = #t + 135
local a136 = #t + 136
local a137 = #t + 137
local a138 = #t + 138
local a139 = #t + 139
local a140 = #t + 140
local a141 = #t + 141
local a142 = #t + 142
local a143 = #t + 143
local a144 = #t + 144
local a145 = #t + 145
local a146 = #t + 146
local a147 = #t + 147
local a148 = #t + 148
local a149 = #t + 149
local a150 = #t + 150
t.total = 0
t.total += a1
t.total += a2
t.total += a3
t.total += a4
t.total += a5
t.total += a6
t.total += a7
t.total += a8
t.total += a9
t.total += a10
t.total += a11
t.total += a12
t.total += a13
t.total += a14
t.total += a15
t.total += a16
t.total += a17
t.total += a18
t.total += a19
t.total += a20
t.total += a21
t.total += a22
t.total += a23
t.total += a24
t.total += a25
t.total += a26
t.total += a27
t.total += a28
t.total += a29
t.total += a30
t.total += a31
t.total += a32
t.total += a33
t.total += a34
t.total += a35
t.total += a36
t.total += a37
t.total += a38
t.total += a39
t.total += a40
t.total += a41
t.total += a42
t.total += a43
t.total += a44
t.total += a45
t.total += a46
t.total += a47
t.total += a48
t.total += a49
t.total += a50
t.total += a51
t.total += a52
t.total += a53
t.total += a54
t.total += a55
t.total += a56
t.total += a57
t.total += a58
t.total += a59
t.total += a60
t.total += a61
t.total += a62
t.total += a63
t.total += a64
t.total += a65
t.total += a66
t.total += a67
t.total += a68
t.total += a69
t.total += a70
t.total += a71
t.total += a72
t.total += a73
t.total += a74
t.total += a75
t.total += a76
t.total += a77
t.total += a78
t.total += a79
t.total += a80
t.total += a81
t.total += a82
t.total += a83
t.total += a84
t.total += a85
t.total += a86
t.total += a87
t.total += a88
t.total += a89
t.total += a90
t.total += a91
t.total += a92
t.total += a93
t.total += a94
t.total += a95
t.total += a96
t.total += a97
t.total += a98
t.total += a99
t.total += a100
t.total += a101
t.total += a102
t.total += a103
t.total += a104
t.total += a105
t.total += a106
t.total += a107
t.total += a108
t.total += a109
t.total += a110
t.total += a111
t.total += a112
t.total += a113
t.total += a114
t.total += a115
t.total += a116
t.total += a117
t.total += a118
t.total += a119
t.total += a120
t.total += a121
t.total += a122
t.total += a123
t.total += a124
t.total += a125
t.total += a126
t.total += a127
t.total += a128
t.total += a129
t.total += a130
t.total += a131
t.total += a132
t.total += a133
t.total += a134
t.total += a135
t.total += a136
t.total += a137
t.total += a138
t.total += a139
t.total += a140
t.total += a141
t.total += a142
t.total += a143
t.total += a144
t.total += a145
t.total += a146
t.total += a147
t.total += a148
t.total += a149
t.total += a150
print(t.total, t.y1, t.y8, t.y15, t.y22, t.y29)

--== RU1P_03_method_names_and_constructor_keys
-- read1 U1c guard (review R1, precise token test): 60 never-called local functions in a source do-block, 150 locals
-- used later; the names reappear only as METHOD names (`function obj:m1()`, `obj:m1()`) and as CONSTRUCTOR KEYS on
-- one line (`{k1 = 1, k2 = 2, ...}`): not references, so the planner may wrap them (9e64d508: 213 locals at g1/g2)
local t = {}
do
	local function m1(v) return v + 1 end
	local function m2(v) return v + 2 end
	local function m3(v) return v + 3 end
	local function m4(v) return v + 4 end
	local function m5(v) return v + 5 end
	local function m6(v) return v + 6 end
	local function m7(v) return v + 7 end
	local function m8(v) return v + 8 end
	local function m9(v) return v + 9 end
	local function m10(v) return v + 10 end
	local function m11(v) return v + 11 end
	local function m12(v) return v + 12 end
	local function m13(v) return v + 13 end
	local function m14(v) return v + 14 end
	local function m15(v) return v + 15 end
	local function m16(v) return v + 16 end
	local function m17(v) return v + 17 end
	local function m18(v) return v + 18 end
	local function m19(v) return v + 19 end
	local function m20(v) return v + 20 end
	local function m21(v) return v + 21 end
	local function m22(v) return v + 22 end
	local function m23(v) return v + 23 end
	local function m24(v) return v + 24 end
	local function m25(v) return v + 25 end
	local function m26(v) return v + 26 end
	local function m27(v) return v + 27 end
	local function m28(v) return v + 28 end
	local function m29(v) return v + 29 end
	local function m30(v) return v + 30 end
	local function k1(v) return v * 1 end
	local function k2(v) return v * 2 end
	local function k3(v) return v * 3 end
	local function k4(v) return v * 4 end
	local function k5(v) return v * 5 end
	local function k6(v) return v * 6 end
	local function k7(v) return v * 7 end
	local function k8(v) return v * 8 end
	local function k9(v) return v * 9 end
	local function k10(v) return v * 10 end
	local function k11(v) return v * 11 end
	local function k12(v) return v * 12 end
	local function k13(v) return v * 13 end
	local function k14(v) return v * 14 end
	local function k15(v) return v * 15 end
	local function k16(v) return v * 16 end
	local function k17(v) return v * 17 end
	local function k18(v) return v * 18 end
	local function k19(v) return v * 19 end
	local function k20(v) return v * 20 end
	local function k21(v) return v * 21 end
	local function k22(v) return v * 22 end
	local function k23(v) return v * 23 end
	local function k24(v) return v * 24 end
	local function k25(v) return v * 25 end
	local function k26(v) return v * 26 end
	local function k27(v) return v * 27 end
	local function k28(v) return v * 28 end
	local function k29(v) return v * 29 end
	local function k30(v) return v * 30 end
end
local a1 = #t + 1
local a2 = #t + 2
local a3 = #t + 3
local a4 = #t + 4
local a5 = #t + 5
local a6 = #t + 6
local a7 = #t + 7
local a8 = #t + 8
local a9 = #t + 9
local a10 = #t + 10
local a11 = #t + 11
local a12 = #t + 12
local a13 = #t + 13
local a14 = #t + 14
local a15 = #t + 15
local a16 = #t + 16
local a17 = #t + 17
local a18 = #t + 18
local a19 = #t + 19
local a20 = #t + 20
local a21 = #t + 21
local a22 = #t + 22
local a23 = #t + 23
local a24 = #t + 24
local a25 = #t + 25
local a26 = #t + 26
local a27 = #t + 27
local a28 = #t + 28
local a29 = #t + 29
local a30 = #t + 30
local a31 = #t + 31
local a32 = #t + 32
local a33 = #t + 33
local a34 = #t + 34
local a35 = #t + 35
local a36 = #t + 36
local a37 = #t + 37
local a38 = #t + 38
local a39 = #t + 39
local a40 = #t + 40
local a41 = #t + 41
local a42 = #t + 42
local a43 = #t + 43
local a44 = #t + 44
local a45 = #t + 45
local a46 = #t + 46
local a47 = #t + 47
local a48 = #t + 48
local a49 = #t + 49
local a50 = #t + 50
local a51 = #t + 51
local a52 = #t + 52
local a53 = #t + 53
local a54 = #t + 54
local a55 = #t + 55
local a56 = #t + 56
local a57 = #t + 57
local a58 = #t + 58
local a59 = #t + 59
local a60 = #t + 60
local a61 = #t + 61
local a62 = #t + 62
local a63 = #t + 63
local a64 = #t + 64
local a65 = #t + 65
local a66 = #t + 66
local a67 = #t + 67
local a68 = #t + 68
local a69 = #t + 69
local a70 = #t + 70
local a71 = #t + 71
local a72 = #t + 72
local a73 = #t + 73
local a74 = #t + 74
local a75 = #t + 75
local a76 = #t + 76
local a77 = #t + 77
local a78 = #t + 78
local a79 = #t + 79
local a80 = #t + 80
local a81 = #t + 81
local a82 = #t + 82
local a83 = #t + 83
local a84 = #t + 84
local a85 = #t + 85
local a86 = #t + 86
local a87 = #t + 87
local a88 = #t + 88
local a89 = #t + 89
local a90 = #t + 90
local a91 = #t + 91
local a92 = #t + 92
local a93 = #t + 93
local a94 = #t + 94
local a95 = #t + 95
local a96 = #t + 96
local a97 = #t + 97
local a98 = #t + 98
local a99 = #t + 99
local a100 = #t + 100
local a101 = #t + 101
local a102 = #t + 102
local a103 = #t + 103
local a104 = #t + 104
local a105 = #t + 105
local a106 = #t + 106
local a107 = #t + 107
local a108 = #t + 108
local a109 = #t + 109
local a110 = #t + 110
local a111 = #t + 111
local a112 = #t + 112
local a113 = #t + 113
local a114 = #t + 114
local a115 = #t + 115
local a116 = #t + 116
local a117 = #t + 117
local a118 = #t + 118
local a119 = #t + 119
local a120 = #t + 120
local a121 = #t + 121
local a122 = #t + 122
local a123 = #t + 123
local a124 = #t + 124
local a125 = #t + 125
local a126 = #t + 126
local a127 = #t + 127
local a128 = #t + 128
local a129 = #t + 129
local a130 = #t + 130
local a131 = #t + 131
local a132 = #t + 132
local a133 = #t + 133
local a134 = #t + 134
local a135 = #t + 135
local a136 = #t + 136
local a137 = #t + 137
local a138 = #t + 138
local a139 = #t + 139
local a140 = #t + 140
local a141 = #t + 141
local a142 = #t + 142
local a143 = #t + 143
local a144 = #t + 144
local a145 = #t + 145
local a146 = #t + 146
local a147 = #t + 147
local a148 = #t + 148
local a149 = #t + 149
local a150 = #t + 150
t.total = 0
t.total += a1
t.total += a2
t.total += a3
t.total += a4
t.total += a5
t.total += a6
t.total += a7
t.total += a8
t.total += a9
t.total += a10
t.total += a11
t.total += a12
t.total += a13
t.total += a14
t.total += a15
t.total += a16
t.total += a17
t.total += a18
t.total += a19
t.total += a20
t.total += a21
t.total += a22
t.total += a23
t.total += a24
t.total += a25
t.total += a26
t.total += a27
t.total += a28
t.total += a29
t.total += a30
t.total += a31
t.total += a32
t.total += a33
t.total += a34
t.total += a35
t.total += a36
t.total += a37
t.total += a38
t.total += a39
t.total += a40
t.total += a41
t.total += a42
t.total += a43
t.total += a44
t.total += a45
t.total += a46
t.total += a47
t.total += a48
t.total += a49
t.total += a50
t.total += a51
t.total += a52
t.total += a53
t.total += a54
t.total += a55
t.total += a56
t.total += a57
t.total += a58
t.total += a59
t.total += a60
t.total += a61
t.total += a62
t.total += a63
t.total += a64
t.total += a65
t.total += a66
t.total += a67
t.total += a68
t.total += a69
t.total += a70
t.total += a71
t.total += a72
t.total += a73
t.total += a74
t.total += a75
t.total += a76
t.total += a77
t.total += a78
t.total += a79
t.total += a80
t.total += a81
t.total += a82
t.total += a83
t.total += a84
t.total += a85
t.total += a86
t.total += a87
t.total += a88
t.total += a89
t.total += a90
t.total += a91
t.total += a92
t.total += a93
t.total += a94
t.total += a95
t.total += a96
t.total += a97
t.total += a98
t.total += a99
t.total += a100
t.total += a101
t.total += a102
t.total += a103
t.total += a104
t.total += a105
t.total += a106
t.total += a107
t.total += a108
t.total += a109
t.total += a110
t.total += a111
t.total += a112
t.total += a113
t.total += a114
t.total += a115
t.total += a116
t.total += a117
t.total += a118
t.total += a119
t.total += a120
t.total += a121
t.total += a122
t.total += a123
t.total += a124
t.total += a125
t.total += a126
t.total += a127
t.total += a128
t.total += a129
t.total += a130
t.total += a131
t.total += a132
t.total += a133
t.total += a134
t.total += a135
t.total += a136
t.total += a137
t.total += a138
t.total += a139
t.total += a140
t.total += a141
t.total += a142
t.total += a143
t.total += a144
t.total += a145
t.total += a146
t.total += a147
t.total += a148
t.total += a149
t.total += a150
local obj = {}
function obj:m1() return 1 end
function obj:m2() return 2 end
function obj:m3() return 3 end
function obj:m4() return 4 end
function obj:m5() return 5 end
function obj:m6() return 6 end
function obj:m7() return 7 end
function obj:m8() return 8 end
function obj:m9() return 9 end
function obj:m10() return 10 end
function obj:m11() return 11 end
function obj:m12() return 12 end
function obj:m13() return 13 end
function obj:m14() return 14 end
function obj:m15() return 15 end
function obj:m16() return 16 end
function obj:m17() return 17 end
function obj:m18() return 18 end
function obj:m19() return 19 end
function obj:m20() return 20 end
function obj:m21() return 21 end
function obj:m22() return 22 end
function obj:m23() return 23 end
function obj:m24() return 24 end
function obj:m25() return 25 end
function obj:m26() return 26 end
function obj:m27() return 27 end
function obj:m28() return 28 end
function obj:m29() return 29 end
function obj:m30() return 30 end
local keys = {k1 = 1, k2 = 2, k3 = 3, k4 = 4, k5 = 5, k6 = 6, k7 = 7, k8 = 8, k9 = 9, k10 = 10, k11 = 11, k12 = 12, k13 = 13, k14 = 14, k15 = 15, k16 = 16, k17 = 17, k18 = 18, k19 = 19, k20 = 20, k21 = 21, k22 = 22, k23 = 23, k24 = 24, k25 = 25, k26 = 26, k27 = 27, k28 = 28, k29 = 29, k30 = 30}
print(t.total, obj:m1(), obj:m30(), keys.k1, keys.k30)

--== RU1P_04_multiline_constructor_keys
-- read1 U1c guard: as RU1P_03 but the names k1..k30 reappear only as keys of a constructor passed to a call, which
-- the printer prints over several lines (one entry of the output): keys inside the braces are no references
local t = {}
do
	local function m1(v) return v + 1 end
	local function m2(v) return v + 2 end
	local function m3(v) return v + 3 end
	local function m4(v) return v + 4 end
	local function m5(v) return v + 5 end
	local function m6(v) return v + 6 end
	local function m7(v) return v + 7 end
	local function m8(v) return v + 8 end
	local function m9(v) return v + 9 end
	local function m10(v) return v + 10 end
	local function m11(v) return v + 11 end
	local function m12(v) return v + 12 end
	local function m13(v) return v + 13 end
	local function m14(v) return v + 14 end
	local function m15(v) return v + 15 end
	local function m16(v) return v + 16 end
	local function m17(v) return v + 17 end
	local function m18(v) return v + 18 end
	local function m19(v) return v + 19 end
	local function m20(v) return v + 20 end
	local function m21(v) return v + 21 end
	local function m22(v) return v + 22 end
	local function m23(v) return v + 23 end
	local function m24(v) return v + 24 end
	local function m25(v) return v + 25 end
	local function m26(v) return v + 26 end
	local function m27(v) return v + 27 end
	local function m28(v) return v + 28 end
	local function m29(v) return v + 29 end
	local function m30(v) return v + 30 end
	local function k1(v) return v * 1 end
	local function k2(v) return v * 2 end
	local function k3(v) return v * 3 end
	local function k4(v) return v * 4 end
	local function k5(v) return v * 5 end
	local function k6(v) return v * 6 end
	local function k7(v) return v * 7 end
	local function k8(v) return v * 8 end
	local function k9(v) return v * 9 end
	local function k10(v) return v * 10 end
	local function k11(v) return v * 11 end
	local function k12(v) return v * 12 end
	local function k13(v) return v * 13 end
	local function k14(v) return v * 14 end
	local function k15(v) return v * 15 end
	local function k16(v) return v * 16 end
	local function k17(v) return v * 17 end
	local function k18(v) return v * 18 end
	local function k19(v) return v * 19 end
	local function k20(v) return v * 20 end
	local function k21(v) return v * 21 end
	local function k22(v) return v * 22 end
	local function k23(v) return v * 23 end
	local function k24(v) return v * 24 end
	local function k25(v) return v * 25 end
	local function k26(v) return v * 26 end
	local function k27(v) return v * 27 end
	local function k28(v) return v * 28 end
	local function k29(v) return v * 29 end
	local function k30(v) return v * 30 end
end
local a1 = #t + 1
local a2 = #t + 2
local a3 = #t + 3
local a4 = #t + 4
local a5 = #t + 5
local a6 = #t + 6
local a7 = #t + 7
local a8 = #t + 8
local a9 = #t + 9
local a10 = #t + 10
local a11 = #t + 11
local a12 = #t + 12
local a13 = #t + 13
local a14 = #t + 14
local a15 = #t + 15
local a16 = #t + 16
local a17 = #t + 17
local a18 = #t + 18
local a19 = #t + 19
local a20 = #t + 20
local a21 = #t + 21
local a22 = #t + 22
local a23 = #t + 23
local a24 = #t + 24
local a25 = #t + 25
local a26 = #t + 26
local a27 = #t + 27
local a28 = #t + 28
local a29 = #t + 29
local a30 = #t + 30
local a31 = #t + 31
local a32 = #t + 32
local a33 = #t + 33
local a34 = #t + 34
local a35 = #t + 35
local a36 = #t + 36
local a37 = #t + 37
local a38 = #t + 38
local a39 = #t + 39
local a40 = #t + 40
local a41 = #t + 41
local a42 = #t + 42
local a43 = #t + 43
local a44 = #t + 44
local a45 = #t + 45
local a46 = #t + 46
local a47 = #t + 47
local a48 = #t + 48
local a49 = #t + 49
local a50 = #t + 50
local a51 = #t + 51
local a52 = #t + 52
local a53 = #t + 53
local a54 = #t + 54
local a55 = #t + 55
local a56 = #t + 56
local a57 = #t + 57
local a58 = #t + 58
local a59 = #t + 59
local a60 = #t + 60
local a61 = #t + 61
local a62 = #t + 62
local a63 = #t + 63
local a64 = #t + 64
local a65 = #t + 65
local a66 = #t + 66
local a67 = #t + 67
local a68 = #t + 68
local a69 = #t + 69
local a70 = #t + 70
local a71 = #t + 71
local a72 = #t + 72
local a73 = #t + 73
local a74 = #t + 74
local a75 = #t + 75
local a76 = #t + 76
local a77 = #t + 77
local a78 = #t + 78
local a79 = #t + 79
local a80 = #t + 80
local a81 = #t + 81
local a82 = #t + 82
local a83 = #t + 83
local a84 = #t + 84
local a85 = #t + 85
local a86 = #t + 86
local a87 = #t + 87
local a88 = #t + 88
local a89 = #t + 89
local a90 = #t + 90
local a91 = #t + 91
local a92 = #t + 92
local a93 = #t + 93
local a94 = #t + 94
local a95 = #t + 95
local a96 = #t + 96
local a97 = #t + 97
local a98 = #t + 98
local a99 = #t + 99
local a100 = #t + 100
local a101 = #t + 101
local a102 = #t + 102
local a103 = #t + 103
local a104 = #t + 104
local a105 = #t + 105
local a106 = #t + 106
local a107 = #t + 107
local a108 = #t + 108
local a109 = #t + 109
local a110 = #t + 110
local a111 = #t + 111
local a112 = #t + 112
local a113 = #t + 113
local a114 = #t + 114
local a115 = #t + 115
local a116 = #t + 116
local a117 = #t + 117
local a118 = #t + 118
local a119 = #t + 119
local a120 = #t + 120
local a121 = #t + 121
local a122 = #t + 122
local a123 = #t + 123
local a124 = #t + 124
local a125 = #t + 125
local a126 = #t + 126
local a127 = #t + 127
local a128 = #t + 128
local a129 = #t + 129
local a130 = #t + 130
local a131 = #t + 131
local a132 = #t + 132
local a133 = #t + 133
local a134 = #t + 134
local a135 = #t + 135
local a136 = #t + 136
local a137 = #t + 137
local a138 = #t + 138
local a139 = #t + 139
local a140 = #t + 140
local a141 = #t + 141
local a142 = #t + 142
local a143 = #t + 143
local a144 = #t + 144
local a145 = #t + 145
local a146 = #t + 146
local a147 = #t + 147
local a148 = #t + 148
local a149 = #t + 149
local a150 = #t + 150
t.total = 0
t.total += a1
t.total += a2
t.total += a3
t.total += a4
t.total += a5
t.total += a6
t.total += a7
t.total += a8
t.total += a9
t.total += a10
t.total += a11
t.total += a12
t.total += a13
t.total += a14
t.total += a15
t.total += a16
t.total += a17
t.total += a18
t.total += a19
t.total += a20
t.total += a21
t.total += a22
t.total += a23
t.total += a24
t.total += a25
t.total += a26
t.total += a27
t.total += a28
t.total += a29
t.total += a30
t.total += a31
t.total += a32
t.total += a33
t.total += a34
t.total += a35
t.total += a36
t.total += a37
t.total += a38
t.total += a39
t.total += a40
t.total += a41
t.total += a42
t.total += a43
t.total += a44
t.total += a45
t.total += a46
t.total += a47
t.total += a48
t.total += a49
t.total += a50
t.total += a51
t.total += a52
t.total += a53
t.total += a54
t.total += a55
t.total += a56
t.total += a57
t.total += a58
t.total += a59
t.total += a60
t.total += a61
t.total += a62
t.total += a63
t.total += a64
t.total += a65
t.total += a66
t.total += a67
t.total += a68
t.total += a69
t.total += a70
t.total += a71
t.total += a72
t.total += a73
t.total += a74
t.total += a75
t.total += a76
t.total += a77
t.total += a78
t.total += a79
t.total += a80
t.total += a81
t.total += a82
t.total += a83
t.total += a84
t.total += a85
t.total += a86
t.total += a87
t.total += a88
t.total += a89
t.total += a90
t.total += a91
t.total += a92
t.total += a93
t.total += a94
t.total += a95
t.total += a96
t.total += a97
t.total += a98
t.total += a99
t.total += a100
t.total += a101
t.total += a102
t.total += a103
t.total += a104
t.total += a105
t.total += a106
t.total += a107
t.total += a108
t.total += a109
t.total += a110
t.total += a111
t.total += a112
t.total += a113
t.total += a114
t.total += a115
t.total += a116
t.total += a117
t.total += a118
t.total += a119
t.total += a120
t.total += a121
t.total += a122
t.total += a123
t.total += a124
t.total += a125
t.total += a126
t.total += a127
t.total += a128
t.total += a129
t.total += a130
t.total += a131
t.total += a132
t.total += a133
t.total += a134
t.total += a135
t.total += a136
t.total += a137
t.total += a138
t.total += a139
t.total += a140
t.total += a141
t.total += a142
t.total += a143
t.total += a144
t.total += a145
t.total += a146
t.total += a147
t.total += a148
t.total += a149
t.total += a150
local function count(x) local n = 0 for _ in pairs(x) do n += 1 end return n end
print(t.total, count({k1 = a1 * 2, k2 = a2 * 2, k3 = a3 * 2, k4 = a4 * 2, k5 = a5 * 2, k6 = a6 * 2, k7 = a7 * 2, k8 = a8 * 2, k9 = a9 * 2, k10 = a10 * 2, k11 = a11 * 2, k12 = a12 * 2, k13 = a13 * 2, k14 = a14 * 2, k15 = a15 * 2, k16 = a16 * 2, k17 = a17 * 2, k18 = a18 * 2, k19 = a19 * 2, k20 = a20 * 2, k21 = a21 * 2, k22 = a22 * 2, k23 = a23 * 2, k24 = a24 * 2, k25 = a25 * 2, k26 = a26 * 2, k27 = a27 * 2, k28 = a28 * 2, k29 = a29 * 2, k30 = a30 * 2}), count({m1 = a1 + 1, m2 = a2 + 1, m3 = a3 + 1, m4 = a4 + 1, m5 = a5 + 1, m6 = a6 + 1, m7 = a7 + 1, m8 = a8 + 1, m9 = a9 + 1, m10 = a10 + 1, m11 = a11 + 1, m12 = a12 + 1, m13 = a13 + 1, m14 = a14 + 1, m15 = a15 + 1, m16 = a16 + 1, m17 = a17 + 1, m18 = a18 + 1, m19 = a19 + 1, m20 = a20 + 1, m21 = a21 + 1, m22 = a22 + 1, m23 = a23 + 1, m24 = a24 + 1, m25 = a25 + 1, m26 = a26 + 1, m27 = a27 + 1, m28 = a28 + 1, m29 = a29 + 1, m30 = a30 + 1}))

--== RU1P_05_rev_string_margin
-- read1 U1d guard = rev_read1's R1 witness tasks/rev_read1/out/U1_R1_string_margin.luau (sha256 4984645426e0c70f..., program verbatim): 112
-- never-called local functions, 96 live locals; the names reappear only inside quoted strings
-- (`print("parked1")`). RDB1 passes 9/9 in every mode (lead); U1c c27b1183 does not (lexical net)
-- Unused functions have closed lifetimes; later matching tokens are not references to them.
local record = {0}
do
	local function parked1(value) return value + 1 end
	local function parked2(value) return value + 2 end
	local function parked3(value) return value + 3 end
	local function parked4(value) return value + 4 end
	local function parked5(value) return value + 5 end
	local function parked6(value) return value + 6 end
	local function parked7(value) return value + 7 end
	local function parked8(value) return value + 8 end
	local function parked9(value) return value + 9 end
	local function parked10(value) return value + 10 end
	local function parked11(value) return value + 11 end
	local function parked12(value) return value + 12 end
	local function parked13(value) return value + 13 end
	local function parked14(value) return value + 14 end
	local function parked15(value) return value + 15 end
	local function parked16(value) return value + 16 end
	local function parked17(value) return value + 17 end
	local function parked18(value) return value + 18 end
	local function parked19(value) return value + 19 end
	local function parked20(value) return value + 20 end
	local function parked21(value) return value + 21 end
	local function parked22(value) return value + 22 end
	local function parked23(value) return value + 23 end
	local function parked24(value) return value + 24 end
	local function parked25(value) return value + 25 end
	local function parked26(value) return value + 26 end
	local function parked27(value) return value + 27 end
	local function parked28(value) return value + 28 end
	local function parked29(value) return value + 29 end
	local function parked30(value) return value + 30 end
	local function parked31(value) return value + 31 end
	local function parked32(value) return value + 32 end
	local function parked33(value) return value + 33 end
	local function parked34(value) return value + 34 end
	local function parked35(value) return value + 35 end
	local function parked36(value) return value + 36 end
	local function parked37(value) return value + 37 end
	local function parked38(value) return value + 38 end
	local function parked39(value) return value + 39 end
	local function parked40(value) return value + 40 end
	local function parked41(value) return value + 41 end
	local function parked42(value) return value + 42 end
	local function parked43(value) return value + 43 end
	local function parked44(value) return value + 44 end
	local function parked45(value) return value + 45 end
	local function parked46(value) return value + 46 end
	local function parked47(value) return value + 47 end
	local function parked48(value) return value + 48 end
	local function parked49(value) return value + 49 end
	local function parked50(value) return value + 50 end
	local function parked51(value) return value + 51 end
	local function parked52(value) return value + 52 end
	local function parked53(value) return value + 53 end
	local function parked54(value) return value + 54 end
	local function parked55(value) return value + 55 end
	local function parked56(value) return value + 56 end
	local function parked57(value) return value + 57 end
	local function parked58(value) return value + 58 end
	local function parked59(value) return value + 59 end
	local function parked60(value) return value + 60 end
	local function parked61(value) return value + 61 end
	local function parked62(value) return value + 62 end
	local function parked63(value) return value + 63 end
	local function parked64(value) return value + 64 end
	local function parked65(value) return value + 65 end
	local function parked66(value) return value + 66 end
	local function parked67(value) return value + 67 end
	local function parked68(value) return value + 68 end
	local function parked69(value) return value + 69 end
	local function parked70(value) return value + 70 end
	local function parked71(value) return value + 71 end
	local function parked72(value) return value + 72 end
	local function parked73(value) return value + 73 end
	local function parked74(value) return value + 74 end
	local function parked75(value) return value + 75 end
	local function parked76(value) return value + 76 end
	local function parked77(value) return value + 77 end
	local function parked78(value) return value + 78 end
	local function parked79(value) return value + 79 end
	local function parked80(value) return value + 80 end
	local function parked81(value) return value + 81 end
	local function parked82(value) return value + 82 end
	local function parked83(value) return value + 83 end
	local function parked84(value) return value + 84 end
	local function parked85(value) return value + 85 end
	local function parked86(value) return value + 86 end
	local function parked87(value) return value + 87 end
	local function parked88(value) return value + 88 end
	local function parked89(value) return value + 89 end
	local function parked90(value) return value + 90 end
	local function parked91(value) return value + 91 end
	local function parked92(value) return value + 92 end
	local function parked93(value) return value + 93 end
	local function parked94(value) return value + 94 end
	local function parked95(value) return value + 95 end
	local function parked96(value) return value + 96 end
	local function parked97(value) return value + 97 end
	local function parked98(value) return value + 98 end
	local function parked99(value) return value + 99 end
	local function parked100(value) return value + 100 end
	local function parked101(value) return value + 101 end
	local function parked102(value) return value + 102 end
	local function parked103(value) return value + 103 end
	local function parked104(value) return value + 104 end
	local function parked105(value) return value + 105 end
	local function parked106(value) return value + 106 end
	local function parked107(value) return value + 107 end
	local function parked108(value) return value + 108 end
	local function parked109(value) return value + 109 end
	local function parked110(value) return value + 110 end
	local function parked111(value) return value + 111 end
	local function parked112(value) return value + 112 end
end
local live1 = record[1] + 1
local live2 = record[1] + 2
local live3 = record[1] + 3
local live4 = record[1] + 4
local live5 = record[1] + 5
local live6 = record[1] + 6
local live7 = record[1] + 7
local live8 = record[1] + 8
local live9 = record[1] + 9
local live10 = record[1] + 10
local live11 = record[1] + 11
local live12 = record[1] + 12
local live13 = record[1] + 13
local live14 = record[1] + 14
local live15 = record[1] + 15
local live16 = record[1] + 16
local live17 = record[1] + 17
local live18 = record[1] + 18
local live19 = record[1] + 19
local live20 = record[1] + 20
local live21 = record[1] + 21
local live22 = record[1] + 22
local live23 = record[1] + 23
local live24 = record[1] + 24
local live25 = record[1] + 25
local live26 = record[1] + 26
local live27 = record[1] + 27
local live28 = record[1] + 28
local live29 = record[1] + 29
local live30 = record[1] + 30
local live31 = record[1] + 31
local live32 = record[1] + 32
local live33 = record[1] + 33
local live34 = record[1] + 34
local live35 = record[1] + 35
local live36 = record[1] + 36
local live37 = record[1] + 37
local live38 = record[1] + 38
local live39 = record[1] + 39
local live40 = record[1] + 40
local live41 = record[1] + 41
local live42 = record[1] + 42
local live43 = record[1] + 43
local live44 = record[1] + 44
local live45 = record[1] + 45
local live46 = record[1] + 46
local live47 = record[1] + 47
local live48 = record[1] + 48
local live49 = record[1] + 49
local live50 = record[1] + 50
local live51 = record[1] + 51
local live52 = record[1] + 52
local live53 = record[1] + 53
local live54 = record[1] + 54
local live55 = record[1] + 55
local live56 = record[1] + 56
local live57 = record[1] + 57
local live58 = record[1] + 58
local live59 = record[1] + 59
local live60 = record[1] + 60
local live61 = record[1] + 61
local live62 = record[1] + 62
local live63 = record[1] + 63
local live64 = record[1] + 64
local live65 = record[1] + 65
local live66 = record[1] + 66
local live67 = record[1] + 67
local live68 = record[1] + 68
local live69 = record[1] + 69
local live70 = record[1] + 70
local live71 = record[1] + 71
local live72 = record[1] + 72
local live73 = record[1] + 73
local live74 = record[1] + 74
local live75 = record[1] + 75
local live76 = record[1] + 76
local live77 = record[1] + 77
local live78 = record[1] + 78
local live79 = record[1] + 79
local live80 = record[1] + 80
local live81 = record[1] + 81
local live82 = record[1] + 82
local live83 = record[1] + 83
local live84 = record[1] + 84
local live85 = record[1] + 85
local live86 = record[1] + 86
local live87 = record[1] + 87
local live88 = record[1] + 88
local live89 = record[1] + 89
local live90 = record[1] + 90
local live91 = record[1] + 91
local live92 = record[1] + 92
local live93 = record[1] + 93
local live94 = record[1] + 94
local live95 = record[1] + 95
local live96 = record[1] + 96
record[1] += live1
record[1] += live2
record[1] += live3
record[1] += live4
record[1] += live5
record[1] += live6
record[1] += live7
record[1] += live8
record[1] += live9
record[1] += live10
record[1] += live11
record[1] += live12
record[1] += live13
record[1] += live14
record[1] += live15
record[1] += live16
record[1] += live17
record[1] += live18
record[1] += live19
record[1] += live20
record[1] += live21
record[1] += live22
record[1] += live23
record[1] += live24
record[1] += live25
record[1] += live26
record[1] += live27
record[1] += live28
record[1] += live29
record[1] += live30
record[1] += live31
record[1] += live32
record[1] += live33
record[1] += live34
record[1] += live35
record[1] += live36
record[1] += live37
record[1] += live38
record[1] += live39
record[1] += live40
record[1] += live41
record[1] += live42
record[1] += live43
record[1] += live44
record[1] += live45
record[1] += live46
record[1] += live47
record[1] += live48
record[1] += live49
record[1] += live50
record[1] += live51
record[1] += live52
record[1] += live53
record[1] += live54
record[1] += live55
record[1] += live56
record[1] += live57
record[1] += live58
record[1] += live59
record[1] += live60
record[1] += live61
record[1] += live62
record[1] += live63
record[1] += live64
record[1] += live65
record[1] += live66
record[1] += live67
record[1] += live68
record[1] += live69
record[1] += live70
record[1] += live71
record[1] += live72
record[1] += live73
record[1] += live74
record[1] += live75
record[1] += live76
record[1] += live77
record[1] += live78
record[1] += live79
record[1] += live80
record[1] += live81
record[1] += live82
record[1] += live83
record[1] += live84
record[1] += live85
record[1] += live86
record[1] += live87
record[1] += live88
record[1] += live89
record[1] += live90
record[1] += live91
record[1] += live92
record[1] += live93
record[1] += live94
record[1] += live95
record[1] += live96
print("parked1")
print("parked2")
print("parked3")
print("parked4")
print("parked5")
print("parked6")
print("parked7")
print("parked8")
print("parked9")
print("parked10")
print("parked11")
print("parked12")
print("parked13")
print("parked14")
print("parked15")
print("parked16")
print("parked17")
print("parked18")
print("parked19")
print("parked20")
print("parked21")
print("parked22")
print("parked23")
print("parked24")
print("parked25")
print("parked26")
print("parked27")
print("parked28")
print("parked29")
print("parked30")
print("parked31")
print("parked32")
print("parked33")
print("parked34")
print("parked35")
print("parked36")
print("parked37")
print("parked38")
print("parked39")
print("parked40")
print("parked41")
print("parked42")
print("parked43")
print("parked44")
print("parked45")
print("parked46")
print("parked47")
print("parked48")
print("parked49")
print("parked50")
print("parked51")
print("parked52")
print("parked53")
print("parked54")
print("parked55")
print("parked56")
print("parked57")
print("parked58")
print("parked59")
print("parked60")
print("parked61")
print("parked62")
print("parked63")
print("parked64")
print("parked65")
print("parked66")
print("parked67")
print("parked68")
print("parked69")
print("parked70")
print("parked71")
print("parked72")
print("parked73")
print("parked74")
print("parked75")
print("parked76")
print("parked77")
print("parked78")
print("parked79")
print("parked80")
print("parked81")
print("parked82")
print("parked83")
print("parked84")
print("parked85")
print("parked86")
print("parked87")
print("parked88")
print("parked89")
print("parked90")
print("parked91")
print("parked92")
print("parked93")
print("parked94")
print("parked95")
print("parked96")
print("parked97")
print("parked98")
print("parked99")
print("parked100")
print("parked101")
print("parked102")
print("parked103")
print("parked104")
print("parked105")
print("parked106")
print("parked107")
print("parked108")
print("parked109")
print("parked110")
print("parked111")
print("parked112")
print("sum", record[1])

--== RU1P_06_names_in_interpolated_string_text
-- read1 U1d guard: 60 never-called local functions in a source do-block, 150 locals used later; the names
-- reappear only as TEXT of interpolated strings, whose {expr} parts read live locals (`p1 {a1}`)
local t = {total = 0}
do
	local function p1(v) return v + 1 end
	local function p2(v) return v + 2 end
	local function p3(v) return v + 3 end
	local function p4(v) return v + 4 end
	local function p5(v) return v + 5 end
	local function p6(v) return v + 6 end
	local function p7(v) return v + 7 end
	local function p8(v) return v + 8 end
	local function p9(v) return v + 9 end
	local function p10(v) return v + 10 end
	local function p11(v) return v + 11 end
	local function p12(v) return v + 12 end
	local function p13(v) return v + 13 end
	local function p14(v) return v + 14 end
	local function p15(v) return v + 15 end
	local function p16(v) return v + 16 end
	local function p17(v) return v + 17 end
	local function p18(v) return v + 18 end
	local function p19(v) return v + 19 end
	local function p20(v) return v + 20 end
	local function p21(v) return v + 21 end
	local function p22(v) return v + 22 end
	local function p23(v) return v + 23 end
	local function p24(v) return v + 24 end
	local function p25(v) return v + 25 end
	local function p26(v) return v + 26 end
	local function p27(v) return v + 27 end
	local function p28(v) return v + 28 end
	local function p29(v) return v + 29 end
	local function p30(v) return v + 30 end
	local function p31(v) return v + 31 end
	local function p32(v) return v + 32 end
	local function p33(v) return v + 33 end
	local function p34(v) return v + 34 end
	local function p35(v) return v + 35 end
	local function p36(v) return v + 36 end
	local function p37(v) return v + 37 end
	local function p38(v) return v + 38 end
	local function p39(v) return v + 39 end
	local function p40(v) return v + 40 end
	local function p41(v) return v + 41 end
	local function p42(v) return v + 42 end
	local function p43(v) return v + 43 end
	local function p44(v) return v + 44 end
	local function p45(v) return v + 45 end
	local function p46(v) return v + 46 end
	local function p47(v) return v + 47 end
	local function p48(v) return v + 48 end
	local function p49(v) return v + 49 end
	local function p50(v) return v + 50 end
	local function p51(v) return v + 51 end
	local function p52(v) return v + 52 end
	local function p53(v) return v + 53 end
	local function p54(v) return v + 54 end
	local function p55(v) return v + 55 end
	local function p56(v) return v + 56 end
	local function p57(v) return v + 57 end
	local function p58(v) return v + 58 end
	local function p59(v) return v + 59 end
	local function p60(v) return v + 60 end
end
local a1 = #t + 1
local a2 = #t + 2
local a3 = #t + 3
local a4 = #t + 4
local a5 = #t + 5
local a6 = #t + 6
local a7 = #t + 7
local a8 = #t + 8
local a9 = #t + 9
local a10 = #t + 10
local a11 = #t + 11
local a12 = #t + 12
local a13 = #t + 13
local a14 = #t + 14
local a15 = #t + 15
local a16 = #t + 16
local a17 = #t + 17
local a18 = #t + 18
local a19 = #t + 19
local a20 = #t + 20
local a21 = #t + 21
local a22 = #t + 22
local a23 = #t + 23
local a24 = #t + 24
local a25 = #t + 25
local a26 = #t + 26
local a27 = #t + 27
local a28 = #t + 28
local a29 = #t + 29
local a30 = #t + 30
local a31 = #t + 31
local a32 = #t + 32
local a33 = #t + 33
local a34 = #t + 34
local a35 = #t + 35
local a36 = #t + 36
local a37 = #t + 37
local a38 = #t + 38
local a39 = #t + 39
local a40 = #t + 40
local a41 = #t + 41
local a42 = #t + 42
local a43 = #t + 43
local a44 = #t + 44
local a45 = #t + 45
local a46 = #t + 46
local a47 = #t + 47
local a48 = #t + 48
local a49 = #t + 49
local a50 = #t + 50
local a51 = #t + 51
local a52 = #t + 52
local a53 = #t + 53
local a54 = #t + 54
local a55 = #t + 55
local a56 = #t + 56
local a57 = #t + 57
local a58 = #t + 58
local a59 = #t + 59
local a60 = #t + 60
local a61 = #t + 61
local a62 = #t + 62
local a63 = #t + 63
local a64 = #t + 64
local a65 = #t + 65
local a66 = #t + 66
local a67 = #t + 67
local a68 = #t + 68
local a69 = #t + 69
local a70 = #t + 70
local a71 = #t + 71
local a72 = #t + 72
local a73 = #t + 73
local a74 = #t + 74
local a75 = #t + 75
local a76 = #t + 76
local a77 = #t + 77
local a78 = #t + 78
local a79 = #t + 79
local a80 = #t + 80
local a81 = #t + 81
local a82 = #t + 82
local a83 = #t + 83
local a84 = #t + 84
local a85 = #t + 85
local a86 = #t + 86
local a87 = #t + 87
local a88 = #t + 88
local a89 = #t + 89
local a90 = #t + 90
local a91 = #t + 91
local a92 = #t + 92
local a93 = #t + 93
local a94 = #t + 94
local a95 = #t + 95
local a96 = #t + 96
local a97 = #t + 97
local a98 = #t + 98
local a99 = #t + 99
local a100 = #t + 100
local a101 = #t + 101
local a102 = #t + 102
local a103 = #t + 103
local a104 = #t + 104
local a105 = #t + 105
local a106 = #t + 106
local a107 = #t + 107
local a108 = #t + 108
local a109 = #t + 109
local a110 = #t + 110
local a111 = #t + 111
local a112 = #t + 112
local a113 = #t + 113
local a114 = #t + 114
local a115 = #t + 115
local a116 = #t + 116
local a117 = #t + 117
local a118 = #t + 118
local a119 = #t + 119
local a120 = #t + 120
local a121 = #t + 121
local a122 = #t + 122
local a123 = #t + 123
local a124 = #t + 124
local a125 = #t + 125
local a126 = #t + 126
local a127 = #t + 127
local a128 = #t + 128
local a129 = #t + 129
local a130 = #t + 130
local a131 = #t + 131
local a132 = #t + 132
local a133 = #t + 133
local a134 = #t + 134
local a135 = #t + 135
local a136 = #t + 136
local a137 = #t + 137
local a138 = #t + 138
local a139 = #t + 139
local a140 = #t + 140
local a141 = #t + 141
local a142 = #t + 142
local a143 = #t + 143
local a144 = #t + 144
local a145 = #t + 145
local a146 = #t + 146
local a147 = #t + 147
local a148 = #t + 148
local a149 = #t + 149
local a150 = #t + 150
t.total = 0
t.total += a1
t.total += a2
t.total += a3
t.total += a4
t.total += a5
t.total += a6
t.total += a7
t.total += a8
t.total += a9
t.total += a10
t.total += a11
t.total += a12
t.total += a13
t.total += a14
t.total += a15
t.total += a16
t.total += a17
t.total += a18
t.total += a19
t.total += a20
t.total += a21
t.total += a22
t.total += a23
t.total += a24
t.total += a25
t.total += a26
t.total += a27
t.total += a28
t.total += a29
t.total += a30
t.total += a31
t.total += a32
t.total += a33
t.total += a34
t.total += a35
t.total += a36
t.total += a37
t.total += a38
t.total += a39
t.total += a40
t.total += a41
t.total += a42
t.total += a43
t.total += a44
t.total += a45
t.total += a46
t.total += a47
t.total += a48
t.total += a49
t.total += a50
t.total += a51
t.total += a52
t.total += a53
t.total += a54
t.total += a55
t.total += a56
t.total += a57
t.total += a58
t.total += a59
t.total += a60
t.total += a61
t.total += a62
t.total += a63
t.total += a64
t.total += a65
t.total += a66
t.total += a67
t.total += a68
t.total += a69
t.total += a70
t.total += a71
t.total += a72
t.total += a73
t.total += a74
t.total += a75
t.total += a76
t.total += a77
t.total += a78
t.total += a79
t.total += a80
t.total += a81
t.total += a82
t.total += a83
t.total += a84
t.total += a85
t.total += a86
t.total += a87
t.total += a88
t.total += a89
t.total += a90
t.total += a91
t.total += a92
t.total += a93
t.total += a94
t.total += a95
t.total += a96
t.total += a97
t.total += a98
t.total += a99
t.total += a100
t.total += a101
t.total += a102
t.total += a103
t.total += a104
t.total += a105
t.total += a106
t.total += a107
t.total += a108
t.total += a109
t.total += a110
t.total += a111
t.total += a112
t.total += a113
t.total += a114
t.total += a115
t.total += a116
t.total += a117
t.total += a118
t.total += a119
t.total += a120
t.total += a121
t.total += a122
t.total += a123
t.total += a124
t.total += a125
t.total += a126
t.total += a127
t.total += a128
t.total += a129
t.total += a130
t.total += a131
t.total += a132
t.total += a133
t.total += a134
t.total += a135
t.total += a136
t.total += a137
t.total += a138
t.total += a139
t.total += a140
t.total += a141
t.total += a142
t.total += a143
t.total += a144
t.total += a145
t.total += a146
t.total += a147
t.total += a148
t.total += a149
t.total += a150
print(`p1 {a1}`)
print(`p2 {a2}`)
print(`p3 {a3}`)
print(`p4 {a4}`)
print(`p5 {a5}`)
print(`p6 {a6}`)
print(`p7 {a7}`)
print(`p8 {a8}`)
print(`p9 {a9}`)
print(`p10 {a10}`)
print(`p11 {a11}`)
print(`p12 {a12}`)
print(`p13 {a13}`)
print(`p14 {a14}`)
print(`p15 {a15}`)
print(`p16 {a16}`)
print(`p17 {a17}`)
print(`p18 {a18}`)
print(`p19 {a19}`)
print(`p20 {a20}`)
print(`p21 {a21}`)
print(`p22 {a22}`)
print(`p23 {a23}`)
print(`p24 {a24}`)
print(`p25 {a25}`)
print(`p26 {a26}`)
print(`p27 {a27}`)
print(`p28 {a28}`)
print(`p29 {a29}`)
print(`p30 {a30}`)
print(`p31 {a31}`)
print(`p32 {a32}`)
print(`p33 {a33}`)
print(`p34 {a34}`)
print(`p35 {a35}`)
print(`p36 {a36}`)
print(`p37 {a37}`)
print(`p38 {a38}`)
print(`p39 {a39}`)
print(`p40 {a40}`)
print(`p41 {a41}`)
print(`p42 {a42}`)
print(`p43 {a43}`)
print(`p44 {a44}`)
print(`p45 {a45}`)
print(`p46 {a46}`)
print(`p47 {a47}`)
print(`p48 {a48}`)
print(`p49 {a49}`)
print(`p50 {a50}`)
print(`p51 {a51}`)
print(`p52 {a52}`)
print(`p53 {a53}`)
print(`p54 {a54}`)
print(`p55 {a55}`)
print(`p56 {a56}`)
print(`p57 {a57}`)
print(`p58 {a58}`)
print(`p59 {a59}`)
print(`p60 {a60}`)
print(t.total)

--== RU1P_07_names_in_long_strings
-- read1 U1d guard: as RU1P_06, the names reappear only inside long strings (`[[p1]]`, `[=[p2]=]`,
-- `[==[ p3 ]] p3 ]==]`, multi-line)
local t = {total = 0}
do
	local function p1(v) return v + 1 end
	local function p2(v) return v + 2 end
	local function p3(v) return v + 3 end
	local function p4(v) return v + 4 end
	local function p5(v) return v + 5 end
	local function p6(v) return v + 6 end
	local function p7(v) return v + 7 end
	local function p8(v) return v + 8 end
	local function p9(v) return v + 9 end
	local function p10(v) return v + 10 end
	local function p11(v) return v + 11 end
	local function p12(v) return v + 12 end
	local function p13(v) return v + 13 end
	local function p14(v) return v + 14 end
	local function p15(v) return v + 15 end
	local function p16(v) return v + 16 end
	local function p17(v) return v + 17 end
	local function p18(v) return v + 18 end
	local function p19(v) return v + 19 end
	local function p20(v) return v + 20 end
	local function p21(v) return v + 21 end
	local function p22(v) return v + 22 end
	local function p23(v) return v + 23 end
	local function p24(v) return v + 24 end
	local function p25(v) return v + 25 end
	local function p26(v) return v + 26 end
	local function p27(v) return v + 27 end
	local function p28(v) return v + 28 end
	local function p29(v) return v + 29 end
	local function p30(v) return v + 30 end
	local function p31(v) return v + 31 end
	local function p32(v) return v + 32 end
	local function p33(v) return v + 33 end
	local function p34(v) return v + 34 end
	local function p35(v) return v + 35 end
	local function p36(v) return v + 36 end
	local function p37(v) return v + 37 end
	local function p38(v) return v + 38 end
	local function p39(v) return v + 39 end
	local function p40(v) return v + 40 end
	local function p41(v) return v + 41 end
	local function p42(v) return v + 42 end
	local function p43(v) return v + 43 end
	local function p44(v) return v + 44 end
	local function p45(v) return v + 45 end
	local function p46(v) return v + 46 end
	local function p47(v) return v + 47 end
	local function p48(v) return v + 48 end
	local function p49(v) return v + 49 end
	local function p50(v) return v + 50 end
	local function p51(v) return v + 51 end
	local function p52(v) return v + 52 end
	local function p53(v) return v + 53 end
	local function p54(v) return v + 54 end
	local function p55(v) return v + 55 end
	local function p56(v) return v + 56 end
	local function p57(v) return v + 57 end
	local function p58(v) return v + 58 end
	local function p59(v) return v + 59 end
	local function p60(v) return v + 60 end
end
local a1 = #t + 1
local a2 = #t + 2
local a3 = #t + 3
local a4 = #t + 4
local a5 = #t + 5
local a6 = #t + 6
local a7 = #t + 7
local a8 = #t + 8
local a9 = #t + 9
local a10 = #t + 10
local a11 = #t + 11
local a12 = #t + 12
local a13 = #t + 13
local a14 = #t + 14
local a15 = #t + 15
local a16 = #t + 16
local a17 = #t + 17
local a18 = #t + 18
local a19 = #t + 19
local a20 = #t + 20
local a21 = #t + 21
local a22 = #t + 22
local a23 = #t + 23
local a24 = #t + 24
local a25 = #t + 25
local a26 = #t + 26
local a27 = #t + 27
local a28 = #t + 28
local a29 = #t + 29
local a30 = #t + 30
local a31 = #t + 31
local a32 = #t + 32
local a33 = #t + 33
local a34 = #t + 34
local a35 = #t + 35
local a36 = #t + 36
local a37 = #t + 37
local a38 = #t + 38
local a39 = #t + 39
local a40 = #t + 40
local a41 = #t + 41
local a42 = #t + 42
local a43 = #t + 43
local a44 = #t + 44
local a45 = #t + 45
local a46 = #t + 46
local a47 = #t + 47
local a48 = #t + 48
local a49 = #t + 49
local a50 = #t + 50
local a51 = #t + 51
local a52 = #t + 52
local a53 = #t + 53
local a54 = #t + 54
local a55 = #t + 55
local a56 = #t + 56
local a57 = #t + 57
local a58 = #t + 58
local a59 = #t + 59
local a60 = #t + 60
local a61 = #t + 61
local a62 = #t + 62
local a63 = #t + 63
local a64 = #t + 64
local a65 = #t + 65
local a66 = #t + 66
local a67 = #t + 67
local a68 = #t + 68
local a69 = #t + 69
local a70 = #t + 70
local a71 = #t + 71
local a72 = #t + 72
local a73 = #t + 73
local a74 = #t + 74
local a75 = #t + 75
local a76 = #t + 76
local a77 = #t + 77
local a78 = #t + 78
local a79 = #t + 79
local a80 = #t + 80
local a81 = #t + 81
local a82 = #t + 82
local a83 = #t + 83
local a84 = #t + 84
local a85 = #t + 85
local a86 = #t + 86
local a87 = #t + 87
local a88 = #t + 88
local a89 = #t + 89
local a90 = #t + 90
local a91 = #t + 91
local a92 = #t + 92
local a93 = #t + 93
local a94 = #t + 94
local a95 = #t + 95
local a96 = #t + 96
local a97 = #t + 97
local a98 = #t + 98
local a99 = #t + 99
local a100 = #t + 100
local a101 = #t + 101
local a102 = #t + 102
local a103 = #t + 103
local a104 = #t + 104
local a105 = #t + 105
local a106 = #t + 106
local a107 = #t + 107
local a108 = #t + 108
local a109 = #t + 109
local a110 = #t + 110
local a111 = #t + 111
local a112 = #t + 112
local a113 = #t + 113
local a114 = #t + 114
local a115 = #t + 115
local a116 = #t + 116
local a117 = #t + 117
local a118 = #t + 118
local a119 = #t + 119
local a120 = #t + 120
local a121 = #t + 121
local a122 = #t + 122
local a123 = #t + 123
local a124 = #t + 124
local a125 = #t + 125
local a126 = #t + 126
local a127 = #t + 127
local a128 = #t + 128
local a129 = #t + 129
local a130 = #t + 130
local a131 = #t + 131
local a132 = #t + 132
local a133 = #t + 133
local a134 = #t + 134
local a135 = #t + 135
local a136 = #t + 136
local a137 = #t + 137
local a138 = #t + 138
local a139 = #t + 139
local a140 = #t + 140
local a141 = #t + 141
local a142 = #t + 142
local a143 = #t + 143
local a144 = #t + 144
local a145 = #t + 145
local a146 = #t + 146
local a147 = #t + 147
local a148 = #t + 148
local a149 = #t + 149
local a150 = #t + 150
t.total = 0
t.total += a1
t.total += a2
t.total += a3
t.total += a4
t.total += a5
t.total += a6
t.total += a7
t.total += a8
t.total += a9
t.total += a10
t.total += a11
t.total += a12
t.total += a13
t.total += a14
t.total += a15
t.total += a16
t.total += a17
t.total += a18
t.total += a19
t.total += a20
t.total += a21
t.total += a22
t.total += a23
t.total += a24
t.total += a25
t.total += a26
t.total += a27
t.total += a28
t.total += a29
t.total += a30
t.total += a31
t.total += a32
t.total += a33
t.total += a34
t.total += a35
t.total += a36
t.total += a37
t.total += a38
t.total += a39
t.total += a40
t.total += a41
t.total += a42
t.total += a43
t.total += a44
t.total += a45
t.total += a46
t.total += a47
t.total += a48
t.total += a49
t.total += a50
t.total += a51
t.total += a52
t.total += a53
t.total += a54
t.total += a55
t.total += a56
t.total += a57
t.total += a58
t.total += a59
t.total += a60
t.total += a61
t.total += a62
t.total += a63
t.total += a64
t.total += a65
t.total += a66
t.total += a67
t.total += a68
t.total += a69
t.total += a70
t.total += a71
t.total += a72
t.total += a73
t.total += a74
t.total += a75
t.total += a76
t.total += a77
t.total += a78
t.total += a79
t.total += a80
t.total += a81
t.total += a82
t.total += a83
t.total += a84
t.total += a85
t.total += a86
t.total += a87
t.total += a88
t.total += a89
t.total += a90
t.total += a91
t.total += a92
t.total += a93
t.total += a94
t.total += a95
t.total += a96
t.total += a97
t.total += a98
t.total += a99
t.total += a100
t.total += a101
t.total += a102
t.total += a103
t.total += a104
t.total += a105
t.total += a106
t.total += a107
t.total += a108
t.total += a109
t.total += a110
t.total += a111
t.total += a112
t.total += a113
t.total += a114
t.total += a115
t.total += a116
t.total += a117
t.total += a118
t.total += a119
t.total += a120
t.total += a121
t.total += a122
t.total += a123
t.total += a124
t.total += a125
t.total += a126
t.total += a127
t.total += a128
t.total += a129
t.total += a130
t.total += a131
t.total += a132
t.total += a133
t.total += a134
t.total += a135
t.total += a136
t.total += a137
t.total += a138
t.total += a139
t.total += a140
t.total += a141
t.total += a142
t.total += a143
t.total += a144
t.total += a145
t.total += a146
t.total += a147
t.total += a148
t.total += a149
t.total += a150
print([=[p1]=], a1)
print([==[ p2 ]] p2 ]==], a2)
print([[
p3
]], a3)
print([[p4]], a4)
print([=[p5]=], a5)
print([==[ p6 ]] p6 ]==], a6)
print([[
p7
]], a7)
print([[p8]], a8)
print([=[p9]=], a9)
print([==[ p10 ]] p10 ]==], a10)
print([[
p11
]], a11)
print([[p12]], a12)
print([=[p13]=], a13)
print([==[ p14 ]] p14 ]==], a14)
print([[
p15
]], a15)
print([[p16]], a16)
print([=[p17]=], a17)
print([==[ p18 ]] p18 ]==], a18)
print([[
p19
]], a19)
print([[p20]], a20)
print([=[p21]=], a21)
print([==[ p22 ]] p22 ]==], a22)
print([[
p23
]], a23)
print([[p24]], a24)
print([=[p25]=], a25)
print([==[ p26 ]] p26 ]==], a26)
print([[
p27
]], a27)
print([[p28]], a28)
print([=[p29]=], a29)
print([==[ p30 ]] p30 ]==], a30)
print([[
p31
]], a31)
print([[p32]], a32)
print([=[p33]=], a33)
print([==[ p34 ]] p34 ]==], a34)
print([[
p35
]], a35)
print([[p36]], a36)
print([=[p37]=], a37)
print([==[ p38 ]] p38 ]==], a38)
print([[
p39
]], a39)
print([[p40]], a40)
print([=[p41]=], a41)
print([==[ p42 ]] p42 ]==], a42)
print([[
p43
]], a43)
print([[p44]], a44)
print([=[p45]=], a45)
print([==[ p46 ]] p46 ]==], a46)
print([[
p47
]], a47)
print([[p48]], a48)
print([=[p49]=], a49)
print([==[ p50 ]] p50 ]==], a50)
print([[
p51
]], a51)
print([[p52]], a52)
print([=[p53]=], a53)
print([==[ p54 ]] p54 ]==], a54)
print([[
p55
]], a55)
print([[p56]], a56)
print([=[p57]=], a57)
print([==[ p58 ]] p58 ]==], a58)
print([[
p59
]], a59)
print([[p60]], a60)
print(t.total)

--== RU1P_08_binding_references_keep_locals
-- read1 U1d guard (correctness of binding-based wraps): the block declares > 120 locals, so wrapScopes wraps
-- every closed group; ref1..ref12 are read only near the end, through an interpolation expression, a
-- method-call object, a closure (by value and by reference), a constructor value and key, a compound and a
-- multiple assignment, a loop bound, a condition, `..` and a call argument. Wrapping any of them away would
-- turn the later read into a global (nil)
local t = {total = 0}
local D = {3, 4, "str"}
local ref1 = D[1] + 1
do
	local function parked1(v) return v .. 1 end
end
local f1_1 = #t + 101
t.total += f1_1
local f1_2 = #t + 102
t.total += f1_2
local f1_3 = #t + 103
t.total += f1_3
local f1_4 = #t + 104
t.total += f1_4
local f1_5 = #t + 105
t.total += f1_5
local f1_6 = #t + 106
t.total += f1_6
local f1_7 = #t + 107
t.total += f1_7
local f1_8 = #t + 108
t.total += f1_8
local f1_9 = #t + 109
t.total += f1_9
local f1_10 = #t + 110
t.total += f1_10
local f1_11 = #t + 111
t.total += f1_11
local ref2 = D[3] .. "x"
do
	local function parked2(v) return v .. 2 end
end
local f2_1 = #t + 201
t.total += f2_1
local f2_2 = #t + 202
t.total += f2_2
local f2_3 = #t + 203
t.total += f2_3
local f2_4 = #t + 204
t.total += f2_4
local f2_5 = #t + 205
t.total += f2_5
local f2_6 = #t + 206
t.total += f2_6
local f2_7 = #t + 207
t.total += f2_7
local f2_8 = #t + 208
t.total += f2_8
local f2_9 = #t + 209
t.total += f2_9
local f2_10 = #t + 210
t.total += f2_10
local f2_11 = #t + 211
t.total += f2_11
local ref3 = D[1] * 2
do
	local function parked3(v) return v .. 3 end
end
local f3_1 = #t + 301
t.total += f3_1
local f3_2 = #t + 302
t.total += f3_2
local f3_3 = #t + 303
t.total += f3_3
local f3_4 = #t + 304
t.total += f3_4
local f3_5 = #t + 305
t.total += f3_5
local f3_6 = #t + 306
t.total += f3_6
local f3_7 = #t + 307
t.total += f3_7
local f3_8 = #t + 308
t.total += f3_8
local f3_9 = #t + 309
t.total += f3_9
local f3_10 = #t + 310
t.total += f3_10
local f3_11 = #t + 311
t.total += f3_11
local ref4 = D[2] + 5
do
	local function parked4(v) return v .. 4 end
end
local f4_1 = #t + 401
t.total += f4_1
local f4_2 = #t + 402
t.total += f4_2
local f4_3 = #t + 403
t.total += f4_3
local f4_4 = #t + 404
t.total += f4_4
local f4_5 = #t + 405
t.total += f4_5
local f4_6 = #t + 406
t.total += f4_6
local f4_7 = #t + 407
t.total += f4_7
local f4_8 = #t + 408
t.total += f4_8
local f4_9 = #t + 409
t.total += f4_9
local f4_10 = #t + 410
t.total += f4_10
local f4_11 = #t + 411
t.total += f4_11
local ref5 = D[3]
do
	local function parked5(v) return v .. 5 end
end
local f5_1 = #t + 501
t.total += f5_1
local f5_2 = #t + 502
t.total += f5_2
local f5_3 = #t + 503
t.total += f5_3
local f5_4 = #t + 504
t.total += f5_4
local f5_5 = #t + 505
t.total += f5_5
local f5_6 = #t + 506
t.total += f5_6
local f5_7 = #t + 507
t.total += f5_7
local f5_8 = #t + 508
t.total += f5_8
local f5_9 = #t + 509
t.total += f5_9
local f5_10 = #t + 510
t.total += f5_10
local f5_11 = #t + 511
t.total += f5_11
local ref6 = D[1] - 1
do
	local function parked6(v) return v .. 6 end
end
local f6_1 = #t + 601
t.total += f6_1
local f6_2 = #t + 602
t.total += f6_2
local f6_3 = #t + 603
t.total += f6_3
local f6_4 = #t + 604
t.total += f6_4
local f6_5 = #t + 605
t.total += f6_5
local f6_6 = #t + 606
t.total += f6_6
local f6_7 = #t + 607
t.total += f6_7
local f6_8 = #t + 608
t.total += f6_8
local f6_9 = #t + 609
t.total += f6_9
local f6_10 = #t + 610
t.total += f6_10
local f6_11 = #t + 611
t.total += f6_11
local ref7 = D[2] * 3
do
	local function parked7(v) return v .. 7 end
end
local f7_1 = #t + 701
t.total += f7_1
local f7_2 = #t + 702
t.total += f7_2
local f7_3 = #t + 703
t.total += f7_3
local f7_4 = #t + 704
t.total += f7_4
local f7_5 = #t + 705
t.total += f7_5
local f7_6 = #t + 706
t.total += f7_6
local f7_7 = #t + 707
t.total += f7_7
local f7_8 = #t + 708
t.total += f7_8
local f7_9 = #t + 709
t.total += f7_9
local f7_10 = #t + 710
t.total += f7_10
local f7_11 = #t + 711
t.total += f7_11
local ref8 = D[1] + D[2]
do
	local function parked8(v) return v .. 8 end
end
local f8_1 = #t + 801
t.total += f8_1
local f8_2 = #t + 802
t.total += f8_2
local f8_3 = #t + 803
t.total += f8_3
local f8_4 = #t + 804
t.total += f8_4
local f8_5 = #t + 805
t.total += f8_5
local f8_6 = #t + 806
t.total += f8_6
local f8_7 = #t + 807
t.total += f8_7
local f8_8 = #t + 808
t.total += f8_8
local f8_9 = #t + 809
t.total += f8_9
local f8_10 = #t + 810
t.total += f8_10
local f8_11 = #t + 811
t.total += f8_11
local ref9 = D[2] - 1
do
	local function parked9(v) return v .. 9 end
end
local f9_1 = #t + 901
t.total += f9_1
local f9_2 = #t + 902
t.total += f9_2
local f9_3 = #t + 903
t.total += f9_3
local f9_4 = #t + 904
t.total += f9_4
local f9_5 = #t + 905
t.total += f9_5
local f9_6 = #t + 906
t.total += f9_6
local f9_7 = #t + 907
t.total += f9_7
local f9_8 = #t + 908
t.total += f9_8
local f9_9 = #t + 909
t.total += f9_9
local f9_10 = #t + 910
t.total += f9_10
local f9_11 = #t + 911
t.total += f9_11
local ref10 = D[1] % 2 == 1
do
	local function parked10(v) return v .. 10 end
end
local f10_1 = #t + 1001
t.total += f10_1
local f10_2 = #t + 1002
t.total += f10_2
local f10_3 = #t + 1003
t.total += f10_3
local f10_4 = #t + 1004
t.total += f10_4
local f10_5 = #t + 1005
t.total += f10_5
local f10_6 = #t + 1006
t.total += f10_6
local f10_7 = #t + 1007
t.total += f10_7
local f10_8 = #t + 1008
t.total += f10_8
local f10_9 = #t + 1009
t.total += f10_9
local f10_10 = #t + 1010
t.total += f10_10
local f10_11 = #t + 1011
t.total += f10_11
local ref11 = D[3] .. "!"
do
	local function parked11(v) return v .. 11 end
end
local f11_1 = #t + 1101
t.total += f11_1
local f11_2 = #t + 1102
t.total += f11_2
local f11_3 = #t + 1103
t.total += f11_3
local f11_4 = #t + 1104
t.total += f11_4
local f11_5 = #t + 1105
t.total += f11_5
local f11_6 = #t + 1106
t.total += f11_6
local f11_7 = #t + 1107
t.total += f11_7
local f11_8 = #t + 1108
t.total += f11_8
local f11_9 = #t + 1109
t.total += f11_9
local f11_10 = #t + 1110
t.total += f11_10
local f11_11 = #t + 1111
t.total += f11_11
local ref12 = #D
do
	local function parked12(v) return v .. 12 end
end
local f12_1 = #t + 1201
t.total += f12_1
local f12_2 = #t + 1202
t.total += f12_2
local f12_3 = #t + 1203
t.total += f12_3
local f12_4 = #t + 1204
t.total += f12_4
local f12_5 = #t + 1205
t.total += f12_5
local f12_6 = #t + 1206
t.total += f12_6
local f12_7 = #t + 1207
t.total += f12_7
local f12_8 = #t + 1208
t.total += f12_8
local f12_9 = #t + 1209
t.total += f12_9
local f12_10 = #t + 1210
t.total += f12_10
local f12_11 = #t + 1211
t.total += f12_11
print(`ref1={ref1}`)
print(ref2:upper())
local get3 = function() return ref3 end
local bump4 = function() ref4 += 1 return ref4 end
print(get3(), bump4(), ref4)
local tbl = {key = ref5, [ref6] = "six"}
print(tbl.key, tbl[ref6])
ref7 += 10
ref8, ref9 = ref9, ref8
print(ref7, ref8, ref9)
local acc = 0
for i = 1, ref1 do acc += i end
if ref10 then acc += 100 end
print(acc, "v=" ..ref11, select("#", ref12, ref12))
print(t.total)

--== RU1P_09_rev_debugname_ref_store
-- read1 U1e guard = rev_read1's R3 witness tasks/rev_read1/out/U1_debugname_ref_store.luau (sha256 f8002f42f66443d0..., program verbatim): an
-- anonymous function stored into a by-reference captured local; U1 keeps the store and printed it
-- `function callback()`, which names it (debug.info -> "callback" instead of ""). U1e = U1d + CP prints
-- `callback = function()`. bc92e7e8 9/9 x3 (dropped the store), U1d 7e42586f 3/9 x3
-- A by-reference replacement is observed only through a reader; both source functions are anonymous.
local callback = ({function() return 1 end})[1]
local readers = {function() return callback end}
callback = function() return 1 end
local selected = readers[1]()
print(debug.info(selected, "n"), selected())

--== U1_DEBUGNAME_REF_STORE
-- A by-reference replacement is observed only through a reader; both source functions are anonymous.
local callback = ({function() return 1 end})[1]
local readers = {function() return callback end}
callback = function() return 1 end
local selected = readers[1]()
print(debug.info(selected, "n"), selected())
