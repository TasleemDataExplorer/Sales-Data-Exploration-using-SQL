# Classic Model Sales Exploratory Analysis Using SQL

## Project Overview
This project explores the Classic Models database using SQL to uncover insights about customers, payments, orders, products, and offices.  
The goal is to perform exploratory analysis to understand sales performance, customer behavior, product revenue, employee structure, and operational details.

---

## Dataset / Tables Used
The project uses the following tables:

- `customers`
- `payments`
- `orders`
- `orderdetails`
- `products`
- `employees`
- `offices`

## Tools Used
- MySQL for running SQL queries  
- SQL Joins, Aggregations, Window Functions, Filtering, Grouping

## Key Exploratory Tasks Performed
### Customer Payment Analysis
- Total amount paid by each customer  
- Identified customers paying below average payment  
- Top 10 customers by total amount  

### Product & Revenue Insights
- Top 10 revenue-generating products  
- Product names and prices between specific ranges  
- Average buy price per product line  

### Order Analysis
- Count of orders that are “In Process”  
- Customers who placed 5 or more orders  
- Total revenue generated from all orders  

### Employee & Office Information
- Found supervisor details for employee #1625  
- Listed offices sorted by country, state, and city  

## Example Queries Used

### Top 10 Selling Products

SELECT productName, 
       SUM(od.quantityOrdered * od.priceEach) AS total_revenue
FROM orderdetails AS od
JOIN products AS p
    ON p.productCode = od.productCode
GROUP BY productName
ORDER BY total_revenue DESC
LIMIT 10;

### Customers who placed orders atleast 5 times

select c.customerNumber, c.contactLastName, c.contactFirstName, c.phone,  count(o.customerNumber) as total_orders
from customers as c
join orders as o
	on c.customerNumber= o.customerNumber
group by customerNumber
having total_orders >= 5
order by total_orders desc;

### Name and Job Title of the Supervisor for Employee Number 1625

select supervisor.employeeNumber, supervisor.lastName, supervisor.firstName, supervisor.jobTitle
from employees as emp
left join employees as supervisor[Classic Model Exploratory Analysis.sql](https://github.com/user-attachments/files/24013182/Classic.Model.Exploratory.Analysis.sql)

	on emp.reportsTo = supervisor.employeeNumber
where  emp.employeeNumber = 1625
;



