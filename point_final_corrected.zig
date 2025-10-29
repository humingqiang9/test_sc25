const std = @import("std");

// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
};

pub fn main() !void {
    // Создаем экземпляр точки
    const point = Point{ .x = 3.5, .y = 7.2 };
    
    // Генерируем случайное имя файла на основе текущего времени
    const timestamp = std.time.milliTimestamp();
    var filename_buffer: [64]u8 = undefined;
    const filename = try std.fmt.bufPrint(&filename_buffer, "point_{}.txt", .{timestamp});
    
    // Открываем файл для записи со случайным именем
    const file = try std.fs.cwd().createFile(filename, .{});
    defer file.close();
    
    // Форматируем данные точки
    var buffer: [64]u8 = undefined;
    const point_str = try std.fmt.bufPrint(&buffer, "Point coordinates: x={d:.2}, y={d:.2}", .{ point.x, point.y });
    
    // Записываем информацию о точке в файл
    try file.writeAll(point_str);
    
    std.debug.print("Точка сохранена в файл: {s}\n", .{filename});
    std.debug.print("Координаты точки: x={d}, y={d}\n", .{ point.x, point.y });
}