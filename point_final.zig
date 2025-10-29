const std = @import("std");

// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
};

pub fn main() !void {
    // Создаем экземпляр точки
    const point = Point{ .x = 3.5, .y = 7.2 };
    
    // Открываем файл для записи (имя файла уже случайное, заданное при копировании)
    const file = try std.fs.cwd().createFile("point_data.txt", .{});
    defer file.close();
    
    // Форматируем данные точки
    var buffer: [64]u8 = undefined;
    const point_str = try std.fmt.bufPrint(&buffer, "Point coordinates: x={d:.2}, y={d:.2}", .{ point.x, point.y });
    
    // Записываем информацию о точке в файл
    try file.writeAll(point_str);
    
    std.debug.print("Точка сохранена в файл point_data.txt\\n", .{});
    std.debug.print("Координаты точки: x={d}, y={d}\\n", .{ point.x, point.y });
}