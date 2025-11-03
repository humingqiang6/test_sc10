import random
import time

# 生成随机文件名
def generate_random_filename():
    random_part = random.randint(100000, 999999)
    timestamp = int(time.time())
    return f"student_data_{timestamp}_{random_part}.lua"

# 创建一个字典来存储学生成绩（模拟Lua表）
student_grades = {
    "Alice": 85,
    "Bob": 92,
    "Charlie": 78,
    "Diana": 96,
    "Eve": 88,
    "Frank": 90,
    "Grace": 84,
    "Henry": 93
}

# 计算平均分
total = sum(student_grades.values())
count = len(student_grades)
average = total / count

# 输出结果
print("学生成绩:")
for name, grade in student_grades.items():
    print(f"{name}: {grade}")

print(f"\n总分: {total}")
print(f"学生人数: {count}")
print(f"平均分: {average:.2f}")

# 生成随机文件名
filename = generate_random_filename()

# 将数据写入随机命名的.lua文件
with open(filename, "w", encoding="utf-8") as file:
    file.write("-- 学生成绩数据文件\n")
    file.write("local student_data = {\n")
    
    file.write("  grades = {\n")
    for name, grade in student_grades.items():
        file.write(f'    ["{name}"] = {grade},\n')
    file.write("  },\n")
    
    file.write(f"  total = {total},\n")
    file.write(f"  count = {count},\n")
    file.write(f"  average = {average:.2f}\n")
    file.write("}\n\nreturn student_data\n")

print(f"\n数据已保存到文件: {filename}")