# Процедура для вывода таблицы умножения
import strutils

proc printMultiplicationTable(size: int = 10) =
  # Вывод заголовка таблицы
  stdout.write "    "
  for i in 1..size:
    stdout.write($i & "    ")
  stdout.write "\n"
  
  # Вывод разделителя
  stdout.write "    "
  for i in 1..size:
    stdout.write("----")
  stdout.write "\n"
  
  # Вывод строк таблицы
  for i in 1..size:
    stdout.write($i & "   ")
    for j in 1..size:
      stdout.write($(i * j) & "   ")
    stdout.write "\n"

# Пример использования
printMultiplicationTable(10)