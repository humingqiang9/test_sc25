package main

import (
	"fmt"
)

func printNumber(num int, ch chan int) {
	ch <- num  // 将数字发送到通道
}

func main() {
	ch := make(chan int)
	
	// 启动10个协程，每个协程打印一个数字
	for i := 1; i <= 10; i++ {
		go printNumber(i, ch)
	}
	
	// 接收并打印所有数字
	for i := 0; i < 10; i++ {
		num := <-ch
		fmt.Println(num)
	}
}