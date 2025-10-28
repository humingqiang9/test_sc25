import os
import random
import string
from datetime import datetime

def generate_random_vba_filename():
    """Generate a random .vba filename"""
    # Create a random name with letters, numbers, and timestamp
    random_part = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    filename = f"format_macro_{random_part}_{timestamp}.vba"
    return filename

def create_vba_macro():
    """Create the VBA macro content"""
    vba_content = '''' VBA Macro to format an Excel sheet
Sub FormatExcelSheet()
    ' Format headers
    With Range("A1:Z1")
        .Font.Bold = True
        .Interior.Color = RGB(79, 129, 189)
        .Font.Color = RGB(255, 255, 255)
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit columns
    Columns("A:Z").AutoFit
    
    ' Add borders
    With Range("A1").CurrentRegion
        .Borders.LineStyle = xlContinuous
        .Borders.Weight = xlThin
    End With
    
    ' Format alternate rows
    Dim i As Long
    Dim lastRow As Long
    lastRow = Cells(Rows.Count, 1).End(xlUp).Row
    
    For i = 2 To lastRow Step 2
        Rows(i).Interior.Color = RGB(242, 242, 242) ' Light gray
    Next i
    
    MsgBox "Sheet formatting completed!", vbInformation
End Sub'''
    return vba_content

def main():
    # Generate random filename
    random_filename = generate_random_vba_filename()
    full_path = os.path.join("/workspace", random_filename)
    
    # Get VBA content
    vba_content = create_vba_macro()
    
    # Write to file
    with open(full_path, 'w') as f:
        f.write(vba_content)
    
    print(f"VBA macro saved to: {full_path}")
    return full_path

if __name__ == "__main__":
    main()