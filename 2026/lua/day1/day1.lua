print("Hello world")

local dict = {}


for line in io.lines("input.txt") do
    if dict[line] == nill then
            dict[line] = 1
    else
        dict[line] = dict[line]+1
    end
end


local sorted = {}
for key, value in pairs(dict) do
    table.insert(sorted,{key = key, value = value})
end

table.sort(sorted, function(a,b)
      return a.value > b.value
end)

for _,entry in ipairs(sorted) do
    print(entry.key, entry.value)
end


print("result:")
print(sorted[1].key * sorted[2].key* sorted[3].key)
