USE AAA;
GO

SELECT * FROM Комиксы;

SELECT 
    Название,
    Автор,
    Цена
FROM Комиксы;

SELECT 
    Название + ' - ' + Автор AS ComicInfo,
    Цена,
    Статус
FROM Комиксы
WHERE Цена > 400
ORDER BY Цена DESC;

SELECT 
    к.Название,
    к.Автор,
    к.Цена,
    и.Название AS Издатель
FROM Комиксы к
INNER JOIN Издатели и ON к.ИздательID = и.ИздательID
WHERE и.Название = 'Marvel Comics';

SELECT 
    и.Название AS Издатель,
    COUNT(к.КомиксID) AS КоличествоКомиксов,
    AVG(к.Цена) AS СредняяЦена
FROM Издатели и
LEFT JOIN Комиксы к ON и.ИздательID = к.ИздательID
GROUP BY и.Название
ORDER BY КоличествоКомиксов DESC;

SELECT 
    Название,
    Автор,
    Цена,
    Статус
FROM Комиксы
WHERE Статус = 'Active' AND Цена IS NOT NULL;