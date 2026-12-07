print("Hello world")

local function split(str, separator)
    local result = {}
    local start = 1

    while true do
        local pos = string.find(str, separator, start, true)

        if not pos then
            table.insert(result, string.sub(str, start))
            break
        end

        table.insert(result, string.sub(str, start, pos - 1))
        start = pos + #separator
    end

    return result
end

local function ConvertNumbers(str)
    local values = split(str,",")
    return {x = tonumber(values[1]),y = tonumber(values[2])}
end

local values = {}
local target = "SHOVEL"
local changes = true
local loops = 0
while values[target] == nil do
    loops = loops +1
    --for line in io.lines("input_debug.txt") do
    for line in io.lines("input.txt") do
        local words = split(line, " ")
        local key = words[1]
        local third = words[3]
        if (values[key] ~= nil) then
            --pass
        elseif (third == "at") then
            local point = ConvertNumbers(words[4])
            values[key] = point
            print("at", key)
        elseif (third == "between") then
            local value1 = values[words[4]]
            local value2 = values[words[6]]
            if (value1 ~= nil and value2 ~= nil) then
                local betweenX = value2.x + ((value1.x - value2.x) / 2)
                local betweenY = value2.y + ((value1.y - value2.y) / 2)
                values[key] = { x = betweenX, y = betweenY }
                print("between", key)
            end
        else --offset
            local offsetTarget = values[words[5]]
            local offsetNum = ConvertNumbers(words[3])
            if (offsetTarget ~= nil) then
                values[key] = { x = offsetTarget.x + offsetNum.x, y = offsetTarget.y + offsetNum.y }
                print("offset", key)
                print(offsetNum.x, offsetNum.y)
            end
        end
    end
end

for key, value in pairs(values) do
    print(key, value.x, value.y)
end
print("loops",loops)
print("Result", values[target].x, values[target].y)
