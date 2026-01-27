// Função F# para processar dados com pipeline e salvar em arquivo com nome aleatório

open System
open System.IO

// Gera um nome de arquivo aleatório com extensão .txt
let generateRandomFileName () =
    let random = Random()
    let length = 8
    let chars = "abcdefghijklmnopqrstuvwxyz0123456789"
    let randomString = 
        [ for _ in 1..length -> chars.[random.Next(chars.Length)] ]
        |> String.Concat
    sprintf "%s.txt" randomString

// Processa os dados: filtra números pares, eleva ao quadrado e soma
let processData (numbers: int list) : int =
    numbers
    |> List.filter (fun x -> x % 2 = 0)
    |> List.map (fun x -> x * x)
    |> List.sum

// Salva os dados processados em um arquivo
let saveDataToFile fileName data =
    File.WriteAllText(fileName, sprintf "Dados Processados:\n%S\n\nSoma dos quadrados dos números pares: %d" data data)

// Função principal com pipeline completo
let processAndSaveData numbers =
    let processedData = processData numbers
    let fileName = generateRandomFileName ()
    saveDataToFile fileName processedData
    printfn "Arquivo '%s' criado com sucesso!" fileName
    fileName

// Exemplo de uso
[<EntryPoint>]
let main argv =
    let inputData = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10]
    printfn "Entrada: %A" inputData
    
    let result = processData inputData
    printfn "Resultado do processamento: %d" result
    
    let fileName = processAndSaveData inputData
    printfn "Caminho completo: %s" (Path.GetFullPath fileName)
    
    0