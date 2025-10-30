package main

import (
    "fmt"
)

func main() {
    // Create a slice
    slice := []int{1, 2, 3}
    
    // Add elements to the slice using append
    slice = append(slice, 4)
    slice = append(slice, 5, 6, 7)
    
    // Print the updated slice
    fmt.Println("Updated slice:", slice)
}