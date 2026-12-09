--[[
    Functions are first-class values in Lua.
    They can be stored in variables, passed as arguments,
    and returned from other functions.
]]

-------------------------------
--         declaration
-------------------------------
--[[
    Two forms:

    local function name() ... end   -- local (preferred)
    function name() ... end         -- global (avoid)

    NB: always use `local` unless you really need a global.
]]

-- local function add(a, b)
-- 	return a + b
-- end
-- --
-- print(add(2, 3)) -- 5

-------------------------------
--         arguments
-------------------------------
--[[
    Arguments are LOCAL by default (they are parameters).
    Reassigning a parameter does NOT create a global.
]]

-- local function greet(name)
-- 	name = name or "anonymous" -- no need `local` - it's already local
-- 	return "hello, " .. name
-- end
-- --
-- print(greet("Alex")) -- hello, Alex
-- print(greet()) -- hello, anonymous

-- -- DANGER: var in function: no `local`, no parameter -> becomes global after call!
-- local function bad()
-- 	name = "Alex" -- GLOBAL variable
-- end
-- --
-- bad()
-- print(name) -- Alex (global!)

-------------------------------
--         multiple returns
-------------------------------
--[[
    A function can return several values.
    Only the FIRST value is kept if you wrap the call in ().
]]

-- local function minmax(a, b)
-- 	return a, b
-- end
-- --
-- print(minmax(3, 5)) -- 3    5
-- print((minmax(3, 5))) -- 3 (first only)

-------------------------------
--         varargs (...)
-------------------------------
--[[
    `...` collects extra arguments as a list.

    `{...}` to pack them into a table.

    `select("#", ...)` to count them.
]]

-- local function sum(...) -- multiple args
-- 	local s = 0
-- 	for _, v in ipairs({ ... }) do -- table packing
-- 		s = s + v
-- 	end
-- 	return s
-- end
-- --
-- print(sum(1, 2, 3, 4)) -- 10

-- local function count(...)
-- 	return select("#", ...)
-- end
-- --
-- print(count(1, 2, 3)) -- 3
-- print(count("a", nil, 5)) -- 3 (nil тоже считается!)
-- print(count()) -- 0

-------------------------------
--         anonymous functions
-------------------------------
--[[
    Functions can be defined inline without a name.
    Useful as callbacks and arguments.
]]

-- local double = function(x)
-- 	return x * 2
-- end
-- --
-- print(double(5)) -- 10

-- -- as an argument:
-- local function apply(tab, func)
-- 	for i, v in ipairs(tab) do
-- 		tab[i] = func(v)
-- 	end
-- end
-- --
-- local t = { 1, 2, 3 }
-- apply(t, function(x)
-- 	return x * 2
-- end)
-- --
-- for _, v in ipairs(t) do
-- 	print(v)
-- end
-- -- 2
-- -- 4
-- -- 6

-------------------------------
--         methods (:)
-------------------------------
--[[
    `function t:name()` is sugar for `function t.name(self)`.
    `:` passes the table as the first argument (self).

    By default usable only for string type methods.
    Tables need methods defined manually.
]]

-- -- for string
-- local s = "abc"
-- print(s:reverse()) -- cba

-- -- creating custom method for 1 table
-- local t = { value = 10 }
-- --
-- function t:get()
-- 	return self.value
-- end
-- --
-- print(t:get()) -- 10
-- print(t.get(t)) -- 10 (same)

-------------------------------
--         closures
-------------------------------
--[[
    A function can capture variables from its outer scope (upvalues).
    The captured variable lives as long as the function does.
]]

-- local function counter()
-- 	local count = 0
-- 	return function()
-- 		count = count + 1
-- 		return count
-- 	end
-- end
-- --
-- local c = counter()
-- print(c()) -- 1
-- print(c()) -- 2
-- print(c()) -- 3

-------------------------------
--         recursion
-------------------------------
--[[
    For a local recursive function, declare it with
    `local function` (not `local f = function`),
    so the name is visible inside the body.
]]

-- local function fact(n)
-- 	if n <= 1 then
-- 		return 1
-- 	end
-- 	return n * fact(n - 1)
-- end
-- --
-- print(fact(5)) -- 120
