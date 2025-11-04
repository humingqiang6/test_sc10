import random
import string
import os

# 学生成绩数据
student_grades = [
    {"name": "张三", "score": 85},
    {"name": "李四", "score": 92},
    {"name": "王五", "score": 78},
    {"name": "赵六", "score": 96},
    {"name": "钱七", "score": 88}
]

# 计算平均分
total_score = sum(student["score"] for student in student_grades)
student_count = len(student_grades)
average_score = total_score / student_count

# 生成随机文件名
random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.lua'

# 生成Lua文件内容
lua_content = '''-- 学生成绩表
local student_grades = {
'''

for student in student_grades:
    lua_content += f'    {{name = "{student["name"]}", score = {student["score"]}}},\n'

lua_content += '''}
'''

lua_content += f'''
-- 计算结果
local total_score = {total_score}
local student_count = {student_count}
local average_score = {average_score:.2f}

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

print(string.format("\\n总分: {total_score}"))
print(string.format("学生人数: {student_count}"))
print(string.format("平均分: {average_score:.2f}"))

-- 将数据保存到表中
local result_data = {{
    students = student_grades,
    total_score = {total_score},
    student_count = {student_count},
    average_score = {average_score:.2f}
}}

-- 返回结果数据
return result_data
'''

# 写入文件
with open(f'/workspace/{random_filename}', 'w', encoding='utf-8') as f:
    f.write(lua_content)

print(f"已生成随机命名的Lua文件: {random_filename}")