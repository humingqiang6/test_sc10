# Процедура для вывода таблицы умножения

proc printMultiplicationTable(size: int = 10) =
  ## Выводит таблицу умножения от 1 до size
  for i in 1..size:
    for j in 1..size:
      stdout.write(i * j)
      if j < size:
        stdout.write("\t")
    stdout.write("\n")

# Основная программа
when isMainModule:
  echo "Таблица умножения (10x10):"
  echo "--------------------------"
  printMultiplicationTable(10)
