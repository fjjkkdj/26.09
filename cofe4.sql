USE CoffeeShop;
GO

UPDATE Товары
SET Цена = Цена * 1.10
WHERE ПоставщикID = (SELECT ПоставщикID FROM Поставщики WHERE Название = 'Best Coffee Beans');

SELECT * FROM Товары WHERE ПоставщикID = 1;

UPDATE Товары
SET Статус = 'Out of Stock', Цена = Цена * 0.95
WHERE Наименование = 'Карамельный сироп' AND Статус = 'Available';

UPDATE Товары
SET ПоставщикID = (SELECT ПоставщикID FROM Поставщики WHERE Название = 'Syrup Masters')
WHERE ПоставщикID IS NULL;

UPDATE Поставщики
SET Телефон = '+1-555-0199'
WHERE Название = 'Syrup Masters';

UPDATE Товары
SET Цена = 200.00
WHERE Наименование = 'Латте' AND Категория = 'Кофе';

UPDATE Товары
SET ПоставщикID = (SELECT ПоставщикID FROM Поставщики WHERE Название = 'Global Coffee Traders')
WHERE Наименование = 'Эспрессо';

SELECT 'Update completed' AS Status;
SELECT * FROM Товары;