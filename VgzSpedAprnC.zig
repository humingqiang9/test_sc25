const std = @import("std");

// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
};

pub fn main() !void {
    // Создаем экземпляр точки
    const point = Point{ .x = 3.5, .y = 7.2 };
    
    // Генерируем случайное имя файла
    var random_name: [16]u8 = undefined;
    std.crypto.random.bytes(&random_name);
    
    // Преобразуем байты в допустимое имя файла
    var filename: [32]u8 = undefined;
    var i: usize = 0;
    var j: usize = 0;
    while (j < filename.len - 4 and i < random_name.len) {
        const b = random_name[i];
        if ((b >= 'a' and b <= 'z') or (b >= 'A' and b <= 'Z') or (b >= '0' and b <= '9')) {
            filename[j] = b;
            j += 1;
        }
        i += 1;
    }
    filename[j] = '.';
    filename[j + 1] = 't';
    filename[j + 2] = 'x';
    filename[j + 3] = 't';
    
    // Открываем файл для записи со случайным именем
    const file = try std.fs.cwd().createFile(filename[0..j+4], .{});
    defer file.close();
    
    // Форматируем данные точки
    var buffer: [64]u8 = undefined;
    const point_str = try std.fmt.bufPrint(&buffer, "Point coordinates: x={d:.2}, y={d:.2}", .{ point.x, point.y });
    
    // Записываем информацию о точке в файл
    try file.writeAll(point_str);
    
    std.debug.print("Точка сохранена в файл: {s}\\n", .{filename[0..j+4]});
    std.debug.print("Координаты точки: x={d}, y={d}\\n", .{ point.x, point.y });
}