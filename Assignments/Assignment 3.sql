USE Northwind
GO
--Task1: Joins & Set Operations

--- 1.1 Customers who never place an order
select c.*
from customers c
left join orders o
on c.CustomerID=o.CustomerID
where o.OrderID is NULL

--1.2 Cities
select city as 'CityList' from Customers
union
select city from Employees

--1.3 Employee and Manger
select emp.employeeid 'EmployeeID',
	   emp.FirstName + ' ' + emp.LastName as 'EmployeeName',
	   man.employeeid 'ManagerID',
	   man.FirstName + ' ' + man.LastName as 'ManagerName'
from employees emp
JOIN employees man
ON emp.ReportsTo=man.EmployeeID

GO
-----------------------
--Task2: Subqueries

--2.1 
select ProductID,ProductName,UnitPrice from Products 
where UnitPrice >(select AVG(UnitPrice) from Products)


--2.2
select c.CustomerID,
		c.CompanyName,
		(
			select max(orderdate)
			from orders o 
			where c.customerid=o.CustomerID
		) LatestOrderDate
from customers c

GO
-------------------
--Task3: CTE

--3.1
with CategoryAverages as
(
select categoryid,avg(unitprice) CategoryAVG_Price
from Products
group by CategoryID
)

select p.ProductName,
	   c.CategoryName,
	   P.UnitPrice,
	   cavg.CategoryAVG_Price CatAvg
from products p
JOIN CategoryAverages cavg
on p.CategoryID = cavg.CategoryID
JOIN Categories c
on p.CategoryID = c.CategoryID

--3.2
with CategoryAverages as
(
select categoryid,avg(unitprice) CategoryAVG_Price
from Products
group by CategoryID
)

select p.ProductName,
	   c.CategoryName,
	   P.UnitPrice,
	   cavg.CategoryAVG_Price CatAvg,
	   P.UnitPrice-cavg.CategoryAVG_Price 'PriceDifference'
from products p
JOIN CategoryAverages cavg
on p.CategoryID = cavg.CategoryID
JOIN Categories c
on p.CategoryID = c.CategoryID
