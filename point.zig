const std = @import("std");
const print = std.debug.print;

// Структура для хранения информации о точке
const Point = struct {
    x: f64,
    y: f64,
    
    // Метод для отображения точки
    fn display(self: Point) void {
        print("Point({d}, {d})\n", .{ self.x, self.y });
    }
};

pub fn main() !void {
    // Создаем экземпляр точки
    const my_point = Point{
        .x = 3.14,
        .y = 2.71,
    };
    
    // Отображаем информацию о точке
    my_point.display();
    
    // Генерируем случайное имя файла
    var prng = std.rand.DefaultPrng.init(@as(u64, @intFromPtr(&my_point)));
    var random = prng.random();
    
    var filename_buffer: [20]u8 = undefined;
    const charset = "abcdefghijklmnopqrstuvwxyz0123456789";
    
    for (filename_buffer) |*byte| {
        byte.* = charset[random.uintAtMost(usize, charset.len - 1)];
    }
    
    // Добавляем расширение .dat к имени файла
    var filename: [24]u8 = undefined;
    @memcpy(filename[0..20], &filename_buffer);
    @memcpy(filename[20..24], ".dat");
    
    // Открываем файл для записи
    const file = try std.fs.cwd().createFile(&filename, .{});
    defer file.close();
    
    // Записываем данные точки в файл
    try file.writeAll(std.mem.asBytes(&my_point));
    
    print("Point data saved to file: {s}\n", .{filename[0..24]});
}