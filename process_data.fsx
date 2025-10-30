open System
open System.IO

// Função para gerar um nome de arquivo aleatório
let generateRandomFileName extension =
    let random = Random()
    let chars = [| '0';'1';'2';'3';'4';'5';'6';'7';'8';'9';'A';'B';'C';'D';'E';'F';'G';'H';'I';'J';'K';'L';'M';'N';'O';'P';'Q';'R';'S';'T';'U';'V';'W';'X';'Y';'Z' |]
    let randomPart = 
        let sb = System.Text.StringBuilder(8)
        for i in 0..7 do
            sb.Append(chars.[random.Next(0, chars.Length)]) |> ignore
        sb.ToString()
    sprintf "data_%s%s" randomPart extension

// Função para processar dados usando pipeline
let processData data =
    data
    |> List.map (fun x -> x * 2)  // Dobra cada elemento
    |> List.filter (fun x -> x > 10)  // Mantém apenas os maiores que 10
    |> List.sort  // Ordena os resultados
    |> List.map string  // Converte para string
    |> String.concat "\n"  // Junta com quebras de linha

// Função principal que processa os dados e salva em arquivo com nome aleatório
let processAndSaveData inputData =
    let processedData = processData inputData
    let fileName = generateRandomFileName ".txt"
    File.WriteAllText(fileName, processedData)
    printfn "Dados processados salvos em: %s" fileName
    printfn "Conteúdo do arquivo:"
    printfn "%s" processedData
    fileName

// Exemplo de uso
let sampleData = [1; 5; 3; 8; 2; 9; 4; 7; 6]
let savedFileName = processAndSaveData sampleData

printfn "\nArquivo salvo com sucesso: %s" savedFileName