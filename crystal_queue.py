import random
import string

class Crystal:
    def __init__(self):
        self.queue = []

    def enqueue(self, item):
        """Добавляет элемент в конец очереди."""
        self.queue.append(item)

    def dequeue(self):
        """Удаляет и возвращает элемент из начала очереди."""
        if not self.is_empty():
            return self.queue.pop(0)
        else:
            raise IndexError("dequeue from empty queue")

    def is_empty(self):
        """Проверяет, пуста ли очередь."""
        return len(self.queue) == 0

    def size(self):
        """Возвращает количество элементов в очереди."""
        return len(self.queue)

# Генерация случайного имени файла
def generate_random_filename():
    letters = string.ascii_lowercase
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}.py"

# Создание экземпляра класса Crystal
crystal_queue = Crystal()

# Сохранение класса в файл со случайным именем
random_filename = generate_random_filename()
with open(random_filename, 'w') as f:
    f.write("""
class Crystal:
    def __init__(self):
        self.queue = []

    def enqueue(self, item):
        self.queue.append(item)

    def dequeue(self):
        if not self.is_empty():
            return self.queue.pop(0)
        else:
            raise IndexError("dequeue from empty queue")

    def is_empty(self):
        return len(self.queue) == 0

    def size(self):
        return len(self.queue)
""")

print(f"Класс Crystal сохранен в файл: {random_filename}")