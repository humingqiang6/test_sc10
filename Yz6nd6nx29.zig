// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
};

// Функция для создания новой точки
fn createPoint(x: f32, y: f32) Point {
    return Point{ .x = x, .y = y };
}

// Пример использования
pub fn main() void {
    // Создаем точку
    var point = createPoint(3.5, 7.2);
    
    // Выводим информацию о точке
    std.debug.print("Point coordinates: x = {}, y = {}\n", .{ point.x, point.y });
}

const std = @import("std");