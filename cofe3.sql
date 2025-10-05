USE CoffeeShop;
GO

SELECT * FROM Товары;

SELECT 
    Наименование,
    Категория,
    Цена
FROM Товары;

SELECT 
    Наименование + ' (' + Категория + ')' AS ProductInfo,
    Цена,
    Статус
FROM Товары
WHERE Цена > 100
ORDER BY Цена DESC;

SELECT 
    т.Наименование,
    т.Категория,
    т.Цена,
    п.Название AS Поставщик
FROM Товары т
INNER JOIN Поставщики п ON т.ПоставщикID = п.ПоставщикID
WHERE п.Название = 'Best Coffee Beans';

SELECT 
    п.Название AS Поставщик,
    COUNT(т.ТоварID) AS КоличествоТоваров,
    AVG(т.Цена) AS СредняяЦена
FROM Поставщики п
LEFT JOIN Товары т ON п.ПоставщикID = т.ПоставщикID
GROUP BY п.Название
ORDER BY КоличествоТоваров DESC;

SELECT 
    Наименование,
    Категория,
    Цена,
    Статус
FROM Товары
WHERE Статус = 'Available' AND Цена IS NOT NULL;