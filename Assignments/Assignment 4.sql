USE Northwind
--Task 1 - Logical Views 
GO
--1.1
CREATE OR ALTER VIEW vw_UnshippedOrders AS
	SELECT o.OrderID,
		   c.CompanyName,
		   s.CompanyName as ShippingCompany ,
		   o.OrderDate
	FROM orders o
	JOIn customers c
	on o.CustomerID=c.CustomerID
	JOIN Shippers s
	ON s.ShipperID=o.ShipVia
	where o.ShippedDate is null
GO

--1.2
select * from vw_UnshippedOrders
order by OrderDate desc
GO

--Task 2 - User-Defined Functions (UDFs) 

--2.1
Create OR ALTER function fn_CalculateNetLineTotal(@Quantity SMALLINT,@UnitPrice Money,@Discount REAL)
returns MONEY
as
begin 
	return @Quantity * @UnitPrice * (1 - @Discount)
end

GO 

--2.2
	select OrderID,
	ProductID,
	dbo.fn_CalculateNetLineTotal(Quantity,Unitprice,Discount) NetLineTotal
from [order details]
GO


--Task 3 - Parameterized Stored Procedures (ETL) 

--3.*
create or alter proc sp_InsertNewEmployee @FirstName NVARCHAR(10), @LastName NVARCHAR(20),@Title NVARCHAR(30), @BirthDate DATETIME
AS 
Begin
	if @BirthDate >=GETDATE()
		begin 
			throw 50001,'Invalid Birth Date: Cannot be in the future',1;
		end		
	else
		begin
			declare @last_employee_id int = (select max(employeeid) from dbo.Employees)
			INSERT into dbo.Employees(employeeid,FirstName,LastName,Title,BirthDate) 
			values(@last_employee_id+1,@FirstName,@LastName,@Title,@BirthDate)
		end 
End


--A
GO
exec sp_InsertNewEmployee 'John','Doe','Sales Representative','1990-01-01'

--B
GO
exec sp_InsertNewEmployee 'Yousef','Ash','Sales Representative', '2050-01-01'
