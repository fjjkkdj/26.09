USE FoodDelivery;
GO

UPDATE Заказы
SET СуммаЗаказа = СуммаЗаказа * 0.9
WHERE РесторанID = (SELECT РесторанID FROM Рестораны WHERE Название = 'Бургер Хаус');

SELECT * FROM Заказы WHERE РесторанID = 3;

UPDATE Заказы
SET СтатусЗаказа = 'On the way', КурьерID = 2
WHERE ЗаказID = 3 AND СтатусЗаказа = 'Processing';

UPDATE Заказы
SET КурьерID = (SELECT КурьерID FROM Курьеры WHERE Имя = 'Алексей' AND Фамилия = 'Васильев')
WHERE КурьерID IS NULL;

UPDATE Рестораны
SET Телефон = '+7-495-444-55-66'
WHERE Название = 'Суши Мастер';

UPDATE Заказы
SET СуммаЗаказа = 1100.00
WHERE ЗаказID = 1;

UPDATE Заказы
SET КурьерID = (SELECT КурьерID FROM Курьеры WHERE Имя = 'Дмитрий' AND Фамилия = 'Никитин')
WHERE ЗаказID = 2;

SELECT 'Update completed' AS Status;
SELECT * FROM Заказы;