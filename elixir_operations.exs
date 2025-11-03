# Crear una lista en Elixir
lista_original = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15]

# Filtrar la lista para obtener solo números pares
lista_filtrada = Enum.filter(lista_original, fn x -> rem(x, 2) == 0 end)

# Mapear la lista filtrada para elevar cada número al cuadrado
lista_mapeada = Enum.map(lista_filtrada, fn x -> x * x end)

# Imprimir resultados
IO.puts("Lista original: #{inspect(lista_original)}")
IO.puts("Lista filtrada (pares): #{inspect(lista_filtrada)}")
IO.puts("Lista mapeada (cuadrados de pares): #{inspect(lista_mapeada)}")

# Guardar resultados en un archivo
contenido = """
Lista original: #{inspect(lista_original)}
Lista filtrada (pares): #{inspect(lista_filtrada)}
Lista mapeada (cuadrados de pares): #{inspect(lista_mapeada)}
"""

# Generar un nombre de archivo aleatorio
nombre_archivo = "resultado_elixir_#{:rand.uniform(10000)}.txt"
File.write(nombre_archivo, contenido)

IO.puts("Resultados guardados en: #{nombre_archivo}")