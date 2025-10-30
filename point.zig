const std = @import("std");
const print = std.debug.print;
const ArrayList = std.ArrayList;

// Структура для хранения информации о точке
const Point = struct {
    x: f64,
    y: f64,
    name: []const u8 = "Point",
    
    // Метод для вывода информации о точке
    pub fn display(self: Point) void {
        print("Point {s}: ({d}, {d})\n", .{ self.name, self.x, self.y });
    }
};

pub fn main() !void {
    // Создаем экземпляр структуры точки
    var point = Point{ .x = 10.5, .y = 20.3, .name = "MyPoint" };
    
    // Выводим информацию о точке
    point.display();
    
    // Генерируем случайное имя файла
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();
    
    var random_name = ArrayList(u8).init(allocator);
    defer random_name.deinit();
    
    try random_name.appendSlice("point_data_");
    
    // Добавляем случайные числа к имени файла
    var i: usize = 0;
    while (i < 8) : (i += 1) {
        const random_digit = std.crypto.random.intRangeAtMost(u8, 0, 9);
        try random_name.append('0' + random_digit);
    }
    try random_name.appendSlice(".dat");
    
    // Открываем файл для записи
    const file = try std.fs.cwd().createFile(random_name.items, .{});
    defer file.close();
    
    // Записываем данные точки в файл
    try file.writer().writeStruct(point);
    
    print("Point data saved to file: {s}\n", .{random_name.items});
}