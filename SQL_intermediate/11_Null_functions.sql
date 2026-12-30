-- "NULL"

-- "ISNULL": ISNULL(value, replacement_value)
-- limited to two values
-- fast

-- "COALESCE":COALESCE(value1,valuse2,valuse3,...)
-- unlimited
-- slow

-- Handling null

-- "NULL": means nothing , unknown
-- "EMPTY STRING": String value has zero characters
-- "BLANK SPACE ' '": string value has one or more space characters

-- find the avg scores for the customers 

select customerid , score , avg(score) over() avgScores,
avg(coalesce(score,0)) over() as avgscore
from customers;

-- ** always handle the NULL before doing mathematical operations
/*
Display the fyll name of customers in a single field by merging 
their first and last names , and add 10 bonus points to each 
customer's score. 
*/

select * from customers;

SELECT
	CONCAT(
		COALESCE((FIRSTNAME), ''),
		' ',
		COALESCE((LASTNAME), '')
	) AS FULLNAME,
	COALESCE(SCORE, 0) + 10 AS BONUS_NEW_SCORE
FROM
	CUSTOMERS;


-- Sort the customers form lowest to highest scores ,
-- with NULLS appearing last.

select firstname , lastname , score,
CASE WHEN score is null then 1 else 0 end as Flag
from customers
order by flag , score desc;


-- NullIF() : NULLIF(value1,value2), if value1 = value2 then retrun null

-- find the sales price for each order by dividing sales by quantity
select * from orders;

select sales , quantity, sales/nullif(quantity,0) as sales_price from orders;

-- "IS NULL OR IS NOT NULL "
-- filtering the data

-- Identify the customers who have no scores
select * from customers;

select firstname , lastname , score 
from customers 
where score is null ;

-- List all customers who have scores 
select firstname , lastname , score from customers 
where score is not null;

-- list all detailes for customers who have not placed any orders
select * from customers;
select * from orders;

select  c.customerid , c.firstname , c.lastname , c.country , c.score
, o.orderid ,o.orderdate
from customers as c
left join 
orders as o
on c.customerid = o.customerid 
where o.customerid is null;



/*
Feature        | NULL           | Empty String       | Blank Space
---------------+----------------+--------------------+-----------------------------
Representation | NULL           | ''                 | ' '
Meaning        | Unknown        | Known, Empty Value | Known, Space Value
Data Type      | Special Marker | String (0)         | String (1 or more)
Storage        | Very minimal   | Occupies memory    | Occupies memory (each space)
Performance    | Best           | Fast               | Slow
Comparison     | IS NULL        | = ''               | = ' '
*/




-- #1 DATA POLICY

-- Only use NULLs and empty strings, but avoid blank spaces.
-- use TRIM()
WITH Orders AS (
    SELECT 1 AS Id, 'A' AS Category
    UNION
    SELECT 2, NULL
    UNION
    SELECT 3, ''
    UNION
    SELECT 4, ' '
)
SELECT
    *,
    TRIM(category) AS Policy1
FROM Orders;


-- **#2 DATA POLICY**

-- Only use NULLs and avoid using empty strings and blank spaces.

WITH Orders AS (
    SELECT 1 AS Id, 'A' AS Category
    UNION
    SELECT 2, NULL
    UNION
    SELECT 3, ''
    UNION
    SELECT 4, ' '
)
SELECT
    *,
    TRIM(category) AS Policy1,
	 NULLIF(TRIM(CATEGORY),'') AS POLICY2
FROM Orders;


-- **#3 DATA POLICY**

-- Use the default value 'unknown' and avoid using nulls, empty strings, and blank spaces.

WITH Orders AS (
    SELECT 1 AS Id, 'A' AS Category
    UNION
    SELECT 2, NULL
    UNION
    SELECT 3, ''
    UNION
    SELECT 4, ' '
)
SELECT
    *,
    TRIM(category) AS Policy1,
	 NULLIF(TRIM(CATEGORY),'') AS POLICY2,
	 coalesce(NULLIF(TRIM(CATEGORY),''),'unknown') as policy3
	 
FROM Orders;




