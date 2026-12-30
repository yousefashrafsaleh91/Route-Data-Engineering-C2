USE Northwind
GO

--Task 1: Data Manipulation (DML) 

--Task 1.1 
UPDATE products
set UnitPrice=UnitPrice*1.1
where CategoryID=8

--Task 1.2
INSERT INTO shippers VALUES('FastTrack Delivery', '(503) 555-1234')

--Task 1.3
Delete from shippers
where CompanyName='FastTrack Delivery'

-------------------------------------------------------------------
--Task 2: Scalar Functions & Filtering

--Task 2.1
select UPPER(ContactName) as FullName,	   
	   stuff(phone,1,4,'***') MaskedPhone
from Customers

--Task 2.2
select datediff(day,OrderDate,ShippedDate) ProcessingDays
from Orders
where ShipCountry='France'

--Task 2.3
select SUBSTRING(contactname,1,CHARINDEX(' ',contactname,1)) FirstName
from Customers

--------------------------------------------
--Task 3: Aggregations, GROUP BY, & HAVING  

--Task 3.1
select  OrderID,
		round(SUM(Quantity * UnitPrice * (1 - Discount)),2) as TotalRevenue
from "order Details"
group by OrderID

--Task 3.2
select c.CategoryName,count(p.productid) ProductCount
from products p
join categories c
on p.CategoryID=c.CategoryID
group by c.CategoryName
order by 2 desc

--Task 3.3
select CustomerID,count(*) OrderCount
from orders
group by customerid
having count(*)>15

