import std/strutils
import std/random
import std/os

# Función para generar un nombre de archivo aleatorio
proc generateRandomFileName(): string =
  const chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
  var fileName = ""
  for i in 0..19:  # Genera un nombre de archivo de 20 caracteres
    fileName.add(chars[rand(chars.high)])
  fileName.add(".txt")  # Añade la extensión .txt
  return fileName

# Función para formatear un nombre completo
proc formatFullName(firstName, lastName: string): string =
  result = capitalizeAscii(firstName.strip()) & " " & capitalizeAscii(lastName.strip())

# Ejemplo de uso
let firstName = "juan"
let lastName = "pérez"
let fullName = formatFullName(firstName, lastName)

# Generar un nombre de archivo aleatorio
let randomFileName = generateRandomFileName()

# Guardar el nombre formateado en el archivo
writeFile(randomFileName, fullName)

echo "Nombre completo formateado: ", fullName
echo "Guardado en archivo: ", randomFileName