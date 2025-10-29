-- SQL-запрос для вставки данных в таблицу пользователей
INSERT INTO users (username, email, password, first_name, last_name, date_of_birth, gender, phone, address, created_at, updated_at)
VALUES
    ('user1', 'user1@example.com', 'hashed_password_1', 'Иван', 'Петров', '1990-05-15', 'M', '+71234567890', 'г. Москва, ул. Примерная, д. 1', NOW(), NOW()),
    ('user2', 'user2@example.com', 'hashed_password_2', 'Мария', 'Сидорова', '1988-11-23', 'F', '+71234567891', 'г. Санкт-Петербург, ул. Образцовая, д. 2', NOW(), NOW()),
    ('user3', 'user3@example.com', 'hashed_password_3', 'Алексей', 'Кузнецов', '1995-02-28', 'M', '+71234567892', 'г. Новосибирск, ул. Тестовая, д. 3', NOW(), NOW());

-- Запрос для вставки одного пользователя
INSERT INTO users (username, email, password, first_name, last_name, created_at, updated_at)
VALUES ('user4', 'user4@example.com', 'hashed_password_4', 'Елена', 'Волкова', NOW(), NOW());