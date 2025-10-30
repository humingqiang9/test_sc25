import random
import string
import os

# 创建一个字典来模拟Lua表存储学生成绩
student_grades = {
    "Alice": 85,
    "Bob": 92,
    "Charlie": 78,
    "Diana": 96,
    "Eve": 88
}

# 计算平均分
total = sum(student_grades.values())
count = len(student_grades)
average = total / count

# 打印结果
print("学生成绩:")
for name, grade in student_grades.items():
    print(f"{name}: {grade}")

print(f"平均分: {average}")

# 生成随机文件名
random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
filename = f"{random_name}.lua"

# 将数据写入Lua格式的文件
with open(filename, 'w', encoding='utf-8') as file:
    file.write("-- 学生成绩数据\n")
    file.write("return {\n")
    file.write("  grades = {\n")
    for name, grade in student_grades.items():
        file.write(f"    [\"{name}\"] = {grade},\n")
    file.write("  },\n")
    file.write(f"  average = {average}\n")
    file.write("}\n")

print(f"数据已保存到文件: {filename}")

# 验证文件内容
print("\n生成的Lua文件内容:")
with open(filename, 'r', encoding='utf-8') as file:
    print(file.read())