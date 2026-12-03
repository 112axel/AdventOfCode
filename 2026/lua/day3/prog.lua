print("Hello world")


local map = {}
-- generate map
--for line in io.lines("input_debug.txt") do
for line in io.lines("input.txt") do
    local newList = {}
    for i = 1, #line do
        local char = line:sub(i,i)
        print("char",char)
        table.insert(newList,char == "#")
    end
    
    table.insert(map,newList)
end

local boxSum =0


for currentY = 1,#map-1 do
    for currentX = 1, #map[currentY]-1 do
        local s = "."
        if (map[currentY][currentX]) then
            s = "#"
            local searchTotal = 0
            for searchY = currentY+1, #map do
                for searchX = currentX+1, #map[searchY] do
                    if (map[currentY][searchX] and map[searchY][currentX] and map[searchY][searchX]) then
                        if((currentX - searchX) == (currentY -searchY)) then
                            searchTotal = searchTotal + 1
                            print("box found 1:", currentY, searchX, "2:", searchY, currentX, "3:", searchY, searchX)
                        end
                    end
                end
            end
            boxSum = boxSum + searchTotal
            print(currentX, currentY, searchTotal)
        end
        --print(currentX, currentY)
        io.write(s)
    end
    print()
end

print("total", boxSum)
