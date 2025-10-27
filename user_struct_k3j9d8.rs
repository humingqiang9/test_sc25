// Структура пользователя с полями имя и возраст
struct User {
    name: String,
    age: u32,
}

fn main() {
    // Создание экземпляра структуры
    let user = User {
        name: String::from("Алексей"),
        age: 30,
    };

    // Вывод информации о пользователе
    println!("Имя: {}, Возраст: {}", user.name, user.age);

    // Сохранение в файл (для демонстрации)
    // Обычно для сериализации в Rust используются библиотеки, такие как serde
    // Но для простого примера просто сохраним текстовое представление
    use std::fs::File;
    use std::io::Write;

    let mut file = File::create("user_data.txt").expect("Не удалось создать файл");
    writeln!(file, "Имя: {}, Возраст: {}", user.name, user.age).expect("Не удалось записать в файл");
}