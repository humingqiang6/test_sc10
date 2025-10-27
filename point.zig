const std = @import("std");
const print = std.debug.print;
const ArrayList = std.ArrayList;

// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
    
    // Метод для вывода информации о точке
    pub fn display(self: Point) void {
        print("Point(x: {d}, y: {d})\n", .{ self.x, self.y });
    }
};

pub fn main() !void {
    // Создаем экземпляр структуры Point
    const point = Point{ .x = 3.5, .y = 7.2 };
    
    // Выводим информацию о точке
    point.display();
    
    // Генерируем случайное имя файла
    var seed: u64 = @truncate(@as(u128, @bitCast(std.time.nanoTimestamp())));
    var prng = std.rand.DefaultPrng.init(seed);
    const rand = prng.random();
    
    // Создаем имя файла со случайным числом
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();
    
    var filename = try std.fmt.allocPrint(allocator, "point_data_{}.dat", .{rand.int(u32)});
    
    // Открываем файл для записи
    const file = try std.fs.cwd().createFile(filename, .{});
    defer file.close();
    
    // Записываем данные точки в файл
    try file.writer().writeStruct(point);
    
    print("Point data saved to file: {s}\n", .{filename});
}