-- 创建一个Lua表来存储学生成绩
local student_grades = {
    ["Alice"] = 85,
    ["Bob"] = 92,
    ["Charlie"] = 78,
    ["Diana"] = 96,
    ["Eve"] = 88
}

-- 计算平均分
local total = 0
local count = 0

for name, grade in pairs(student_grades) do
    total = total + grade
    count = count + 1
end

local average = total / count

-- 打印结果
print("学生成绩:")
for name, grade in pairs(student_grades) do
    print(name .. ": " .. grade)
end

print("平均分: " .. average)

-- 将表和平均分保存到另一个Lua文件
local file_content = {
    grades = student_grades,
    average = average
}

-- 生成随机文件名
local random_name = ""
local chars = "abcdefghijklmnopqrstuvwxyz0123456789"
math.randomseed(os.time())
for i = 1, 10 do
    random_name = random_name .. chars:sub(math.random(1, #chars), math.random(1, #chars))
end

local filename = random_name .. ".lua"

-- 写入文件
local file = io.open(filename, "w")
if file then
    file:write("-- 学生成绩数据\n")
    file:write("return {\n")
    file:write("  grades = {\n")
    for name, grade in pairs(student_grades) do
        file:write("    [\"" .. name .. "\"] = " .. grade .. ",\n")
    end
    file:write("  },\n")
    file:write("  average = " .. average .. "\n")
    file:write("}\n")
    file:close()
    print("数据已保存到文件: " .. filename)
else
    print("无法创建文件: " .. filename)
end