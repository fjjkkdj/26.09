USE FoodDelivery;
GO

SELECT * FROM Заказы;

SELECT 
    Название,
    Кухня,
    Рейтинг
FROM Рестораны;

SELECT 
    Название + ' - ' + Кухня AS RestaurantInfo,
    Адрес,
    Рейтинг
FROM Рестораны
WHERE Рейтинг > 4.4
ORDER BY Рейтинг DESC;

SELECT 
    к.Имя + ' ' + к.Фамилия AS Клиент,
    з.СуммаЗаказа,
    з.СтатусЗаказа,
    р.Название AS Ресторан
FROM Заказы з
INNER JOIN Клиенты к ON з.КлиентID = к.КлиентID
INNER JOIN Рестораны р ON з.РесторанID = р.РесторанID
WHERE р.Название = 'Паста Бар';

SELECT 
    р.Название AS Ресторан,
    COUNT(з.ЗаказID) AS КоличествоЗаказов,
    AVG(з.СуммаЗаказа) AS СреднийЧек
FROM Рестораны р
LEFT JOIN Заказы з ON р.РесторанID = з.РесторанID
GROUP BY р.Название
ORDER BY КоличествоЗаказов DESC;

SELECT 
    Имя + ' ' + Фамилия AS Курьер,
    Телефон,
    Статус
FROM Курьеры
WHERE Статус = 'Active';