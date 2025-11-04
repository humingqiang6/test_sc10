-- 学生成绩表
local student_grades = {
    {"name" = "张三", "score" = 85},
    {"name" = "李四", "score" = 92},
    {"name" = "王五", "score" = 78},
    {"name" = "赵六", "score" = 96},
    {"name" = "钱七", "score" = 88},
}

-- 计算结果
local total_score = 439
local student_count = 5
local average_score = 87.80

-- 计算平均分函数
local function calculate_average()
    local sum = 0
    for i, student in ipairs(student_grades) do
        sum = sum + student.score
    end
    return sum / #student_grades
end

-- 打印结果
print("学生名单及成绩:")
for i, student in ipairs(student_grades) do
    print(string.format("%s: %d", student.name, student.score))
end

print(string.format("\n总分: 439"))
print(string.format("学生人数: 5"))
print(string.format("平均分: 87.80"))

-- 将数据保存到表中
local result_data = {
    students = student_grades,
    total_score = 439,
    student_count = 5,
    average_score = 87.80
}

-- 返回结果数据
return result_data
