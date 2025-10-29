const std = @import("std");
const print = std.debug.print;
const ArrayList = std.ArrayList;

// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
    
    // Метод для преобразования точки в строку
    pub fn toString(self: Point) [64]u8 {
        var buffer: [64]u8 = undefined;
        _ = std.fmt.bufPrint(&buffer, "Point({d:.2}, {d:.2})", .{ self.x, self.y }) catch {
            return "Point(0.00, 0.00)";
        };
        return buffer;
    }
};

pub fn main() !void {
    // Создаем экземпляр точки
    const point = Point{ .x = 3.5, .y = 7.2 };
    
    // Генерируем случайное имя файла
    var random_name: [16]u8 = undefined;
    const random_bytes = std.crypto.random.bytes;
    random_bytes(&random_name);
    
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
    filename[j + 4] = 0;
    
    // Открываем файл для записи
    const file = try std.fs.cwd().createFile(filename[0..j+4], .{});
    defer file.close();
    
    // Записываем информацию о точке в файл
    try file.writeAll(point.toString()[0..14]); // длина строки "Point(3.50, 7.20)" = 14
    
    print("Точка сохранена в файл: {s}\n", .{filename[0..j+4]});
    print("Координаты точки: x={d}, y={d}\n", .{ point.x, point.y });
}