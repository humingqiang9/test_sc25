-- Student grades data
local student_grades = {
    ["Diana"] = 96,
    ["Bob"] = 92,
    ["Eve"] = 88,
    ["Alice"] = 85,
    ["Charlie"] = 78,
}

-- Average grade
local average_grade = 87.80

-- Print results
print("Student Grades:")
for name, grade in pairs(student_grades) do
    print(name .. ": " .. grade)
end
print("\nAverage Grade: " .. average_grade)
