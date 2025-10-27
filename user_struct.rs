use std::fs::File;
use std::io::Write;
use std::time::{SystemTime, UNIX_EPOCH};

struct User {
    name: String,
    age: u32,
}

fn main() -> Result<(), Box<dyn std::error::Error>> {
    // Создаем экземпляр структуры User
    let user = User {
        name: String::from("Alice"),
        age: 30,
    };

    // Генерируем имя файла на основе текущего времени (для "случайности")
    let start = SystemTime::now();
    let since_the_epoch = start.duration_since(UNIX_EPOCH)
        .expect("Time went backwards");
    let timestamp = since_the_epoch.as_secs();
    let random_filename = format!("user_data_{}.txt", timestamp);
    
    // Форматируем данные вручную (без использования serde)
    let user_data = format!("{{\"name\": \"{}\", \"age\": {}}}", user.name, user.age);
    let mut file = File::create(&random_filename)?;
    file.write_all(user_data.as_bytes())?;
    
    println!("Структура пользователя сохранена в файл: {}", random_filename);
    
    Ok(())
}