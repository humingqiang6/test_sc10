Function CalcularIVA(importe As Double, Optional tasa_iva As Double = 0.19) As Double
    ' Esta función calcula el IVA sobre un importe dado
    ' Parámetros:
    ' - importe: valor sobre el cual se calculará el IVA
    ' - tasa_iva: tasa de IVA (por defecto 19%)
    ' Retorna: el valor del IVA calculado
    
    CalcularIVA = importe * tasa_iva
End Function

Function CalcularTotalConIVA(importe As Double, Optional tasa_iva As Double = 0.19) As Double
    ' Esta función calcula el total incluyendo el IVA
    ' Parámetros:
    ' - importe: valor base sin IVA
    ' - tasa_iva: tasa de IVA (por defecto 19%)
    ' Retorna: el valor total incluyendo IVA
    
    Dim iva As Double
    iva = importe * tasa_iva
    CalcularTotalConIVA = importe + iva
End Function

Sub EjemploUsoIVA()
    ' Subrutina de ejemplo para demostrar cómo usar las funciones
    
    Dim importe_base As Double
    Dim iva As Double
    Dim total As Double
    
    importe_base = 1000 ' Ejemplo de importe base
    
    iva = CalcularIVA(importe_base)
    total = CalcularTotalConIVA(importe_base)
    
    Debug.Print "Importe base: " & importe_base
    Debug.Print "IVA (19%): " & iva
    Debug.Print "Total con IVA: " & total
End Sub