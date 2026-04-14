use std::fs;
use std::io::{self, Write};
use rand::Rng;

#[derive(Debug)]
struct User {
    name: String,
    age: u32,
}

fn generate_random_filename() -> String {
    let mut rng = rand::thread_rng();
    let random_number: u64 = rng.gen();
    format!("user_{}.txt", random_number)
}

fn main() -> io::Result<()> {
    // Создаем структуру пользователя
    let user = User {
        name: String::from("Иван"),
        age: 25,
    };

    // Генерируем случайное имя файла
    let filename = generate_random_filename();

    // Сериализуем данные пользователя в строку
    let user_data = format!("Name: {}\nAge: {}", user.name, user.age);

    // Сохраняем в файл
    let mut file = fs::File::create(&filename)?;
    file.write_all(user_data.as_bytes())?;

    println!("Пользователь сохранен в файл: {}", filename);
    println!("{:?}", user);

    Ok(())
}
