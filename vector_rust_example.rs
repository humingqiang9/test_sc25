// Este archivo contiene un ejemplo de cómo crear un vector en Rust, añadir elementos,
// mostrarlos y guardarlos en un archivo con nombre aleatorio.
//
// Para ejecutar este código, necesitarías tener Rust instalado:
// 1. Instala Rust: curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh
// 2. Compila: rustc vector_rust_example.rs -o vector_program
// 3. Ejecuta: ./vector_program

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

// Este programa:
// 1. Crea un vector vacío
// 2. Añade 5 elementos al vector
// 3. Muestra cada elemento con su índice
// 4. Genera un nombre de archivo único basado en la marca de tiempo
// 5. Guarda el contenido del vector en un archivo con ese nombre
// 6. Muestra un mensaje confirmando el nombre del archivo guardado