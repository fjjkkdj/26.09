USE CoffeeShop;
GO

DELETE FROM Продажи
WHERE КоличествоПроданных = 0;

SELECT * FROM Продажи WHERE ТоварID = 5;

DELETE FROM Продажи
WHERE ТоварID = 5;

BEGIN TRY
    DELETE FROM Поставщики 
    WHERE Название = 'Syrup Masters';
END TRY
BEGIN CATCH
    PRINT 'Cannot delete supplier with existing products!';
END CATCH;

DELETE FROM Товары
WHERE Статус = 'Discontinued';

UPDATE Товары SET Статус = 'Discontinued' WHERE ТоварID = 4;
DELETE FROM Товары WHERE Статус = 'Discontinued';

SELECT 
    (SELECT COUNT(*) FROM Товары) AS ТоварыCount,
    (SELECT COUNT(*) FROM Поставщики) AS ПоставщикиCount,
    (SELECT COUNT(*) FROM Сотрудники) AS СотрудникиCount,
    (SELECT COUNT(*) FROM Продажи) AS ПродажиCount;