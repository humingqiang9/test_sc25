' VBA Macro to format an Excel sheet
Sub FormatExcelSheet()
    ' Format headers
    With Range("A1:Z1")
        .Font.Bold = True
        .Interior.Color = RGB(54, 95, 145)
        .Font.Color = RGB(255, 255, 255)
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit columns
    Columns("A:Z").AutoFit
    
    ' Format alternate rows
    Dim i As Integer
    For i = 2 To 100 Step 2
        Rows(i).Interior.Color = RGB(242, 242, 242)
    Next i
    
    ' Add borders
    With Range("A1:Z100").Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
    End With
    
    ' Format numbers in columns B-Z if they contain numbers
    Dim col As Integer
    For col = 2 To 26 ' Columns B to Z
        Columns(col).NumberFormat = "0.00"
    Next col
    
    MsgBox "Excel sheet has been formatted successfully!", vbInformation
End Sub