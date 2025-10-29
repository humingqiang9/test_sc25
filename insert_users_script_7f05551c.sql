-- SQL-скрипт для вставки данных в таблицу пользователей
-- Скрипт включает вставку данных с различными сценариями и условиями

-- Вставка пользователей с проверкой на дубликаты (если такая возможность поддерживается СУБД)
INSERT INTO users (username, email, password, first_name, last_name, age, registration_date, is_active, last_login)
SELECT * FROM (
    VALUES 
        ('user_001', 'user001@example.com', 'encrypted_password_001', 'Иван', 'Иванов', 25, '2023-01-01', TRUE, '2023-10-29 10:00:00'),
        ('user_002', 'user002@example.com', 'encrypted_password_002', 'Мария', 'Петрова', 30, '2023-01-02', TRUE, '2023-10-28 15:30:00'),
        ('user_003', 'user003@example.com', 'encrypted_password_003', 'Алексей', 'Сидоров', 22, '2023-01-03', FALSE, '2023-10-25 09:15:00'),
        ('user_004', 'user004@example.com', 'encrypted_password_004', 'Екатерина', 'Козлова', 28, '2023-01-04', TRUE, '2023-10-27 14:45:00'),
        ('user_005', 'user005@example.com', 'encrypted_password_005', 'Дмитрий', 'Морозов', 35, '2023-01-05', TRUE, '2023-10-29 08:20:00')
) AS new_users (username, email, password, first_name, last_name, age, registration_date, is_active, last_login)
WHERE NOT EXISTS (
    SELECT 1 FROM users u 
    WHERE u.username = new_users.username OR u.email = new_users.email
);

-- Вставка с использованием CASE для определения статуса на основе возраста
INSERT INTO users (username, email, password, first_name, last_name, age, registration_date, is_active, user_category)
VALUES 
    ('premium_user', 'premium@example.com', 'encrypted_password_premium', 'Премиум', 'Пользователь', 40, CURRENT_DATE, TRUE, 
     CASE 
         WHEN 40 >= 35 THEN 'senior' 
         WHEN 40 >= 18 THEN 'adult' 
         ELSE 'minor' 
     END),
    ('young_user', 'young@example.com', 'encrypted_password_young', 'Молодой', 'Пользователь', 16, CURRENT_DATE, TRUE,
     CASE 
         WHEN 16 >= 35 THEN 'senior' 
         WHEN 16 >= 18 THEN 'adult' 
         ELSE 'minor' 
     END);

-- Вставка с использованием вложенного запроса для получения дополнительной информации
INSERT INTO users (username, email, password, first_name, last_name, registration_date, is_active, referrer_id)
SELECT 
    CONCAT('referral_user_', u.id) as username,
    CONCAT('referral_', u.id, '@example.com') as email,
    'encrypted_password_referral' as password,
    CONCAT('Referral', u.id) as first_name,
    u.last_name as last_name,
    CURRENT_DATE as registration_date,
    TRUE as is_active,
    u.id as referrer_id
FROM users u 
WHERE u.is_active = TRUE 
LIMIT 3;