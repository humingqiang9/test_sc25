// F# Program to process a list of numbers
open System

// Function to process a list of numbers
let processNumbers numbers =
    let floatNumbers = List.map float numbers
    let sum = List.sum numbers
    let average = List.average floatNumbers
    let max = List.max numbers
    let min = List.min numbers
    let squared = List.map (fun x -> x * x) numbers
    let positiveCount = List.filter (fun x -> x > 0) numbers |> List.length
    
    (sum, average, max, min, squared, positiveCount)

// Example list of numbers
let numbers = [1; -2; 3; 4; -5; 6; 7; -8; 9; 10]

// Process the numbers
let (sum, avg, maxVal, minVal, squaredList, posCount) = processNumbers numbers

// Print results
printfn "Original list: %A" numbers
printfn "Sum: %d" sum
printfn "Average: %.2f" avg
printfn "Maximum: %d" maxVal
printfn "Minimum: %d" minVal
printfn "Squared list: %A" squaredList
printfn "Count of positive numbers: %d" posCount

// Additional processing: filter positive numbers only
let positiveNumbers = List.filter (fun x -> x > 0) numbers
printfn "Positive numbers only: %A" positiveNumbers