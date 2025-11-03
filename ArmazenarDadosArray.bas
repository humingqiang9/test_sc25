Sub ArmazenarDadosEmArrayESalvar()
    ' Declaração de variáveis
    Dim dadosArray() As Variant
    Dim linhas As Long, colunas As Long
    Dim i As Long, j As Long
    Dim nomeArquivo As String
    Dim caminhoArquivo As String
    
    ' Definir o intervalo de dados (exemplo: A1:C10)
    Dim intervaloDados As Range
    Set intervaloDados = ActiveSheet.Range("A1:C10")
    
    ' Obter dimensões do intervalo
    linhas = intervaloDados.Rows.Count
    colunas = intervaloDados.Columns.Count
    
    ' Redimensionar o array para armazenar os dados
    ReDim dadosArray(1 To linhas, 1 To colunas)
    
    ' Preencher o array com os dados da planilha
    For i = 1 To linhas
        For j = 1 To colunas
            dadosArray(i, j) = intervaloDados.Cells(i, j).Value
        Next j
    Next i
    
    ' Gerar nome aleatório para o arquivo
    Randomize
    nomeArquivo = "Dados_" & Format(Now, "ddmmyyyy_hhmmss") & "_" & Int(Rnd() * 10000) & ".txt"
    caminhoArquivo = ThisWorkbook.Path & "\" & nomeArquivo
    
    ' Salvar dados no arquivo
    Dim fileNum As Integer
    fileNum = FreeFile
    
    Open caminhoArquivo For Output As #fileNum
    
    ' Escrever os dados do array no arquivo
    For i = 1 To linhas
        Dim linhaTexto As String
        linhaTexto = ""
        
        For j = 1 To colunas
            If j = 1 Then
                linhaTexto = dadosArray(i, j)
            Else
                linhaTexto = linhaTexto & vbTab & dadosArray(i, j)
            End If
        Next j
        
        Print #fileNum, linhaTexto
    Next i
    
    Close #fileNum
    
    ' Mostrar mensagem de confirmação
    MsgBox "Dados salvos com sucesso no arquivo: " & nomeArquivo & vbCrLf & "Caminho: " & caminhoArquivo
End Sub

Sub ExemploPreencherDados()
    ' Sub para preencher a planilha com dados de exemplo
    Dim i As Long, j As Long
    
    ' Cabeçalhos
    Cells(1, 1).Value = "Nome"
    Cells(1, 2).Value = "Idade"
    Cells(1, 3).Value = "Cidade"
    
    ' Dados de exemplo
    For i = 2 To 10
        Cells(i, 1).Value = "Pessoa " & (i - 1)
        Cells(i, 2).Value = 20 + (i * 3) Mod 50
        Cells(i, 3).Value = Choose(((i - 2) Mod 3) + 1, "São Paulo", "Rio de Janeiro", "Belo Horizonte")
    Next i
    
    MsgBox "Dados de exemplo preenchidos na planilha!"
End Sub