use std::fs::File;
use std::io::Write;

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

    // Создаем файл с фиксированным именем, так как генерация случайного имени требует внешних зависимостей
    let filename = "user_data_1234567890.txt";
    
    // Сохраняем данные в файл в текстовом формате
    let mut file = File::create(filename).unwrap();
    let data = format!("Name: {}, Age: {}", user.name, user.age);
    file.write_all(data.as_bytes()).unwrap();
    
    println!("User data saved to file: {}", filename);
    println!("User: Name: {}, Age: {}", user.name, user.age);
}