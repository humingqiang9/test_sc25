def sumList(numbers: List[Int]): Int = {
  numbers.foldLeft(0)(_ + _)
}

// Пример использования:
// val result = sumList(List(1, 2, 3, 4, 5))
// println(result) // Выведет: 15
