USE AAA;
GO

UPDATE Комиксы
SET Цена = Цена * 1.15
WHERE ИздательID = (SELECT ИздательID FROM Издатели WHERE Название = 'Marvel Comics');

SELECT * FROM Комиксы WHERE ИздательID = 1;

UPDATE Комиксы
SET Статус = 'Sold Out', Цена = Цена * 1.10
WHERE Название = 'Spawn #1' AND Статус = 'Active';

UPDATE Комиксы
SET ИздательID = (SELECT ИздательID FROM Издатели WHERE Название = 'DC Comics')
WHERE ИздательID IS NULL;

UPDATE Издатели
SET Телефон = '+1-555-0111'
WHERE Название = 'Marvel Comics';

UPDATE Комиксы
SET Цена = 399.99
WHERE Название = 'Spider-Man #1' AND Автор = 'Stan Lee';

UPDATE Комиксы
SET ИздательID = (SELECT ИздательID FROM Издатели WHERE Название = 'Image Comics')
WHERE Название = 'Deadpool #1' AND Автор = 'Fabian Nicieza';

SELECT 'Update completed' AS Status;
SELECT * FROM Комиксы;