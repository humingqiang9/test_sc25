use std::fs::File;
use std::io::Write;
use serde::{Serialize, Deserialize};
use rand::distributions::Alphanumeric;
use rand::{thread_rng, Rng};

#[derive(Serialize, Deserialize, Debug)]
struct User {
    name: String,
    age: u32,
}

fn main() {
    // Создаем экземпляр структуры User
    let user = User {
        name: String::from("Alice"),
        age: 30,
    };

    // Генерируем случайное имя файла
    let random_string: String = thread_rng()
        .sample_iter(&Alphanumeric)
        .take(10)
        .map(char::from)
        .collect();
    
    let filename = format!("{}.txt", random_string);
    
    // Сохраняем данные в файл
    let serialized = serde_json::to_string(&user).unwrap();
    let mut file = File::create(&filename).unwrap();
    file.write_all(serialized.as_bytes()).unwrap();
    
    println!("User data saved to file: {}", filename);
    println!("User: {:?}", user);
}

// Зависимости, которые потребуются: serde, serde_json, rand
// Для запуска: cargo add serde --features derive
//              cargo add serde_json
//              cargo add rand