USE FoodDelivery;
GO

DELETE FROM Заказы
WHERE СуммаЗаказа = 0;

SELECT * FROM Заказы WHERE КлиентID = 1;

DELETE FROM Заказы
WHERE КлиентID = 1 AND СтатусЗаказа = 'Delivered';

BEGIN TRY
    DELETE FROM Рестораны 
    WHERE Название = 'Паста Бар';
END TRY
BEGIN CATCH
    PRINT 'Cannot delete restaurant with existing orders!';
END CATCH;

DELETE FROM Курьеры
WHERE Статус = 'Inactive';

UPDATE Курьеры SET Статус = 'Inactive' WHERE КурьерID = 3;
DELETE FROM Курьеры WHERE Статус = 'Inactive';

SELECT 
    (SELECT COUNT(*) FROM Рестораны) AS РестораныCount,
    (SELECT COUNT(*) FROM Курьеры) AS КурьерыCount,
    (SELECT COUNT(*) FROM Клиенты) AS КлиентыCount,
    (SELECT COUNT(*) FROM Заказы) AS ЗаказыCount;