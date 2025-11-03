# Процедура для вывода таблицы умножения
proc printMultiplicationTable(size: int = 10) =
  # Вспомогательная функция для выравнивания текста
  proc padLeft(s: string, width: int): string =
    result = ""
    let padding = width - s.len
    if padding > 0:
      for i in 0..<padding:
        result.add(' ')
    result.add(s)
  
  # Вывод заголовка
  stdout.write(padLeft("", 3) & "|")
  for i in 1..size:
    stdout.write(padLeft($i, 4))
  stdout.write("\n")
  
  # Вывод разделителя
  stdout.write("---|")
  for i in 1..size:
    stdout.write("----")
  stdout.write("\n")
  
  # Вывод строк таблицы умножения
  for i in 1..size:
    stdout.write(padLeft($i, 3) & "|")
    for j in 1..size:
      stdout.write(padLeft($(i * j), 4))
    stdout.write("\n")

# Пример использования
printMultiplicationTable(10)