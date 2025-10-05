USE AAA;
GO

DELETE FROM Продажи
WHERE КоличествоПроданных = 0;

SELECT * FROM Продажи 
WHERE КомиксID = 4;

DELETE FROM Продажи
WHERE КомиксID = 4;

BEGIN TRY
    DELETE FROM Издатели 
    WHERE Название = 'Dark Horse';
END TRY
BEGIN CATCH
    PRINT 'Cannot delete publisher with existing comics!';
END CATCH;

DELETE FROM Комиксы
WHERE Статус = 'Discontinued';

UPDATE Комиксы SET Статус = 'Discontinued' WHERE КомиксID = 3;
DELETE FROM Комиксы WHERE Статус = 'Discontinued';

SELECT 
    (SELECT COUNT(*) FROM Комиксы) AS КомиксыCount,
    (SELECT COUNT(*) FROM Издатели) AS ИздателиCount,
    (SELECT COUNT(*) FROM Поставки) AS ПоставкиCount,
    (SELECT COUNT(*) FROM Продажи) AS ПродажиCount;