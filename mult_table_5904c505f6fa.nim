# Процедура для вывода таблицы умножения
proc printMultiplicationTable(size: int = 10) =
  # Вывод заголовка
  stdout.write("   |")
  for i in 1..size:
    let numStr = $i
    stdout.write(numStr)
    for _ in 1..(5 - numStr.len()):
      stdout.write(" ")
  echo ""
  
  # Вывод разделителя
  stdout.write("---|")
  for i in 1..size:
    stdout.write("----")
  echo ""
  
  # Вывод строк таблицы
  for i in 1..size:
    let iStr = $i
    stdout.write(iStr)
    for _ in 1..(4 - iStr.len()):
      stdout.write(" ")
    stdout.write("|")
    for j in 1..size:
      let product = $(i * j)
      stdout.write(product)
      for _ in 1..(5 - product.len()):
        stdout.write(" ")
    echo ""

# Пример использования
printMultiplicationTable(10)