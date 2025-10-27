package main

import (
	"fmt"
	"sync"
)

func printNumber(num int, wg *sync.WaitGroup) {
	defer wg.Done() // 在函数结束时调用Done()
	fmt.Println(num)
}

func main() {
	var wg sync.WaitGroup
	
	// 启动10个协程，每个协程打印一个数字
	for i := 1; i <= 10; i++ {
		wg.Add(1) // 增加WaitGroup计数器
		go printNumber(i, &wg)
	}
	
	// 等待所有协程完成
	wg.Wait()
}