CREATE TABLE Orders (
    OrderID INT IDENTITY(1,1) PRIMARY KEY,
	FirstName NVARCHAR(50),
    LastName NVARCHAR(50),
     Email NVARCHAR(150),
    TotalPrice DECIMAL(10,2) NOT NULL,
    PaymentMethod NVARCHAR(50),
    ShippingAddress NVARCHAR(MAX),
    BillingAddress NVARCHAR(MAX),
    CreatedAt DATETIME DEFAULT GETDATE()
);

CREATE TABLE OrderItems (
    OrderItemID INT IDENTITY(1,1) PRIMARY KEY,
    OrderID INT NOT NULL FOREIGN KEY REFERENCES Orders(OrderID),
    ProductID INT NOT NULL FOREIGN KEY REFERENCES Products(ProductID),
    Quantity INT NOT NULL,
	Total DECIMAL(10,2) NULL,
    Price DECIMAL(10,2) NOT NULL
);

select * from Orders
select * from OrderItems
