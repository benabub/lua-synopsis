-- Common Lua tricks and patterns.

-------------------------------
--         ternary
-------------------------------
--[[
    Lua has no ternary operator.

    Use `condition` and `value_if_true` or `value_if_false`.
]]

-- print(true and "yes" or "no") -- yes
-- print(false and "yes" or "no") -- no

-- -- NB: fails if value_if_true is nil or false:
-- print(true and nil or "enything") -- enything (not nil!)

-------------------------------
--         iterate string
-------------------------------
--[[
    Strings are not arrays. Use sub() for bytes,
    or utf8.charpattern for UTF-8 characters.
]]

-- -- bytes
-- local s = "abc"
-- for i = 1, #s do
-- 	print(s:sub(i, i)) -- a b c
-- end
-- -- UTF-8 characters
-- for c in s:gmatch(utf8.charpattern) do
-- 	print(c) -- a b c
-- end

-------------------------------
--         default value
-------------------------------
--[[
    `x` or `default` returns default if `x` is nil or false.
]]

-- local function greet(name)
-- 	name = name or "anonymous"
-- 	return "hello, " .. name
-- end
-- print(greet("Alex")) -- hello, Alex
-- print(greet()) -- hello, anonymous

-------------------------------
--         skip with _
-------------------------------
--[[
    `_` is a normal variable name, but by convention
    it means "I don't care about this value".
]]

-- for _, v in ipairs({ "a", "b" }) do
-- 	print(v)
-- end
-- -- a
-- -- b

-- local _, second = some_function_with_2_returns() -- skip first return

-------------------------------
--         round to nearest
-------------------------------
--[[
    Lua has no math.round.
    Use floor(x + 0.5) to round to nearest integer.

    NB: round half up (standard rounding): 3.5 -> 4
]]

-- print(math.floor(3.4 + 0.5)) -- 3
-- print(math.floor(3.5 + 0.5)) -- 4
-- print(math.floor(3.6 + 0.5)) -- 4

-------------------------------
--         keep first return
-------------------------------
--[[
    (func()) keeps only the first return value.
    Useful when a function returns extra values.
]]

-- local function func()
-- 	return 1, 2, 3
-- end
-- print(func()) -- 1    2    3
-- print((func())) -- 1

-------------------------------
--         empty table check
-------------------------------
--[[
    next(t) == nil checks if a table is empty.
    Works for both array and hash parts.

    Do NOT use #t == 0 (only checks array part).
    Do NOT use t == {} (always false: {} creates a new table with it's own hash).
]]

-- -- WRONG:
-- local t = {}
-- print(t == {}) -- false (different tables)

-- -- RIGHT:
-- local t = {}
-- print(next(t) == nil) -- true

-- -- hash part is not empty:
-- local t = { name = "Alex" }
-- print(next(t) == nil) -- false
-- print(#t == 0) -- true (array part is empty, but table is not)

-------------------------------
--         empty table check
-------------------------------
--[[
    next(t) == nil checks if a table is empty.
    Works for both array and hash parts.
    Do NOT use #t == 0 (only checks array part).
]]

-- local t = {}
-- print(next(t) == nil) -- true

-- local t = { name = "Alex" }
-- print(next(t) == nil) -- false

-------------------------------
--         1-based cycling
-------------------------------
--[[
    To cycle through a 1-based array of size N:
    use (n - 1) % N + 1.
]]

-- local days = { "A", "B", "C" }
-- local function cycle(n)
-- 	return days[(n - 1) % #days + 1]
-- end
-- print(cycle(1)) -- A
-- print(cycle(4)) -- A
-- print(cycle(5)) -- B

-------------------------------
--         string to table
-------------------------------
--[[
    Split a string by a pattern with gmatch.
    %S+   non-space chunks.
    utf8.charpattern   all single symbols (ASCII or not)
]]

-- local function split_to_words(s)
-- 	local res = {}
-- 	for w in s:gmatch("%S+") do
-- 		res[#res + 1] = w
-- 	end
-- 	return res
-- end
-- --
-- for _, w in ipairs(split_to_words("hello world")) do
-- 	print(w)
-- end
-- -- hello
-- -- world

-- local function split_to_letters(s)
-- 	local res = {}
-- 	for w in s:gmatch(utf8.charpattern) do
-- 		res[#res + 1] = w
-- 	end
-- 	return res
-- end
-- --
-- for _, w in ipairs(split_to_letters("abc")) do
-- 	print(w)
-- end
-- -- a
-- -- b
-- -- c

-------------------------------
--         reverse in place
-------------------------------
--[[
    Algorithm O(1) space in place:
    Swap first with last, second with second-last, etc.

    Works only for the array part.
]]

-- local function reverse(t)
-- 	local n = #t
-- 	for i = 1, n // 2 do
-- 		t[i], t[n - i + 1] = t[n - i + 1], t[i]
-- 	end
-- end
-- --
-- local t = { 1, 2, 3, 4 }
-- reverse(t)
-- print(table.concat(t, " ")) -- 4 3 2 1

-------------------------------
--         append to array
-------------------------------
--[[
    `tab[#tab + 1] = v` appends without a function call.
    Faster than `table.insert(t, v)` but less readable.

    Use insert for clarity, t[#t+1] for hot loops.
]]

-- local tab = {}
-- tab[#tab + 1] = "a"
-- tab[#tab + 1] = "b"
-- print(table.concat(tab, " ")) -- a b
