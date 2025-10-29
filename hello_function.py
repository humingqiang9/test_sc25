import tempfile
import os

def hello_world():
    print('Привет, мир!')

# Создаем временный файл со случайным именем
with tempfile.NamedTemporaryFile(mode='w', suffix='.py', delete=False, dir='/workspace') as temp_file:
    temp_file.write("def hello_world():\n    print('Привет, мир!')\n\n# Вызов функции\nhello_world()\n")
    temp_filename = temp_file.name

print(f"Функция сохранена в файл: {temp_filename}")