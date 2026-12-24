--== RDN_chain_D8_W1
-- O2 leaves used copies at its inline-depth limit. Restoring their unused
-- definitions as well repeats nested bodies exponentially (scale family dn).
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

--== RDN_unreachable_D8
-- the chain's only call is unreachable (`do return end` before it): the called copy sits in a block the structured printer skips, so it must not replace the home print (U1e.1 p1 lost one body here)
local function f1(x)
	local function f2(x)
		local function f3(x)
			local function f4(x)
				local function f5(x)
					local function f6(x)
						local function f7(x)
							local function f8(x)
								return x + 8
							end
							return f8(x + 7) * 1
						end
						return f7(x + 6) * 1
					end
					return f6(x + 5) * 1
				end
				return f5(x + 4) * 1
			end
			return f4(x + 3) * 1
		end
		return f3(x + 2) * 1
	end
	return f2(x + 1) * 1
end
do return print("dead") end
print(f1(1))
