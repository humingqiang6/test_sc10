' VBA Macro to Format an Excel Sheet
Sub FormatExcelSheet()
    Dim ws As Worksheet
    Dim lastRow As Long
    Dim lastCol As Long
    Dim dataRange As Range
    
    ' Set the worksheet (change as needed)
    Set ws = ThisWorkbook.Worksheets("Sheet1")
    
    ' Clear existing formatting
    ws.Cells.ClearFormats
    ws.Cells.ClearContents
    
    ' Set header row
    ws.Range("A1").Value = "ID"
    ws.Range("B1").Value = "Name"
    ws.Range("C1").Value = "Date"
    ws.Range("D1").Value = "Amount"
    
    ' Format header row
    With ws.Range("A1:D1")
        .Font.Bold = True
        .Font.Size = 12
        .Interior.Color = RGB(41, 98, 133)
        .Font.Color = RGB(255, 255, 255)
        .HorizontalAlignment = xlCenter
        .VerticalAlignment = xlCenter
        .RowHeight = 25
    End With
    
    ' Add sample data (10 rows)
    For i = 2 To 11
        ws.Cells(i, 1).Value = i - 1
        ws.Cells(i, 2).Value = "Item " & (i - 1)
        ws.Cells(i, 3).Value = Date - (12 - i)
        ws.Cells(i, 4).Value = Round(Rnd() * 1000, 2)
    Next i
    
    ' Find the last used cell
    lastRow = ws.Cells(ws.Rows.Count, ws.Columns.Count).End(xlUp).Row
    lastCol = ws.Cells(lastRow, ws.Columns.Count).End(xlToLeft).Column
    
    ' Set data range
    Set dataRange = ws.Range(ws.Cells(1, 1), ws.Cells(lastRow, lastCol))
    
    ' Apply table formatting
    With dataRange
        .Borders.LineStyle = xlContinuous
        .Borders.Color = RGB(192, 192, 192)
        .Borders.Weight = xlThin
    End With
    
    ' Format number column
    ws.Columns("D:D").NumberFormat = "$#,##0.00"
    
    ' Auto-fit columns
    ws.Columns("A:D").AutoFit
    
    ' Freeze top row
    ws.Range("A2").Select
    ActiveWindow.FreezePanes = True
    
    ' Add a title
    ws.Range("A1:D1").Merge
    ws.Range("A1").Value = "SAMPLE DATA REPORT"
    ws.Range("A1").Font.Size = 16
    
    MsgBox "Sheet formatted successfully!", vbInformation
End Sub
