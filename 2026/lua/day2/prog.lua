print("Hello world")


local f = io.open("input.txt","r")
local inString = f:read "l"
f:close()

local colors = {["r"] = 0, ["o"] =1,["y"]=2, ["g"]=3,["b"]=4,["v"]=5}
local function Run (string)
    local pos = 0
    for i = 1, #string do
        local target = string:sub(i, i)
        local targetInt = colors[target]
        print(i, target, targetInt)
        pos = pos + 1
        while (targetInt ~= pos % 6) do
            pos = pos + 1
        end
    end
    return pos
end
local pos = Run(inString)
print("part1", pos)

local count = {}
for i = 1, #inString do
    local v = inString:sub(i, i)
    if count[v] == nil then
        count[v] = 1
    else
        count[v] = count[v] + 1
    end
end
local a = "rvbgyo"
--"roygbv"
local newString = ""
for i = 1, #a do
    local char = a:sub(i,i)
    local c = count[char]
    if c == nil then
        c = 0
    end
    print(char,c)
    newString = newString .. string.rep(char, c)
end
print(newString)
local test = Run(newString)
print("part2", test)
-- print(sorted[1].key * sorted[2].key* sorted[3].key)
