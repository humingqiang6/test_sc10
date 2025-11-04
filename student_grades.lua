-- Lua表存储学生成绩
local student_grades = {
    {name = "张三", score = 85},
    {name = "李四", score = 92},
    {name = "王五", score = 78},
    {name = "赵六", score = 96},
    {name = "钱七", score = 88}
}

-- 计算平均分
local total_score = 0
local student_count = #student_grades

for i, student in ipairs(student_grades) do
    total_score = total_score + student.score
end

local average_score = total_score / student_count

-- 打印结果
print("学生名单及成绩:")
for i, student in ipairs(student_grades) do
    print(string.format("%s: %d", student.name, student.score))
end

print(string.format("\n总分: %d", total_score))
print(string.format("学生人数: %d", student_count))
print(string.format("平均分: %.2f", average_score))

-- 将数据保存到表中
local result_data = {
    students = student_grades,
    total_score = total_score,
    student_count = student_count,
    average_score = average_score
}

-- 返回结果数据
return result_data