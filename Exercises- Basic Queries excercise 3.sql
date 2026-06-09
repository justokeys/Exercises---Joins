/*
How many suppliers are there? Use a query!
*/
select 
count(*)
from 
suppliers;
/*
What is the sum of all the employee's salaries?
*/
select 
sum(Salary)
from
employees;

/*
What is the price of the cheapest item that Northwind sells?
*/
select
ProductName,
UnitPrice
from
products
where 
UnitPrice = ( select min(UnitPrice) from products);

/*
What is the average price of items that Northwind sells
*/

select
avg(unitprice)
from products;

/*
What is the price of the most expensive item that Northwind sells?
*/

select
max(unitprice)
from products;


/*
What is the supplier ID of each supplier and the number of items they supply?
You can answer this query by only looking at the Products table
*/

select
s.SupplierID,
s.CompanyName,
count(p.productid)
from
products p
join suppliers s on (s.supplierid = p.SupplierID)
group by
SupplierID;

/*
What is the category ID of each category and the average price of each item in the
category? You can answer this query by only looking at the Products table.
*/

select
CategoryID,
avg(unitprice) 
from 
products 

group by CategoryID;

/*
For suppliers that provide at least 5 items to Northwind, what is the supplier ID of
each supplier and the number of items they supply? You can answer this query
by only looking at the Products tabl
*/

select
s.SupplierID,
s.CompanyName,
count(p.productid) as NumofItems
from
products p
join suppliers s on (s.supplierid = p.SupplierID)
group by
SupplierID
having NumofItems >= 5 ;

/* List the product id, product name, and inventory value (unit price * units on
hand). Sort the results in descending order by value. If two or more have the
same value, order by product name */

select
productid,
productname,
unitprice,
UnitsInStock,
UnitPrice * UnitsInStock as inventoryValue
from
products
order by inventoryValue desc , ProductID;

