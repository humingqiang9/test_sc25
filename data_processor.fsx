open System
open System.IO

// Function to process data using pipeline
let processData data =
    data
    |> List.map (fun x -> x * 2)  // Double each element
    |> List.filter (fun x -> x > 10)  // Keep only values greater than 10
    |> List.sort  // Sort the results
    |> List.rev  // Reverse the order

// Function to save processed data to a file with random name
let saveToRandomFile data =
    let random = Random()
    let fileName = sprintf "output_%d.txt" (random.Next(10000, 99999))
    let content = data |> List.map string |> String.concat "\n"
    File.WriteAllText(fileName, content)
    printfn "Data saved to file: %s" fileName
    fileName

// Example usage
let sampleData = [1; 5; 3; 8; 12; 7; 15; 2; 20]
let processedData = sampleData |> processData
let fileName = processedData |> saveToRandomFile

printfn "Original data: %A" sampleData
printfn "Processed data: %A" processedData