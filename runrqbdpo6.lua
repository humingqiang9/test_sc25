-- Функция для вычисления площади круга
function circleArea(radius)
    if radius < 0 then
        error("Радиус не может быть отрицательным")
    end
    return math.pi * radius * radius
end

-- Пример использования
-- print(circleArea(5))  -- Выведет: 78.539816339745
