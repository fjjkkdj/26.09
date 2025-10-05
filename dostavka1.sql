USE master;
GO

IF DB_ID('FoodDelivery') IS NOT NULL
    DROP DATABASE FoodDelivery;
GO

CREATE DATABASE FoodDelivery;
GO

USE FoodDelivery;
GO

CREATE TABLE Рестораны (
    РесторанID INT IDENTITY(1,1) PRIMARY KEY,
    Название NVARCHAR(100) NOT NULL,
    Кухня NVARCHAR(50) NULL,
    Адрес NVARCHAR(200) NULL,
    Телефон NVARCHAR(20) NULL,
    Рейтинг DECIMAL(3,2) CHECK (Рейтинг >= 0 AND Рейтинг <= 5),
    CreatedDate DATETIME DEFAULT GETDATE()
);
GO

CREATE TABLE Курьеры (
    КурьерID INT IDENTITY(1,1) PRIMARY KEY,
    Имя NVARCHAR(50) NOT NULL,
    Фамилия NVARCHAR(50) NOT NULL,
    Телефон NVARCHAR(20) NOT NULL,
    Статус NVARCHAR(20) DEFAULT 'Active' CHECK (Статус IN ('Active', 'Inactive', 'Busy'))
);
GO

CREATE TABLE Клиенты (
    КлиентID INT IDENTITY(1,1) PRIMARY KEY,
    Имя NVARCHAR(50) NOT NULL,
    Фамилия NVARCHAR(50) NOT NULL,
    Адрес NVARCHAR(200) NULL,
    Телефон NVARCHAR(20) NULL,
    Email NVARCHAR(100) NULL
);
GO

CREATE TABLE Заказы (
    ЗаказID INT IDENTITY(1,1) PRIMARY KEY,
    КлиентID INT NOT NULL,
    РесторанID INT NOT NULL,
    КурьерID INT NULL,
    ДатаЗаказа DATETIME DEFAULT GETDATE(),
    СуммаЗаказа MONEY CHECK (СуммаЗаказа >= 0),
    СтатусЗаказа NVARCHAR(20) DEFAULT 'Processing' 
        CHECK (СтатусЗаказа IN ('Processing', 'Cooking', 'On the way', 'Delivered', 'Cancelled')),
    CONSTRAINT FK_Заказы_Клиенты 
        FOREIGN KEY (КлиентID) 
        REFERENCES Клиенты(КлиентID),
    CONSTRAINT FK_Заказы_Рестораны 
        FOREIGN KEY (РесторанID) 
        REFERENCES Рестораны(РесторанID),
    CONSTRAINT FK_Заказы_Курьеры 
        FOREIGN KEY (КурьерID) 
        REFERENCES Курьеры(КурьерID)
        ON DELETE SET NULL
);
GO

SELECT 
    TABLE_NAME,
    TABLE_TYPE
FROM INFORMATION_SCHEMA.TABLES 
WHERE TABLE_TYPE = 'BASE TABLE';