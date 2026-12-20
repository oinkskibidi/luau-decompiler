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
