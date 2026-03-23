-- Customers
CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    city VARCHAR(50) NOT NULL
);

INSERT INTO Customers VALUES
(1,'Raj','Mumbai'),
(2,'Amit','Delhi'),
(3,'Priya','Bangalore'),
(4,'Sneha','Chennai'),
(5,'Kiran','Mumbai');

-- Products
CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    price DECIMAL(10,2)
);

INSERT INTO Products VALUES
(1,'Laptop',70000),
(2,'Mobile',30000),
(3,'Headphones',2000),
(4,'Tablet',25000),
(5,'Monitor',15000);

-- Sales Reps
CREATE TABLE SalesReps (
    rep_id INT PRIMARY KEY,
    rep_name VARCHAR(100)
);

INSERT INTO SalesReps VALUES
(1,'Ravi'),
(2,'Suresh'),
(3,'Anita'),
(4,'Meena'),
(5,'Karthik');

-- Orders
CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    rep_id INT,
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
    FOREIGN KEY (rep_id) REFERENCES SalesReps(rep_id)
);

INSERT INTO Orders VALUES
(1,1,1,'2024-01-01'),
(2,2,2,'2024-01-02'),
(3,3,3,'2024-01-03'),
(4,4,4,'2024-01-04'),
(5,5,5,'2024-01-05');

-- Order Items
CREATE TABLE OrderItems (
    order_item_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

INSERT INTO OrderItems VALUES
(1,1,1,1),
(2,2,2,2),
(3,3,3,3),
(4,4,4,1),
(5,5,5,2);