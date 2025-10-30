package main

import (
	"fmt"
	"math/rand"
	"os"
	"time"
)

func producer(ch chan<- int, count int) {
	defer close(ch) // Fecha o canal quando a função termina
	for i := 1; i <= count; i++ {
		ch <- i // Envia o valor para o canal
		time.Sleep(time.Millisecond * 500) // Espera 500ms entre cada envio
	}
}

func consumer(ch <-chan int, results chan<- string) {
	defer close(results) // Fecha o canal de resultados quando a função termina
	var data []int
	for value := range ch { // Lê todos os valores do canal
		data = append(data, value)
	}
	
	// Cria uma string com os dados recebidos
	result := fmt.Sprintf("Dados recebidos: %v\nQuantidade: %d\n", data, len(data))
	results <- result
}

func main() {
	// Canal para comunicação entre goroutines
	dataChannel := make(chan int, 2) // Canal bufferizado com capacidade 2
	resultsChannel := make(chan string)

	// Inicia as goroutines
	go producer(dataChannel, 5)
	go consumer(dataChannel, resultsChannel)

	// Recebe o resultado do consumidor
	result := <-resultsChannel

	// Gera um nome de arquivo aleatório
	rand.Seed(time.Now().UnixNano())
	filename := fmt.Sprintf("resultado_%d.txt", rand.Intn(10000))

	// Salva o resultado em um arquivo
	err := os.WriteFile(filename, []byte(result), 0644)
	if err != nil {
		fmt.Printf("Erro ao escrever arquivo: %v\n", err)
		return
	}

	fmt.Printf("Resultado salvo no arquivo: %s\n", filename)
	fmt.Println(result)
}