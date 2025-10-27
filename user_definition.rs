// Структура Rust для пользователя с полями имя и возраст
struct User {
    name: String,
    age: u32,
}

// Пример создания экземпляра структуры
fn create_user(name: String, age: u32) -> User {
    User { name, age }
}

fn main() {
    let user = create_user("Alice".to_string(), 30);
    println!("User created: {}, {}", user.name, user.age);
}