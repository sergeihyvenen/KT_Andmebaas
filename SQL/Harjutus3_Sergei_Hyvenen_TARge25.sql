--CREATING DATABASE AND TABLES

create database PudiPadiPood

use PudiPadiPood

create table Filiaalid
(
FiliaalID INT PRIMARY KEY IDENTITY(1,1),
Name nvarchar(100),
Address nvarchar(150),
Phone nvarchar(30)
)

select * from Filiaalid

create table Employees
(
EmployeeID INT PRIMARY KEY IDENTITY(1,1),
Name nvarchar(100),
Role nvarchar(100),
Salary decimal(10,2),
FiliaalID INT,
Foreign key (FiliaalID) references Filiaalid(FiliaalID)
)

create table Customers
(
CustomerID INT PRIMARY KEY IDENTITY(1,1),
Name nvarchar(100),
Phone nvarchar(30),
Email nvarchar(100)
)

create table Products
(
ProductID INT PRIMARY KEY IDENTITY(1,1),
ProductName nvarchar(100),
Category nvarchar(100),
Price decimal(10,2),
ProductLeft INT
)

create table Sales
(
SaleID INT PRIMARY KEY IDENTITY(1,1),
ReceiptNumber nvarchar(50),
"Date" Date,
Summa decimal(10,2),
EmployeeId INT,
CustomerId INT,
Foreign key (EmployeeId) references Employees(EmployeeId),
Foreign key (CustomerId) references Customers(CustomerId)
)


create table SaleProducts
(
SaleProductID INT PRIMARY KEY IDENTITY(1,1),
SaleID INT,
ProductID INT,
Amount INT,
Foreign key (SaleId) references Sales(SaleId),
Foreign key (ProductId) references Products(ProductId)
)

--INSERTING DATA IN TABLES

insert into Filiaalid (Name, Address, Phone)
values ('Pudi-Padi Tallinn', 'Narva mnt 10', '+372546245'),
('Pudi-Padi Tartu', 'Riia 10', '+372523563'),
('Pudi-Padi Narva', 'Suur tn 12', '+375437964'),
('Pudi-Padi Rakvere', 'Tartu mnt 10', '+3725432578'),
('Pudi-Padi Pärnu', 'Tallin mnt 10', '+3725986743')

select * from Filiaalid

insert into Employees (Name, Role, Salary, FiliaalID)
values ('Sergei Hüvenen', 'Müüja', '2100', '1'),
('Jüri Särki', 'Vanmemüüja', '2300', '1'),
('Vlad Kangur', 'Kassapidaja', '1900', '2'),
('Romeo Sergeejev', 'Juhataja', '2500', '3'),
('Stiiven Ottens', 'Müüja', '2100', '4')

insert into Customers (Name, Phone, Email)
values ('Pepe Smoud', '+372567392', 'pepe.smoud@mail.ee'),
('Mari Huanna', '+3725231425', 'mari.huanna@mail.ee'),
('Yasha Lava', '+3725549234', 'yasha.lava@mail.ee'),
('Yagon Don', '+3725563948', 'yagon.don@mail.ee'),
('Christopher Columbus', '+3725467342', 'christopher.columbus@mail.ee')

insert into Products (Productname, Category, Price, ProductLeft)
values ('Mug', 'Dishes', '5.99', '50'),
('Pillow', 'Bed', '12.99', '150'),
('Kitchen Table', 'Kitchen', '79.99', '20'),
('Sofa', 'Living room', '225.99', '15'),
('Table', 'Living room', '25.99', '70')

insert into Sales (ReceiptNumber, "Date", Summa, EmployeeId, CustomerId)
values ('KV001', '2026-06-01', '121.99', '1', '1'),
('KV002', '2026-06-03', '221.99', '2', '2'),
('KV003', '2026-06-02', '25.99', '3', '3'),
('KV004', '2026-06-02', '12.99', '4', '4'),
('KV005', '2026-06-05', '335.99', '5', '5')

insert into SaleProducts(SaleId, ProductId, Amount)
values ('4', '1', '2'),
('4', '2', '1'),
('5', '3', '2'),
('6', '4', '2'),
('4', '5', '3'),
('7', '1', '1'),
('8', '4', '1')

select * from SaleProducts

--STORED PROCEDURE

create procedure FindSalesByCustomers
	@CustomerId int
as
begin
	select
		Customers.Name as Customer,
		Sales.ReceiptNumber,
		Sales."Date",
		Sales.Summa
	from Sales
	join Customers on Sales.CustomerId = Customers.CustomerID
	where Customers.CustomerID = @CustomerId
end
go

exec FindSalesByCustomers @CustomerId = 1

--JOIN
--Sales with customers and employees
select
	Sales.ReceiptNumber,
	Sales."Date",
	Sales.Summa,
	Employees.Name as Employee,
	Customers.Name as Customer
from Sales
join Employees on Sales.EmployeeId = Employees.EmployeeID
join Customers on Sales.CustomerId = Customers.CustomerID

--Employees with Filiaal
select
	Employees.Name as Employee,
	Employees.Role,
	Employees.Salary,
	Filiaalid.Name as Filiaal,
	Filiaalid.Address
from Employees
join Filiaalid on Employees.FiliaalID = Filiaalid.FiliaalID

--Sales products with receipt number, product name, category, price and amount
select
	Sales.ReceiptNumber,
	Products.ProductName,
	Products.Category,
	Products.Price,
	SaleProducts.Amount
from SaleProducts
join Sales on SaleProducts.SaleID = Sales.SaleID
join Products on SaleProducts.ProductID = Products.ProductID
