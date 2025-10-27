import random
import struct
import os

# Определяем класс для хранения информации о точке
class Point:
    def __init__(self, x, y):
        self.x = x
        self.y = y
    
    def __str__(self):
        return f"Point(x={self.x}, y={self.y})"
    
    def to_bytes(self):
        # Преобразуем точку в байты (два числа с плавающей точкой 32-бит)
        return struct.pack('ff', self.x, self.y)

# Создаем экземпляр точки
point = Point(3.5, 7.2)
print(f"Создана точка: {point}")

# Генерируем случайное имя файла
random_filename = f"point_data_{random.randint(100000, 999999)}.dat"

# Сохраняем данные точки в файл
with open(random_filename, 'wb') as file:
    file.write(point.to_bytes())

print(f"Данные точки сохранены в файл: {random_filename}")

# Проверим, что файл был создан
if os.path.exists(random_filename):
    print(f"Файл {random_filename} успешно создан и содержит {os.path.getsize(random_filename)} байт")