USE master;
GO

IF DB_ID('AAA') IS NOT NULL
    DROP DATABASE AAA;
GO

CREATE DATABASE AAA;
GO

USE AAA;
GO

CREATE TABLE Издатели (
    ИздательID INT IDENTITY(1,1) PRIMARY KEY,
    Название NVARCHAR(100) NOT NULL,
    Страна NVARCHAR(50) NULL,
    КонтактноеЛицо NVARCHAR(100) NULL,
    Телефон NVARCHAR(20) NULL,
    CreatedDate DATETIME DEFAULT GETDATE()
);
GO

CREATE TABLE Комиксы (
    КомиксID INT IDENTITY(1,1) PRIMARY KEY,
    Название NVARCHAR(150) NOT NULL,
    Серия NVARCHAR(100) NULL,
    Автор NVARCHAR(100) NOT NULL,
    Цена MONEY CHECK (Цена >= 0),
    ИздательID INT NULL,
    Статус NVARCHAR(20) DEFAULT 'Active' 
        CHECK (Статус IN ('Active', 'Sold Out', 'Discontinued')),
    CONSTRAINT FK_Комиксы_Издатели 
        FOREIGN KEY (ИздательID) 
        REFERENCES Издатели(ИздательID)
        ON DELETE SET NULL
);
GO

CREATE TABLE Поставки (
    ПоставкаID INT IDENTITY(1,1) PRIMARY KEY,
    КомиксID INT NOT NULL,
    Количество INT CHECK (Количество > 0),
    ДатаПоставки DATE NOT NULL,
    СтоимостьПоставки MONEY CHECK (СтоимостьПоставки >= 0),
    CONSTRAINT FK_Поставки_Комиксы 
        FOREIGN KEY (КомиксID) 
        REFERENCES Комиксы(КомиксID)
);
GO

CREATE TABLE Продажи (
    ПродажаID INT IDENTITY(1,1) PRIMARY KEY,
    КомиксID INT NOT NULL,
    КоличествоПроданных INT CHECK (КоличествоПроданных > 0),
    ДатаПродажи DATE NOT NULL,
    ОбщаяСтоимость MONEY CHECK (ОбщаяСтоимость >= 0),
    CONSTRAINT FK_Продажи_Комиксы 
        FOREIGN KEY (КомиксID) 
        REFERENCES Комиксы(КомиксID)
);
GO

SELECT 
    TABLE_NAME,
    TABLE_TYPE
FROM INFORMATION_SCHEMA.TABLES 
WHERE TABLE_TYPE = 'BASE TABLE';