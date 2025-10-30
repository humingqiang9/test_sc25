// Closure em Groovy para manipular coleções
def numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

// Exemplo 1: Usando closure para filtrar números pares
def evenNumbers = numbers.findAll { it % 2 == 0 }
println "Números pares: $evenNumbers"

// Exemplo 2: Usando closure para dobrar os valores
def doubledNumbers = numbers.collect { it * 2 }
println "Números dobrados: $doubledNumbers"

// Exemplo 3: Usando closure para somar todos os elementos
def sum = numbers.inject(0) { acc, val -> acc + val }
println "Soma total: $sum"

// Exemplo 4: Usando closure para transformar e filtrar simultaneamente
def squaredEvens = numbers.findAll { it % 2 == 0 }.collect { it ** 2 }
println "Quadrados dos números pares: $squaredEvens"

// Exemplo 5: Criando um closure reutilizável
def multiplyBy = { factor -> return { number -> number * factor } }
def multiplyByThree = multiplyBy(3)
def result = numbers.collect(multiplyByThree)
println "Números multiplicados por 3: $result"
