USE master;
GO

IF DB_ID('CoffeeShop') IS NOT NULL
    DROP DATABASE CoffeeShop;
GO

CREATE DATABASE CoffeeShop;
GO

USE CoffeeShop;
GO

CREATE TABLE Поставщики (
    ПоставщикID INT IDENTITY(1,1) PRIMARY KEY,
    Название NVARCHAR(100) NOT NULL,
    Страна NVARCHAR(50) NULL,
    КонтактноеЛицо NVARCHAR(100) NULL,
    Телефон NVARCHAR(20) NULL,
    CreatedDate DATETIME DEFAULT GETDATE()
);
GO

CREATE TABLE Товары (
    ТоварID INT IDENTITY(1,1) PRIMARY KEY,
    Наименование NVARCHAR(150) NOT NULL,
    Категория NVARCHAR(50) NOT NULL CHECK (Категория IN ('Кофе', 'Сироп', 'Дополнительно')),
    ЕдиницаИзмерения NVARCHAR(20) NULL,
    Цена MONEY CHECK (Цена >= 0),
    ПоставщикID INT NULL,
    Статус NVARCHAR(20) DEFAULT 'Available' 
        CHECK (Статус IN ('Available', 'Out of Stock', 'Discontinued')),
    CONSTRAINT FK_Товары_Поставщики 
        FOREIGN KEY (ПоставщикID) 
        REFERENCES Поставщики(ПоставщикID)
        ON DELETE SET NULL
);
GO

CREATE TABLE Сотрудники (
    СотрудникID INT IDENTITY(1,1) PRIMARY KEY,
    Имя NVARCHAR(50) NOT NULL,
    Фамилия NVARCHAR(50) NOT NULL,
    Должность NVARCHAR(50) NULL,
    ДатаНайма DATE NOT NULL,
    Телефон NVARCHAR(20) NULL
);
GO

CREATE TABLE Продажи (
    ПродажаID INT IDENTITY(1,1) PRIMARY KEY,
    ТоварID INT NOT NULL,
    СотрудникID INT NOT NULL,
    КоличествоПроданных INT CHECK (КоличествоПроданных > 0),
    ДатаПродажи DATE NOT NULL,
    ОбщаяСтоимость MONEY CHECK (ОбщаяСтоимость >= 0),
    CONSTRAINT FK_Продажи_Товары 
        FOREIGN KEY (ТоварID) 
        REFERENCES Товары(ТоварID),
    CONSTRAINT FK_Продажи_Сотрудники 
        FOREIGN KEY (СотрудникID) 
        REFERENCES Сотрудники(СотрудникID)
);
GO

SELECT 
    TABLE_NAME,
    TABLE_TYPE
FROM INFORMATION_SCHEMA.TABLES 
WHERE TABLE_TYPE = 'BASE TABLE';