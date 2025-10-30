use std::fs::File;
use std::io::Write;
use std::time::{SystemTime, UNIX_EPOCH};

fn main() {
    // Crear un vector y añadir elementos
    let mut vector = Vec::new();
    vector.push("Elemento 1");
    vector.push("Elemento 2");
    vector.push("Elemento 3");
    vector.push("Elemento 4");
    vector.push("Elemento 5");

    // Mostrar los elementos del vector
    println!("Elementos del vector:");
    for (index, elemento) in vector.iter().enumerate() {
        println!("{}: {}", index, elemento);
    }

    // Generar un nombre de archivo aleatorio basado en el timestamp
    let timestamp = SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .expect("Error al obtener el tiempo")
        .as_nanos();
    let filename = format!("vector_data_{}.txt", timestamp);

    // Guardar el contenido del vector en el archivo
    let mut file = File::create(&filename)
        .expect("No se pudo crear el archivo");
    
    for (index, elemento) in vector.iter().enumerate() {
        writeln!(file, "{}: {}", index, elemento)
            .expect("No se pudo escribir en el archivo");
    }

    println!("Vector guardado en el archivo: {}", filename);
}