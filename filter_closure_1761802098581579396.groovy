// Замыкание Groovy для фильтрации списка
def filterClosure = { list, condition ->
    return list.findAll(condition)
}

// Пример использования
def numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
def evenNumbers = filterClosure(numbers) { it % 2 == 0 }
println "Четные числа: ${evenNumbers}"

def words = ["apple", "banana", "cherry", "date", "elderberry"]
def longWords = filterClosure(words) { it.length() > 5 }
println "Слова длиннее 5 символов: ${longWords}"

// Альтернативное использование замыкания как отдельной функции
def isPositive = { number -> number > 0 }
def positiveNumbers = filterClosure([-2, -1, 0, 1, 2, 3], isPositive)
println "Положительные числа: ${positiveNumbers}"
