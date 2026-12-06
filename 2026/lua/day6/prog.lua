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

Graph = {}
local function AddToGraph(key, value)
    local currentValue = Graph[key]
    --print("adding",key,value)
    if(currentValue == nil) then
        Graph[key] = {}
    end
    table.insert(Graph[key], value)
    
end

-- graph
--for line in io.lines("input_debug.txt") do
for line in io.lines("input.txt") do
    local a = split(line,"-")
    local parentName = tonumber(a[1])
    local b = split(a[2],",")
    for i = 1, #b do
        local childName = tonumber(b[i])
        AddToGraph(parentName,childName)
        AddToGraph(childName,parentName)
    end
end
local test = #Graph[6]

local currentNode = 0
--find first courner
for k,v in pairs(Graph) do
    if(#v == 2) then
        currentNode = k
        break;
    end

end

local visited = {}
local generatedMap = {}

--print first row
visited[currentNode] = true
table.insert( generatedMap,{})
table.insert( generatedMap[1],currentNode)
currentNode=Graph[currentNode][1]
while true do
    visited[currentNode] = true
    table.insert(generatedMap[1], currentNode)
    for i = 1, #Graph[currentNode] do
        local newNode = Graph[currentNode][i]
        if (visited[newNode] == nil) then
            if (#Graph[newNode] ~= 4) then
                currentNode = newNode
                break;
            end
        end
    end
    if (#Graph[currentNode] == 2) then
        table.insert(generatedMap[1], currentNode)
        visited[currentNode] = true
        break;
    end
end



--add rest of rows

while true do
    table.insert(generatedMap,{})

    local prevTable = generatedMap[#generatedMap-1]
    local currentTable = generatedMap[#generatedMap]
    
    for i = 1, #prevTable do
        local tableEntry = prevTable[i]
        print("table",tableEntry)
        for conIndex = 1, #Graph[tableEntry] do
            local con = Graph[tableEntry][conIndex]
            if(visited[con] == nil) then
                print("added",con)
                table.insert(currentTable,con)
                visited[con]=true
            end
        end
    end
    print("stiff",currentTable[1])
    if(#Graph[ currentTable[1]] == 2)then
        break;
    end
end

for i = 1, #generatedMap do
    print();
    for j = 1, #generatedMap[i] do
        io.write(generatedMap[i][j])
        io.write(" ")
    end
end


local len = #generatedMap
local mid = ((len-1)/2)+1
print()
print("result",generatedMap[mid][mid])

print(len,#generatedMap[1])
print("result",generatedMap[47][30])


--print(test)
