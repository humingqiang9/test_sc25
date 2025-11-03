# Function to solve quadratic equation ax^2 + bx + c = 0
function solve_quadratic(a::Float64, b::Float64, c::Float64)
    # Calculate discriminant
    discriminant = b^2 - 4*a*c
    
    if discriminant > 0
        # Two real roots
        root1 = (-b + sqrt(discriminant)) / (2*a)
        root2 = (-b - sqrt(discriminant)) / (2*a)
        return ("Two real roots", root1, root2)
    elseif discriminant == 0
        # One real root
        root = -b / (2*a)
        return ("One real root", root, root)
    else
        # Complex roots
        real_part = -b / (2*a)
        imaginary_part = sqrt(-discriminant) / (2*a)
        return ("Complex roots", complex(real_part, imaginary_part), complex(real_part, -imaginary_part))
    end
end

# Example usage
println("Example: solving x^2 - 5x + 6 = 0")
result = solve_quadratic(1.0, -5.0, 6.0)
println(result)

println("\nExample: solving x^2 - 2x + 1 = 0")
result = solve_quadratic(1.0, -2.0, 1.0)
println(result)

println("\nExample: solving x^2 + 1 = 0")
result = solve_quadratic(1.0, 0.0, 1.0)
println(result)