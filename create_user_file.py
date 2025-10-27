import json
import random
import string
from datetime import datetime

# Определяем структуру пользователя
class User:
    def __init__(self, name, age):
        self.name = name
        self.age = age

# Создаем экземпляр структуры User
user = User("Alice", 30)

# Генерируем случайное имя файла
random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
random_filename = f"user_data_{random_string}_{int(datetime.now().timestamp())}.json"

# Сохраняем данные в файл
user_data = {"name": user.name, "age": user.age}
with open(random_filename, 'w') as file:
    json.dump(user_data, file)

print(f"Структура пользователя сохранена в файл: {random_filename}")