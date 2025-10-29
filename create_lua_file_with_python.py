import random
import os

# 学生成绩数据
student_grades = [
    {"name": "张三", "score": 85},
    {"name": "李四", "score": 92},
    {"name": "王五", "score": 78},
    {"name": "赵六", "score": 88},
    {"name": "孙七", "score": 95}
]

# 计算平均分
def calculate_average(grades):
    if len(grades) == 0:
        return 0
    total = sum(student["score"] for student in grades)
    return total / len(grades)

average = calculate_average(student_grades)

# 生成随机文件名
random_filename = f"student_data_{random.randint(10000, 99999)}.lua"

# 创建Lua文件内容
lua_content = f"""-- 学生成绩数据文件
local studentData = {{
"""

for student in student_grades:
    lua_content += f'    {{name = "{student["name"]}", score = {student["score"]}}},\n'

lua_content += f"""}}

local average = {average:.2f}

-- 打印成绩信息
print("学生成绩列表:")
for i, student in ipairs(studentData) do
    print("姓名: " .. student.name .. ", 成绩: " .. student.score)
end
print()
print("平均分: " .. average)

return {{students = studentData, average = average}}
"""

# 写入文件
with open(random_filename, 'w', encoding='utf-8') as file:
    file.write(lua_content)

print(f"学生成绩数据已保存到文件: {random_filename}")