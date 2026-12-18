-- T-SQL table definition for Azure SQL Database
CREATE TABLE superstore (
    [Row ID] INT PRIMARY KEY,
    [Order ID] VARCHAR(30),
    [Order Date] DATE,
    [Ship Date] DATE,
    [Ship Mode] VARCHAR(30),
    [Customer ID] VARCHAR(30),
    [Customer Name] NVARCHAR(100),
    [Segment] VARCHAR(30),
    [Country] VARCHAR(50),
    [City] NVARCHAR(100),
    [State] VARCHAR(100),
    [Postal Code] INT,
    [Region] VARCHAR(30),
    [Product ID] VARCHAR(30),
    [Category] VARCHAR(50),
    [Sub-Category] VARCHAR(50),
    [Product Name] NVARCHAR(255),
    [Sales] DECIMAL(12,4),
    [Quantity] INT,
    [Discount] DECIMAL(5,2),
    [Profit] DECIMAL(12,4)
);
