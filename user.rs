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

fn main() -> Result<(), Box<dyn std::error::Error>> {
    // Создаем экземпляр структуры User
    let user = User {
        name: String::from("John Doe"),
        age: 30,
    };

    // Генерируем случайное имя файла
    let random_string: String = thread_rng()
        .sample_iter(&Alphanumeric)
        .take(10)
        .map(char::from)
        .collect();
    
    let filename = format!("/workspace/user_{}.txt", random_string);
    
    // Сериализуем структуру в строку
    let user_data = format!("User {{ name: \"{}\", age: {} }}", user.name, user.age);
    
    // Записываем в файл
    let mut file = File::create(&filename)?;
    file.write_all(user_data.as_bytes())?;
    
    println!("Структура пользователя сохранена в файл: {}", filename);
    
    Ok(())
}