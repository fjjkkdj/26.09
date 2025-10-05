USE AAA;
GO

INSERT INTO Издатели (Название, Страна, КонтактноеЛицо, Телефон)
VALUES
    ('Marvel Comics', 'USA', 'John Doe', '+1-555-0101'),
    ('DC Comics', 'USA', 'Jane Smith', '+1-555-0102'),
    ('Dark Horse', 'USA', 'Mike Johnson', '+1-555-0103'),
    ('Image Comics', 'USA', 'Sarah Wilson', '+1-555-0104'),
    ('Bubble Comics', 'Russia', 'Иван Петров', '+7-999-123-45-67');

INSERT INTO Комиксы (Название, Серия, Автор, Цена, ИздательID, Статус)
VALUES
    ('Spider-Man #1', 'Spider-Man', 'Stan Lee', 299.99, 1, 'Active'),
    ('Batman: Year One', 'Batman', 'Frank Miller', 499.99, 2, 'Active'),
    ('Hellboy: Seed of Destruction', 'Hellboy', 'Mike Mignola', 399.99, 3, 'Active'),
    ('Spawn #1', 'Spawn', 'Todd McFarlane', 599.99, 4, 'Sold Out'),
    ('Майор Гром', 'Майор Гром', 'Артем Габрелянов', 349.99, 5, 'Active'),
    ('Wonder Woman #1', 'Wonder Woman', 'William Moulton Marston', 459.99, 2, 'Active'),
    ('Deadpool #1', 'Deadpool', 'Fabian Nicieza', 379.99, 1, 'Active');

INSERT INTO Поставки (КомиксID, Количество, ДатаПоставки, СтоимостьПоставки)
VALUES
    (1, 50, '2024-01-15', 10000.00),
    (2, 30, '2024-01-20', 12000.00),
    (3, 25, '2024-02-01', 8000.00),
    (4, 20, '2024-02-10', 10000.00),
    (5, 100, '2024-02-15', 25000.00),
    (6, 35, '2024-03-01', 14000.00),
    (7, 40, '2024-03-05', 13000.00);

INSERT INTO Продажи (КомиксID, КоличествоПроданных, ДатаПродажи, ОбщаяСтоимость)
VALUES
    (1, 15, '2024-01-20', 4499.85),
    (2, 10, '2024-01-25', 4999.90),
    (4, 20, '2024-02-15', 11999.80),
    (5, 45, '2024-02-20', 15749.55),
    (6, 12, '2024-03-05', 5519.88),
    (7, 18, '2024-03-10', 6839.82);

SELECT 'Издатели' AS TableName, COUNT(*) AS Task1 FROM Издатели
UNION ALL
SELECT 'Комиксы', COUNT(*) FROM Комиксы
UNION ALL
SELECT 'Поставки', COUNT(*) FROM Поставки
UNION ALL
SELECT 'Продажи', COUNT(*) FROM Продажи;