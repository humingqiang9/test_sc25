use std::fs::File;
use std::io::Write;
use std::time::{SystemTime, UNIX_EPOCH};

fn main() {
    // Create a vector
    let mut my_vector = Vec::new();
    
    // Add elements to the vector
    my_vector.push(1);
    my_vector.push(2);
    my_vector.push(3);
    my_vector.push(4);
    my_vector.push(5);
    
    // Display the elements
    println!("Elements in the vector:");
    for (index, element) in my_vector.iter().enumerate() {
        println!("Index {}: {}", index, element);
    }
    
    // Convert vector to string for saving to file
    let vector_str = format!("{:?}", my_vector);
    
    // Generate a random filename using current timestamp
    let now = SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .expect("Time went backwards")
        .as_nanos();
    let filename = format!("vector_output_{}.txt", now);
    
    // Write vector to file
    let mut file = File::create(&filename).expect("Could not create file");
    file.write_all(vector_str.as_bytes()).expect("Could not write to file");
    
    println!("Vector saved to file: {}", filename);
}