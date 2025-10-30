open System

let generateRandomFileName extension =
    let random = Random()
    let chars = [| '0';'1';'2';'3';'4';'5';'6';'7';'8';'9';'A';'B';'C';'D';'E';'F';'G';'H';'I';'J';'K';'L';'M';'N';'O';'P';'Q';'R';'S';'T';'U';'V';'W';'X';'Y';'Z' |]
    let randomPart = 
        let sb = System.Text.StringBuilder(8)
        for i in 0..7 do
            sb.Append(chars.[random.Next(0, chars.Length)]) |> ignore
        sb.ToString()
    sprintf "data_%s%s" randomPart extension

let fileName = generateRandomFileName ".txt"
printfn "Nome do arquivo gerado: %s" fileName