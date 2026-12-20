--== NestedRecords160_chain_and_sibling
-- Only the inner records are finished when their parent reads them. Preserve
-- the outer sibling, the leaf identity and the single-result vararg field.
local function wrap(x)
	return {first = {second = {third = {fourth = {fifth = {sixth = {seventh = {eighth = {
		ninth = {tenth = {eleventh = {twelfth = x}}}}}}}}}}}}
end
local function pair(...)
	return {left = {inner = {value = ...}}, right = select(2, ...)}
end
local x = {}
local t = wrap(x)
local p = pair(x, 42)
print(t.first.second.third.fourth.fifth.sixth.seventh.eighth.ninth.tenth.eleventh.twelfth == x)
print(p.left.inner.value == x, p.right, #p.left.inner)
