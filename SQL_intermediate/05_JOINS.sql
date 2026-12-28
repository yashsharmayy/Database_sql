-- "JOINS"
-- NO join: Returns data from tables without combining them 
-- retrieve all data from customers and orders in two different results
SELECT
	*
FROM
	CUSTOMERS;

SELECT
	*
FROM
	ORDERS;

-- "INNER JOIN"
/* get all customers along with their orders but only for
customers who have placed an order */
SELECT
	C.FIRST_NAME,
	O.ORDER_DATE,
	O.SALES,
	O.ORDER_ID
FROM
	CUSTOMERS AS C
	INNER JOIN ORDERS AS O ON C.ID = O.CUSTOMER_ID;

-- "left join"
/* Get all customers along with their orders,
including those without orders */
SELECT
	C.FIRST_NAME,
	C.ID,
	O.ORDER_ID,
	O.ORDER_DATE,
	O.SALES
FROM
	CUSTOMERS AS C
	LEFT JOIN ORDERS AS O ON C.ID = O.CUSTOMER_ID;

-- "Right join"
/* Get all customers along with their orders,
including those orders without matching customers */
SELECT
	C.FIRST_NAME,
	C.ID,
	O.ORDER_ID,
	O.ORDER_DATE,
	O.SALES
FROM
	CUSTOMERS AS C
	RIGHT JOIN ORDERS AS O ON C.ID = O.CUSTOMER_ID;

-- sql task
/* Get all customers along with their orders,
including those orders without matching customers */
-- using left join
SELECT
	C.FIRST_NAME,
	C.ID,
	O.ORDER_ID,
	O.ORDER_DATE,
	O.SALES
FROM
	ORDERS AS O
	LEFT JOIN CUSTOMERS AS C ON C.ID = O.CUSTOMER_ID;

-- "FULL JOIN"
/* Get all customers and all orders, even if there's no match */
SELECT
	C.FIRST_NAME,
	C.ID,
	O.ORDER_ID,
	O.ORDER_DATE,
	O.SALES
FROM
	CUSTOMERS AS C
	FULL JOIN ORDERS AS O ON C.ID = O.CUSTOMER_ID;

-- "Advance Joins"
-- "left anti join": when A and B combines only the part of under the A not event intersection
/* get all customers who have't placed any order */
SELECT
	C.FIRST_NAME,
	C.ID
FROM
	CUSTOMERS AS C
	LEFT JOIN ORDERS AS O ON C.ID = O.CUSTOMER_ID
WHERE
	O.CUSTOMER_ID IS NULL;

-- "Right anti join": when A and B combines only the part of under the B not even intersection
/* get all orders without matching customers */
SELECT
	O.ORDER_ID,
	O.ORDER_DATE,
	O.SALES
FROM
	CUSTOMERS AS C
	RIGHT JOIN ORDERS AS O ON C.ID = O.CUSTOMER_ID
WHERE
	C.ID IS NULL;

/* get all orders without matching customers */
-- using left join
SELECT
	O.ORDER_ID,
	O.ORDER_DATE,
	O.SALES
FROM
	ORDERS AS O
	LEFT JOIN CUSTOMERS AS C ON C.ID = O.CUSTOMER_ID
WHERE
	C.ID IS NULL;

-- "FUll Anti join": All data without intersection part
/* find customers without orders and orders without customers */
SELECT
	*
FROM
	CUSTOMERS AS C
	FULL JOIN ORDERS AS O ON C.ID = O.ORDER_ID
WHERE
	C.ID IS NULL
	OR O.CUSTOMER_ID IS NULL;

-- SQL TASKS-- 
/* get all customers along with their orders , but only 
for customers who have placed an order (without inner join) */
SELECT
	C.ID,
	C.FIRST_NAME,
	O.ORDER_ID,
	O.SALES
FROM
	CUSTOMERS AS C
	FULL JOIN ORDERS AS O ON C.ID = O.CUSTOMER_ID
WHERE
	C.ID IS NOT NULL
and O.CUSTOMER_ID IS NOT NULL ;


-- " cross join"
-- combines every row from left with every row form right ,
-- all possible combination - Cartersian join


/* generate all posible combinations of customers and orders */
select * from customers
cross join orders;


-- "Multi table joins"

/* task: Using salesDB , retrieve a list of all orders, along with the related 
customer , product, and employee detauiles , fro each order , display
:
order id, customer's name , product name , sales , price , sales persons name
*/ 


select * from customers;
select * from employees;
select * from products;
select * from orders;
select * from ordersarchive;


select c.firstname as coustomer_first_name , c.lastname  as coustomer_lastname,
p.product, p.price,
e.firstname as salesperson_firstname , e.lastname as salesperson_lastname
, o.sales
from orders as o
inner join customers as c on o.customerid = c.customerid
inner join products as p on o.productid = p.productid
inner join employees as e on e.employeeid = o.salespersonid;

