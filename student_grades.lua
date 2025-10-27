-- Lua script to store student grades in a table and calculate average
local student_grades = {
    ["Alice"] = 85,
    ["Bob"] = 92,
    ["Charlie"] = 78,
    ["Diana"] = 96,
    ["Eve"] = 88
}

-- Function to calculate average grade
function calculate_average(grades)
    local total = 0
    local count = 0
    
    for name, grade in pairs(grades) do
        total = total + grade
        count = count + 1
    end
    
    if count == 0 then
        return 0
    else
        return total / count
    end
end

-- Calculate the average
local average_grade = calculate_average(student_grades)

-- Print the results
print("Student Grades:")
for name, grade in pairs(student_grades) do
    print(name .. ": " .. grade)
end

print("\nAverage Grade: " .. string.format("%.2f", average_grade))

-- Save the table and average to a file
local math_random = require("math").random
math.randomseed(os.time())

-- Generate a random filename
local random_name = "grades_output_" .. math_random(10000, 99999) .. ".lua"

-- Write the data to the file
local file = io.open(random_name, "w")
if file then
    file:write("-- Student grades data\n")
    file:write("local student_grades = {\n")
    for name, grade in pairs(student_grades) do
        file:write("    [\"" .. name .. "\"] = " .. grade .. ",\n")
    end
    file:write("}\n\n")
    file:write("-- Average grade\n")
    file:write("local average_grade = " .. string.format("%.2f", average_grade) .. "\n\n")
    file:write("-- Print results\n")
    file:write("print(\"Student Grades:\")\n")
    file:write("for name, grade in pairs(student_grades) do\n")
    file:write("    print(name .. \": \" .. grade)\n")
    file:write("end\n")
    file:write("print(\"\\nAverage Grade: \" .. average_grade)\n")
    
    file:close()
    print("\nData saved to: " .. random_name)
else
    print("Error: Could not create file " .. random_name)
end