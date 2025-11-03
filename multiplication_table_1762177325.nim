# Процедура для вывода таблицы умножения
proc printMultiplicationTable(size: int = 10) =
  ## Выводит таблицу умножения размером size x size
  # Печатаем заголовок
  stdout.write("    ")
  for i in 1..size:
    let numStr = $i
    let padding = 6 - numStr.len
    for j in 0..<padding:
      stdout.write(" ")
    stdout.write(numStr)
  echo ""
  
  # Печатаем разделитель
  stdout.write("    ")
  for i in 1..size:
    stdout.write "------"
  echo ""
  
  # Печатаем строки таблицы
  for i in 1..size:
    let iStr = $i
    let iPadding = 4 - iStr.len
    for j in 0..<iPadding:
      stdout.write(" ")
    stdout.write(iStr)
    for j in 1..size:
      let result = $(i * j)
      let padding = 6 - result.len
      for k in 0..<padding:
        stdout.write(" ")
      stdout.write(result)
    echo ""

# Пример использования
printMultiplicationTable(10)