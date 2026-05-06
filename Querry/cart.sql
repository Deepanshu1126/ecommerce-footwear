
CREATE TABLE Cart (
    CartID INT IDENTITY(1,1) PRIMARY KEY,
    Email NVARCHAR(100) NOT NULL,
    ProductID INT NOT NULL,
    Quantity INT DEFAULT 1,
    AddedOn DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);


drop table Cart

select *from Cart


