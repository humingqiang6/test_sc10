import random
import string
from datetime import datetime

def generar_nombre_aleatorio():
    """Genera un nombre de archivo aleatorio"""
    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    return f"vector_data_{timestamp}_{random_string}.txt"

def main():
    # Crear un vector (lista en Python) y añadir elementos
    mi_vector = []
    mi_vector.append("Elemento 1")
    mi_vector.append("Elemento 2")
    mi_vector.append("Elemento 3")
    mi_vector.append("Elemento 4")
    mi_vector.append("Elemento 5")
    
    # Mostrar los elementos del vector
    print("Elementos del vector:")
    for indice, elemento in enumerate(mi_vector):
        print(f"{indice}: {elemento}")
    
    # Generar un nombre de archivo aleatorio
    nombre_archivo = generar_nombre_aleatorio()
    
    # Guardar los elementos del vector en el archivo
    with open(nombre_archivo, 'w', encoding='utf-8') as archivo:
        for elemento in mi_vector:
            archivo.write(f"{elemento}\n")
    
    print(f"Los elementos del vector han sido guardados en: {nombre_archivo}")

if __name__ == "__main__":
    main()