/**
 * Функция, которая фильтрует список строк по заданному предикату
 * @param strings Список строк для фильтрации
 * @param predicate Функция-предикат для определения, какие строки оставить
 * @return Отфильтрованный список строк
 */
fun filterStrings(strings: List<String>, predicate: (String) -> Boolean): List<String> {
    return strings.filter(predicate)
}

// Пример использования
fun main() {
    val strings = listOf("apple", "banana", "cherry", "date", "elderberry")
    
    // Фильтрация строк, которые начинаются с буквы 'a'
    val filtered = filterStrings(strings) { it.startsWith('a') }
    println("Строки, начинающиеся с 'a': $filtered")
    
    // Фильтрация строк, длина которых больше 5
    val longStrings = filterStrings(strings) { it.length > 5 }
    println("Строки длиной больше 5: $longStrings")
    
    // Фильтрация строк, содержащих букву 'e'
    val stringWithE = filterStrings(strings) { it.contains('e') }
    println("Строки, содержащие 'e': $stringWithE")
}