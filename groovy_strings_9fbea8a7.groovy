// Ejemplo de cadenas interpoladas en Groovy

def nombre = "Mundo"
def edad = 25
def precio = 19.99
def ciudad = "Madrid"

// Interpolación básica con $
def saludo = "Hola, $nombre!"
println saludo

// Interpolación con expresiones dentro de ${}
def mensaje = "Tengo $edad años y vivo en $ciudad"
println mensaje

// Expresiones matemáticas en interpolación
def calculo = "El doble de mi edad es ${edad * 2}"
println calculo

// Formateo de números
def precioFormateado = "El precio es \$${String.format('%.2f', precio)}"
println precioFormateado

// Interpolación con métodos
def mayusculas = "Mi nombre en mayúsculas: ${nombre.toUpperCase()}"
println mayusculas

// Lista e interpolación
def frutas = ["manzana", "banana", "naranja"]
def listaFrutas = "Mis frutas favoritas: ${frutas.join(', ')}"
println listaFrutas

// Multilinea con interpolación
def descripcion = """
Nombre: $nombre
Edad: $edad
Ciudad: $ciudad
Precio: $precio
"""
println descripcion
