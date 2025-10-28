/**
 * Функция для фильтрации списка строк
 * @param list Список строк для фильтрации
 * @param predicate Условие фильтрации строк
 * @return Отфильтрованный список строк
 */
fun filterStrings(list: List<String>, predicate: (String) -> Boolean): List<String> {
    return list.filter(predicate)
}

// Пример использования
fun main() {
    val strings = listOf("apple", "banana", "cherry", "date", "elderberry")
    
    // Фильтрация строк, длина которых больше 5 символов
    val filtered = filterStrings(strings) { it.length > 5 }
    println("Строки с длиной больше 5: $filtered")
    
    // Фильтрация строк, начинающихся на 'a'
    val filtered2 = filterStrings(strings) { it.startsWith('a') }
    println("Строки, начинающиеся на 'a': $filtered2")
    
    // Фильтрация строк, содержащих букву 'e'
    val filtered3 = filterStrings(strings) { it.contains('e') }
    println("Строки, содержащие букву 'e': $filtered3")
}