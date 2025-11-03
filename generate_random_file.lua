-- 生成随机文件名的函数
local function generate_random_filename()
    local random_part = math.random(100000, 999999)
    local timestamp = os.time()
    return "student_data_" .. timestamp .. "_" .. random_part .. ".lua"
end

-- 创建一个Lua表来存储学生成绩
local student_grades = {
    ["Alice"] = 85,
    ["Bob"] = 92,
    ["Charlie"] = 78,
    ["Diana"] = 96,
    ["Eve"] = 88,
    ["Frank"] = 90,
    ["Grace"] = 84,
    ["Henry"] = 93
}

-- 计算平均分
local total = 0
local count = 0

for name, grade in pairs(student_grades) do
    total = total + grade
    count = count + 1
end

local average = total / count

-- 输出结果
print("学生成绩:")
for name, grade in pairs(student_grades) do
    print(name .. ": " .. grade)
end

print("\n总分: " .. total)
print("学生人数: " .. count)
print("平均分: " .. string.format("%.2f", average))

-- 将结果保存到表中
local result = {
    grades = student_grades,
    total = total,
    count = count,
    average = average
}

-- 生成随机文件名
local filename = generate_random_filename()

-- 将数据写入随机命名的文件
local file = io.open(filename, "w")
if file then
    file:write("-- 学生成绩数据文件\n")
    file:write("local student_data = {\n")
    
    file:write("  grades = {\n")
    for name, grade in pairs(student_grades) do
        file:write(string.format("    [\"%s\"] = %d,\n", name, grade))
    end
    file:write("  },\n")
    
    file:write(string.format("  total = %d,\n", total))
    file:write(string.format("  count = %d,\n", count))
    file:write(string.format("  average = %.2f\n", average))
    file:write("}\n\nreturn student_data\n")
    
    file:close()
    print("\n数据已保存到文件: " .. filename)
else
    print("无法创建文件: " .. filename)
end