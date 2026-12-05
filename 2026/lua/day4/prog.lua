print("Hello world")



local function TestLine(target,pattern)
    for i = 1, #target do
        local index = ((i-1)%string.len(pattern))+1

        local targetChar = target:sub(i,i)
        local patternChar = pattern:sub(index,index)
        print(pattern,index, targetChar, patternChar)
        if (patternChar == "?") then
            patternChar = targetChar
            pattern = pattern:sub(1,index-1).. targetChar .. pattern:sub(index+1)
            print("pattern changed", pattern,targetChar)
        end

        local a= (targetChar ~= patternChar) and targetChar ~= "?"
        if (a) then
            return false
        end
    end
    return true
end


--generate base 6 number convert to colors
--create all combinations of ? to char and run them thru checker and pick lowest

local sum = 0
-- generate map
--for line in io.lines("input_debug.txt") do
for line in io.lines("input.txt") do
    print("------------------")
    for i = 1, #line do
        print("______new run with",i)
        local testStr = line:sub(1, i)
        if (TestLine(line, testStr)) then
            print("found pattern", testStr)
            sum = sum + i
            break
        end
    end
end

print("sum", sum)
