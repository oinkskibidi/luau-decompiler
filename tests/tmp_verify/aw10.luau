--== R092_RC_AW10_call_site_identity
local function run(n)
    local caller = debug.info(1, "f")
    local answer
    do
        local x = n
        local function bump()
            print("caller", debug.info(2, "f") == caller)
            x += 6
            return x
        end
        answer = bump() + x
    end
    return answer
end
print("site", run(2))
