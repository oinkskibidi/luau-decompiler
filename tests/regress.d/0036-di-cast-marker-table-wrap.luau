--== DI_36_cast_marker_table_wrap
--@ present_re: \{aa = (1 \+ 2|3) \+ (arg1|a), bb = (3 \+ 4|7) \+ (arg2|b), cc = (5 \+ 6|11) \+ (arg3|c), dd = (7 \+ 8|15) \+ (arg4|d), e = ""\}
-- Issue #36 (DI): deferred cast markers (`\3id\4` / `\5id\4`) were counted
-- toward a table constructor's 100-column single-line width before removal,
-- forcing a table shorter than 100 columns to wrap onto multiple lines at O0g0.
local function f(a, b, c, d)
	return {aa = (1 + 2) + a, bb = (3 + 4) + b, cc = (5 + 6) + c, dd = (7 + 8) + d, e = ""}
end
print(f(1, 2, 3, 4).aa)
