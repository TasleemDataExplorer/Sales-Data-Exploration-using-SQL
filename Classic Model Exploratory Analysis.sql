
select * 
from customers;

select *
from orderdetails
;

#1 Retrieve customer Number & their amounts

select*
from payments;

select customerNumber, sum(amount)
from payments
group by customerNumber
;

#2 Top 10 selling products name

select productName, sum(od.quantityOrdered* od.priceEach) as total_revenue
from orderdetails as od
join  products as p
	on p.productCode=od.productCode
group by productName
order by total_revenue desc
limit 10
;

#3 Top 10 Customer Details

select c.customerNumber, c.contactLastName, c.contactFirstName,c.city,c.country, sum(p.amount) as total_amount
from customers as c
join payments as p
	on c.customerNumber=p.customerNumber
group by customerNumber
order by total_amount desc
limit 10
;

select * 
from customers;

select *
from payments
where customerNumber=124;

select *
from payments as p
join customers as c
	on p.customerNumber=c.customerNumber
where c.customerNumber=124
;

#4 Retrieve the "customerNumber" associated with the amounts lower and equal to the average

select avg(amount)
from payments;

SELECT customerNumber, amount
FROM payments
WHERE amount <= (SELECT AVG(amount) FROM payments)
ORDER BY amount;

SELECT p.customerNumber, c.contactLastName, c.city, c.country, p.amount
FROM customers as c
join payments as p
	on c.customerNumber = p.customerNumber
WHERE amount <= (SELECT AVG(amount) FROM payments)
ORDER BY amount;

#5 Retrieve Product Names & Prices between $80 and $100

select *
from products;

select productCode, productName, buyPrice
from products
where buyPrice > 80
and buyPrice < 100
order by buyPrice;

SELECT od.orderNumber, od.quantityOrdered, od.priceEach, p.productCode, p.productName, p.buyprice
FROM orderdetails AS od
JOIN products AS p
	on od.productCode = p.productCode
WHERE od.productCode LIKE "%S10_1949%"
AND p.productCode LIKE "%S10_1949%"
order by priceEach desc;

#6 How many Orders "in Process" and there Order Number 

select *
from orderdetails as od
join orders as o
	on od.orderNumber= o.orderNumber;

select customerNumber, orderNumber, status 
from orders
where status = "in process"
;

select count(orderNumber) 
from orders
where status = "in process"
;

select customerNumber, orderNumber, status, 
row_number() over() as total_inprocess_count
from orders
where status = "in process"
;

#6 Customers who placed orders atleast 5 times

select *
from orders;

select customerNumber, count(customerNumber)  as total_orders
from orders
group by customerNumber
having total_orders >= 5
order by total_orders desc;

select c.customerNumber, c.contactLastName, c.contactFirstName, c.phone,  count(o.customerNumber) as total_orders
from customers as c
join orders as o
	on c.customerNumber= o.customerNumber
group by customerNumber
having total_orders >= 5
order by total_orders desc;

#7 Max. payment received

select *
from payments;

select max(amount)
from payments;

select *
from payments
where amount = (select max(amount) from payments)
;

#8 Retrieve Product Lines along with average product buy price in each line

select *
from products;

select productLine
from products
group by productLine;

select  productline, count(productLine)
from products
group by productLine
;

select productLine, avg(buyPrice) 
from products
group by productLine
order by avg(buyPrice) desc
;

select productline, count(productLine) as total_productlines, avg(buyPrice) as avg_ProductLine_price
from products
group by productLine
order by total_productlines desc;

#9 Name and Job Title of the Supervisor for Employee Number 1625

select *
from employees;

select distinct jobTitle
from employees
;

select *
from employees
where employeeNumber=1625
;
  
select *
from offices
where officeCode=5
;

select employeeNumber, lastName, firstName, jobTitle
from employees
where employeeNumber= 1621
;

select supervisor.employeeNumber, supervisor.lastName, supervisor.firstName, supervisor.jobTitle
from employees as emp
left join employees as supervisor
	on emp.reportsTo = supervisor.employeeNumber
where  emp.employeeNumber = 1625
;

#10 Calculate total revenue generated from all orders

select * 
from orderdetails;

select sum(quantityOrdered*priceEach) as total_revenue
from orderdetails;

#11 List of offices sorted by country, state & city

select * 
from offices;

select * 
from offices
order by country, city, state;

SELECT officeCode, country, state, city, addressLine1, postalCode
FROM offices
ORDER BY 1;


