--== S015_SR1_02_vararg_param_names__old
-- read1 RD3: named parameters of a vararg function (base: `local function R(arg1, ...)`)
--@ configs: O0g2 O1g2 O2g2
--@ present: local function R(ok, ...)
--@ present: return ok, tostring((...))
--@ absent: arg1
local function R(ok, ...)
	if ok then
		return ok, ...
	end
	return ok, tostring((...))
end
print(R(true, 3), R(false, "e"))

--== S015_SR1_02_vararg_param_names__new_proposed
-- Proposed only: observed k54 text; no approved replacement found.
--@ configs: O2g2
--@ present: return ok, (tostring((...)))
--@ present: local function R(ok, ...)
--@ absent: arg1

-- read1 RD3: named parameters of a vararg function (base: `local function R(arg1, ...)`)
local function R(ok, ...)
	if ok then
		return ok, ...
	end
	return ok, tostring((...))
end
print(R(true, 3), R(false, "e"))

--== S018_ST_R6_SR1_02_trusted_tostring_tail__old
-- R6 / RD15: read1's SR1_02 at O2g2 -- no write can replace tostring, so no truncation parens around the tail call
--@ configs: O2g2
--@ present: return ok, tostring((...))
--@ absent: (tostring(
local function R(ok, ...)
	if ok then
		return ok, ...
	end
	return ok, tostring((...))
end
print(R(true, 3), R(false, "e"))

--== S018_ST_R6_SR1_02_trusted_tostring_tail__new_proposed
-- Proposed only: observed k54 text; no approved replacement found.
--@ configs: O2g2
--@ present: return ok, (tostring((...)))

-- R6 / RD15: read1's SR1_02 at O2g2 -- no write can replace tostring, so no truncation parens around the tail call
local function R(ok, ...)
	if ok then
		return ok, ...
	end
	return ok, tostring((...))
end
print(R(true, 3), R(false, "e"))

--== S018_ST_R6_trusted_surfaces__old
-- R6: untouched single-result builtins in a return tail, a call-argument tail and a constructor tail (O2 makes them fixed-result)
--@ configs: O1g2 O2g2
--@ present: return ok, tostring(v)
--@ present: print(a, math.max(a, b))
--@ present: {a, type(b)}
--@ absent: (tostring(v))
--@ absent: (math.max(a, b))
--@ absent: (type(b))
local function R(ok, v) return ok, tostring(v) end
local function P(a, b) print(a, math.max(a, b)) return {a, type(b)} end
local V = {1, 2}
print(R(true, V[1]))
local t = P(V[1], V[2])
print(#t, t[2])

--== S018_ST_R6_trusted_surfaces__new_proposed
-- Proposed only: observed k54 text; no approved replacement found.
--@ configs: O2g2
--@ present: return ok, (tostring(v))
--@ present: print(a, (math.max(a, b)))
--@ present: local t = {a, (type(b))}

-- R6: untouched single-result builtins in a return tail, a call-argument tail and a constructor tail (O2 makes them fixed-result)
local function R(ok, v) return ok, tostring(v) end
local function P(a, b) print(a, math.max(a, b)) return {a, type(b)} end
local V = {1, 2}
print(R(true, V[1]))
local t = P(V[1], V[2])
print(#t, t[2])

--== S018_ST_R6_per_library_granularity__old
-- R6 (informational, granularity as in fix_f's predicate): string.upper replaced, math untouched -> only string keeps parens
--@ configs: O2g2
--@ present: print(a, math.max(a, b))
--@ present: (string.upper(s))
string.upper = function(s) return s, s end
local function P(a, b, s) print(a, math.max(a, b)) return a, (string.upper(s)) end
local V = {1, 2, "x"}
print(P(V[1], V[2], V[3]))

--== S018_ST_R6_per_library_granularity__new_proposed
-- Proposed only: observed k54 text; no approved replacement found.
--@ configs: O2g2
--@ present: print(a, (math.max(a, b)))
--@ present: (string.upper(s))

-- R6 (informational, granularity as in fix_f's predicate): string.upper replaced, math untouched -> only string keeps parens
string.upper = function(s) return s, s end
local function P(a, b, s) print(a, math.max(a, b)) return a, (string.upper(s)) end
local V = {1, 2, "x"}
print(P(V[1], V[2], V[3]))

--== S018_ST_R7_ctor_layout_near_100__old
-- R7: a trusted constructor tail must not change the flat/multi-line layout (97-char constructor stays on one line, as in k9)
--@ configs: O2g2
--@ present: return {alpha, beta, gamma, delta, epsilon, zeta, alpha + beta, gamma + delta, epsilon * zeta, type(xx)}
function mk(alpha, beta, gamma, delta, epsilon, zeta, xx)
	return {alpha, beta, gamma, delta, epsilon, zeta, alpha + beta, gamma + delta, epsilon * zeta, type(xx)}
end
local V = {1, 2, 3, 4, 5, 6, "s"}
local t = mk(V[1], V[2], V[3], V[4], V[5], V[6], V[7])
print(#t, t[10])

--== S018_ST_R7_ctor_layout_near_100__new_proposed
-- Proposed only: observed k54 text; no approved replacement found.
--@ configs: O2g2
--@ present: return {alpha, beta, gamma, delta, epsilon, zeta, alpha + beta, gamma + delta, epsilon * zeta, (type(xx))}

-- R7: a trusted constructor tail must not change the flat/multi-line layout (97-char constructor stays on one line, as in k9)
function mk(alpha, beta, gamma, delta, epsilon, zeta, xx)
	return {alpha, beta, gamma, delta, epsilon, zeta, alpha + beta, gamma + delta, epsilon * zeta, type(xx)}
end
local V = {1, 2, 3, 4, 5, 6, "s"}
local t = mk(V[1], V[2], V[3], V[4], V[5], V[6], V[7])
print(#t, t[10])

--== S020_SR1_17_closure_value_local_keeps_name__old
-- read1 backlog RDB1: a debug local that starts after a constructor's item stores / a closure's CAPTUREs (or AT
-- a `local function`'s closure) keeps its source name when the register held another variable (probe BLP05_nested_if_closure_value,
-- work/bl/probes/p1_kinds.luau; a66c09b7 and k5 reuse the old variable).
--@ configs: O0g2 O1g2
--@ present: local function getter()
--@ present: print(getter())
--@ absent: function v1()
local CT = {0, 0, 0}
local KC = 0
local function K(k) KC += 1 return k end
local function main(a)
	CT[K(1)] += a
	if a > 0 then
		local getter = function() return a * 10 end
		print(getter())
	end
	return CT[1]
end
print(main(2), main(-1))

--== S020_SR1_17_closure_value_local_keeps_name__new
-- read1 backlog RDB1: a debug local that starts after a constructor's item stores / a closure's CAPTUREs (or AT
-- a `local function`'s closure) keeps its source name when the register held another variable (probe BLP05_nested_if_closure_value,
-- work/bl/probes/p1_kinds.luau; a66c09b7 and k5 reuse the old variable).
--@ configs: O0g2 O1g2
-- (read1 CP: the source function is anonymous, so the faithful form is the anonymous one)
--@ present: local getter = function()
--@ present: print(getter())
--@ absent: function v1()
local CT = {0, 0, 0}
local KC = 0
local function K(k) KC += 1 return k end
local function main(a)
	CT[K(1)] += a
	if a > 0 then
		local getter = function() return a * 10 end
		print(getter())
	end
	return CT[1]
end
print(main(2), main(-1))

--== S021_SY04_runtime_vector_constructor_inlined_is_guarded__old
-- SY03's program where O1 without debug names inlines the single-use locals: the guard is a cast
--@ configs: O1g0 O1g1
--@ present: (3 :: any) * (vector.create(1, 2, 3) + vector.create(4, 5, 6)).Y
local v = vector.create(1, 2, 3)
local w = vector.create(4, 5, 6)
print(3 * (v + w).Y)

--== S021_SY04_runtime_vector_constructor_inlined_is_guarded__new_proposed
-- Proposed only: observed k54 text; no approved replacement found.
--@ configs: O1g0 O1g1
--@ present: local v1: any = vector.create(1, 2, 3)
--@ present: local v2: any = vector.create(4, 5, 6)
--@ present: print(3 * (v1 + v2).Y)

-- SY03's program where O1 without debug names inlines the single-use locals: the guard is a cast
local v = vector.create(1, 2, 3)
local w = vector.create(4, 5, 6)
print(3 * (v + w).Y)

