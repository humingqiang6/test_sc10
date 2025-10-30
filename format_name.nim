import strutils, random, os

# Inicializar generador de números aleatorios
randomize()

# Función para formatear el nombre completo
proc formatFullName(firstName, lastName: string): string =
  result = firstName.capitalizeAscii & " " & lastName.capitalizeAscii

# Nombre completo de ejemplo
let fullName = formatFullName("juan", "pérez")

# Generar un nombre de archivo aleatorio
let fileName = "nombre_formateado_" & rand(10000).intToStr & ".txt"

# Guardar el nombre formateado en el archivo
writeFile(fileName, fullName)

echo "Nombre formateado guardado en: ", fileName