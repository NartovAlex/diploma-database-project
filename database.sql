DROP TABLE IF EXISTS user_achievements CASCADE;
DROP TABLE IF EXISTS achievements CASCADE;
DROP TABLE IF EXISTS transactions CASCADE;
DROP TABLE IF EXISTS users CASCADE;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    total_xp INTEGER DEFAULT 0,
    level VARCHAR(30) DEFAULT 'Новичок',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE transactions (
    transaction_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL,
    type VARCHAR(10) CHECK (type IN ('income', 'expense')),
    category VARCHAR(30) NOT NULL,
    amount DECIMAL(10, 2) NOT NULL CHECK (amount > 0),
    comment TEXT,
    transaction_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
);

CREATE TABLE achievements (
    achievement_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    required_xp INTEGER NOT NULL
);

CREATE TABLE user_achievements (
    user_id INTEGER NOT NULL,
    achievement_id INTEGER NOT NULL,
    unlocked_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (user_id, achievement_id),
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
    FOREIGN KEY (achievement_id) REFERENCES achievements(achievement_id) ON DELETE CASCADE
);

INSERT INTO users (username, email, total_xp, level) VALUES
('Иван Петров', 'ivan@mail.ru', 150, 'Экономный'),
('Мария Сидорова', 'maria@mail.ru', 45, 'Новичок'),
('Алексей Смирнов', 'alex@mail.ru', 320, 'Мастер бюджета');

INSERT INTO transactions (user_id, type, category, amount, comment) VALUES
(1, 'expense', 'Еда', 500, 'Обед в кафе'),
(1, 'income', 'Зарплата', 50000, 'ЗП за май'),
(1, 'expense', 'Транспорт', 300, 'Метро'),
(2, 'expense', 'Развлечения', 1500, 'Кино'),
(2, 'income', 'Фриланс', 10000, 'Верстка сайта'),
(3, 'expense', 'Еда', 800, 'Продукты'),
(3, 'expense', 'Транспорт', 200, 'Такси'),
(3, 'income', 'Зарплата', 75000, 'Основная работа');

INSERT INTO achievements (name, description, required_xp) VALUES
('Начинающий трекер', 'Добавил 10 транзакций', 100),
('Экономный', 'Накопил 100 XP', 100),
('Мастер бюджета', 'Достиг 250 XP', 250),
('Финансовый гуру', 'Достиг 500 XP', 500);

INSERT INTO user_achievements (user_id, achievement_id) VALUES
(1, 1), (1, 2), (3, 1), (3, 2), (3, 3);

SELECT * FROM transactions WHERE user_id = 1 AND type = 'expense' AND amount > 400;

INSERT INTO transactions (user_id, type, category, amount, comment)
VALUES (2, 'expense', 'Еда', 650, 'Ужин в ресторане');

UPDATE users SET level = 'Экономный' WHERE total_xp >= 100 AND level != 'Экономный';

DELETE FROM transactions WHERE comment = 'Тест';

SELECT u.username, t.type, t.category, t.amount, t.transaction_date
FROM users u
INNER JOIN transactions t ON u.user_id = t.user_id
ORDER BY t.transaction_date DESC;