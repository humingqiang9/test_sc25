' VBA function to calculate sum of cells
Function SumCells(rng As Range) As Double
    ' This function takes a range and returns the sum of all numeric values in that range
    Dim cell As Range
    Dim total As Double
    
    total = 0
    
    For Each cell In rng
        If IsNumeric(cell.Value) Then
            total = total + cell.Value
        End If
    Next cell
    
    SumCells = total
End Function

' Alternative version that accepts a range as a parameter and can be used in worksheet cells
Function WorksheetSum(InputRange As Range) As Double
    WorksheetSum = Application.WorksheetFunction.Sum(InputRange)
End Function

' Subroutine to demonstrate usage of the function
Sub ExampleUsage()
    Dim result As Double
    result = SumCells(Range("A1:A10"))
    MsgBox "Sum of A1:A10 is: " & result
End Sub