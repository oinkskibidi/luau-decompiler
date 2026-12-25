--== RD13_negative_factor_parens
-- Issue #60 (RD13): folded negative factors (`x * -10`, `x // -2`, `x / -3`,
-- `x % -4`) were parenthesized as `x * (-10)` at O1/O2 because
-- Printer:expr wrapped every negative number literal at ctxPrec >= 7.
-- Unary minus has precedence 7, tighter than `*`, `/`, `//`, `%` (6).
local function countVowels(s)
	local _, n = string.gsub(s, "[aeiou]", "")
	return n
end
local function neg(x)
	return x * -10, x // -2, x / -3, x % -4
end
print(countVowels("banana"), neg(3))

--== RD13_power_and_special_guards
-- Issue #60 guard: `(-2) ^ x` must stay parenthesized on the left of `^`,
-- and `-1/0` / `0/0` / `-(0/0)` must keep parens in multiplicative contexts.
local function f(x)
	return (-2) ^ x, x * (1 / 0), x * (-1 / 0), x / (0 / 0), x * (-(0 / 0)), -(-5)
end
print(f(3))
