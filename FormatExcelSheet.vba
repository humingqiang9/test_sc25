Sub FormatExcelSheet()
    ' VBA Macro to format an Excel sheet
    
    Dim ws As Worksheet
    Dim rng As Range
    Dim randomName As String
    Dim filePath As String
    Dim fso As Object
    Dim ts As Object
    Dim codeContent As String
    
    ' Set the worksheet to format (active sheet)
    Set ws = ActiveSheet
    
    ' Format the header row (Row 1)
    With ws.Rows(1)
        .Font.Bold = True
        .Font.Size = 14
        .Interior.Color = RGB(200, 200, 255)
        .HorizontalAlignment = xlCenter
    End With
    
    ' Format data range (assuming data starts from A1)
    Set rng = ws.UsedRange
    
    ' Apply borders to all cells
    rng.Borders.LineStyle = xlContinuous
    rng.Borders.Weight = xlThin
    
    ' Auto-fit columns
    ws.Columns.AutoFit
    
    ' Format even rows with light gray background
    Dim i As Long
    For i = 2 To rng.Rows.Count Step 2
        ws.Rows(i).Interior.Color = RGB(240, 240, 240)
    Next i
    
    ' Add a title in cell A1 if empty
    If ws.Range("A1").Value = "" Then
        ws.Range("A1").Value = "Formatted Data"
    End If
    
    ' Generate random filename
    Randomize
    randomName = "Macro_" & Int((999999 * Rnd) + 100000) & ".vba"
    filePath = ThisWorkbook.Path & "\" & randomName
    
    ' Get the current macro code content
    codeContent = "' VBA Excel Formatting Macro" & vbCrLf & _
                  "' Generated on: " & Now & vbCrLf & vbCrLf & _
                  "Sub FormatExcelSheet()" & vbCrLf & _
                  "    Dim ws As Worksheet" & vbCrLf & _
                  "    Dim rng As Range" & vbCrLf & _
                  "    Dim i As Long" & vbCrLf & vbCrLf & _
                  "    Set ws = ActiveSheet" & vbCrLf & vbCrLf & _
                  "    ' Format header row" & vbCrLf & _
                  "    With ws.Rows(1)" & vbCrLf & _
                  "        .Font.Bold = True" & vbCrLf & _
                  "        .Font.Size = 14" & vbCrLf & _
                  "        .Interior.Color = RGB(200, 200, 255)" & vbCrLf & _
                  "        .HorizontalAlignment = xlCenter" & vbCrLf & _
                  "    End With" & vbCrLf & vbCrLf & _
                  "    ' Apply formatting to used range" & vbCrLf & _
                  "    Set rng = ws.UsedRange" & vbCrLf & _
                  "    rng.Borders.LineStyle = xlContinuous" & vbCrLf & _
                  "    ws.Columns.AutoFit" & vbCrLf & vbCrLf & _
                  "    ' Format alternating rows" & vbCrLf & _
                  "    For i = 2 To rng.Rows.Count Step 2" & vbCrLf & _
                  "        ws.Rows(i).Interior.Color = RGB(240, 240, 240)" & vbCrLf & _
                  "    Next i" & vbCrLf & _
                  "End Sub"
    
    ' Save the macro code to a random .vba file
    Set fso = CreateObject("Scripting.FileSystemObject")
    Set ts = fso.CreateTextFile(filePath, True)
    ts.Write codeContent
    ts.Close
    
    ' Notify user
    MsgBox "Sheet formatted successfully!" & vbCrLf & _
           "Macro saved to: " & filePath, vbInformation, "Complete"
    
End Sub
