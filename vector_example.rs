use std::fs::File;
use std::io::Write;
use std::time::{SystemTime, UNIX_EPOCH};

fn main() {
    // Crear un vector y añadir elementos
    let mut mi_vector = Vec::new();
    mi_vector.push("Elemento 1");
    mi_vector.push("Elemento 2");
    mi_vector.push("Elemento 3");
    mi_vector.push("Elemento 4");
    mi_vector.push("Elemento 5");

    // Mostrar los elementos del vector
    println!("Elementos del vector:");
    for (indice, elemento) in mi_vector.iter().enumerate() {
        println!("{}: {}", indice, elemento);
    }

    // Generar un nombre de archivo aleatorio basado en la marca de tiempo
    let tiempo = SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .expect("Error al obtener la marca de tiempo")
        .as_nanos();
    
    let nombre_archivo = format!("vector_data_{}.txt", tiempo);

    // Guardar los elementos del vector en el archivo
    let mut archivo = File::create(&nombre_archivo)
        .expect("No se pudo crear el archivo");
    
    for elemento in &mi_vector {
        writeln!(archivo, "{}", elemento)
            .expect("No se pudo escribir en el archivo");
    }
    
    println!("Los elementos del vector han sido guardados en: {}", nombre_archivo);
}