-- 生成随机命名的Lua文件并保存学生成绩数据

-- 引入随机数生成器
math.randomseed(os.time())

-- 生成随机文件名
local randomFileName = "student_data_" .. math.random(10000, 99999) .. ".lua"

-- 学生成绩表
local studentGrades = {
    {name = "张三", score = 85},
    {name = "李四", score = 92},
    {name = "王五", score = 78},
    {name = "赵六", score = 88},
    {name = "孙七", score = 95}
}

-- 计算平均分函数
function calculateAverage(grades)
    local total = 0
    local count = 0
    
    for i, student in ipairs(grades) do
        total = total + student.score
        count = count + 1
    end
    
    if count > 0 then
        return total / count
    else
        return 0
    end
end

-- 计算平均分
local average = calculateAverage(studentGrades)

-- 创建文件并写入数据
local file = io.open(randomFileName, "w")
if file then
    file:write("-- 学生成绩数据文件\n")
    file:write("local studentData = {\n")
    
    for i, student in ipairs(studentGrades) do
        file:write("    {name = \"" .. student.name .. "\", score = " .. student.score .. "},\n")
    end
    
    file:write("}\n")
    file:write("local average = " .. string.format("%.2f", average) .. "\n")
    file:write("\n-- 打印成绩信息\n")
    file:write("print(\"学生成绩列表:\")\n")
    file:write("for i, student in ipairs(studentData) do\n")
    file:write("    print(\"姓名: \" .. student.name .. \", 成绩: \" .. student.score)\n")
    file:write("end\n")
    file:write("print(\"\\n平均分: \" .. average)\n")
    file:write("\nreturn {students = studentData, average = average}\n")
    
    file:close()
    print("学生成绩数据已保存到文件: " .. randomFileName)
else
    print("无法创建文件: " .. randomFileName)
end