// F# Program to process a list of numbers

// Function to calculate sum of numbers
let sumNumbers numbers = 
    List.sum numbers

// Function to calculate average of numbers
let averageNumbers numbers =
    if List.isEmpty numbers then
        0.0
    else
        (List.sum numbers |> float) / (List.length numbers |> float)

// Function to find the maximum number
let maxNumber numbers =
    if List.isEmpty numbers then
        None
    else
        Some (List.max numbers)

// Function to find the minimum number
let minNumber numbers =
    if List.isEmpty numbers then
        None
    else
        Some (List.min numbers)

// Function to filter even numbers
let evenNumbers numbers =
    List.filter (fun x -> x % 2 = 0) numbers

// Function to filter odd numbers
let oddNumbers numbers =
    List.filter (fun x -> x % 2 <> 0) numbers

// Main processing function
let processNumbers numbers =
    printfn "Original list: %A" numbers
    printfn "Sum: %d" (sumNumbers numbers)
    printfn "Average: %.2f" (averageNumbers numbers)
    
    match maxNumber numbers with
    | Some max -> printfn "Maximum: %d" max
    | None -> printfn "Maximum: No elements"
    
    match minNumber numbers with
    | Some min -> printfn "Minimum: %d" min
    | None -> printfn "Minimum: No elements"
    
    printfn "Even numbers: %A" (evenNumbers numbers)
    printfn "Odd numbers: %A" (oddNumbers numbers)
    
    // Return processed results
    (sumNumbers numbers, averageNumbers numbers, maxNumber numbers, minNumber numbers, evenNumbers numbers, oddNumbers numbers)

// Example usage with a sample list
let sampleNumbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10; 15; 20]
let results = processNumbers sampleNumbers

// Save results to a text representation
let resultsText = sprintf "Processing Results:\nOriginal List: %A\nSum: %d\nAverage: %.2f\nMax: %A\nMin: %A\nEven Numbers: %A\nOdd Numbers: %A" 
                    sampleNumbers 
                    (fst (results |> fun (a, _, _, _, _, _) -> a))
                    (results |> fun (_, b, _, _, _, _) -> b)
                    (results |> fun (_, _, c, _, _, _) -> c)
                    (results |> fun (_, _, _, d, _, _) -> d)
                    (results |> fun (_, _, _, _, e, _) -> e)
                    (results |> fun (_, _, _, _, _, f) -> f)

printfn "\nResults text:\n%s" resultsText