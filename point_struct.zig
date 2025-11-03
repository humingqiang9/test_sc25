const std = @import("std");
const Point = struct {
    x: f32,
    y: f32,
};

pub fn main() !void {
    const point = Point{ .x = 3.5, .y = 7.2 };
    
    // Генерируем случайное имя файла
    var prng = std.rand.DefaultPrng.init(@as(u64, @intFromPtr(&point)));
    const random = prng.random();
    
    // Создаем случайное число для имени файла
    const random_num = random.uintAtMost(u32, 999999);
    var filename_buffer: [32]u8 = undefined;
    const filename = try std.fmt.bufPrint(&filename_buffer, "point_{}.txt", .{random_num});
    
    // Открываем файл для записи
    const file = try std.fs.cwd().createFile(filename, .{});
    defer file.close();
    
    // Записываем информацию о точке в файл
    try file.writer().print("Point coordinates: x = {}, y = {}\n", .{ point.x, point.y });
    
    std.debug.print("Point saved to file: {s}\n", .{filename});
}