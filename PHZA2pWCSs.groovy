// Groovy closure for filtering a list
def filterClosure = { predicate ->
    return { list ->
        return list.findAll(predicate)
    }
}

// Example usage:
def numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
def evenFilter = filterClosure { it % 2 == 0 }
def result = evenFilter(numbers)
println "Original list: $numbers"
println "Filtered (even numbers): $result"

// Another example - filter strings by length
def words = ["apple", "banana", "cat", "elephant", "dog"]
def longWordsFilter = filterClosure { it.length() > 4 }
def longWords = longWordsFilter(words)
println "Original words: $words"
println "Words with length > 4: $longWords"
