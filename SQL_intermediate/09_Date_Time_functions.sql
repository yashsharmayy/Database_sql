-- "DATE AND TIME FUNCTIONS"
-- 'NOW()' : Retruns the current date and time at moment when the query is executed.
SELECT
	ORDERID,
	CREATIONTIME,
	NOW() AS TODAYDATE
FROM
	ORDERS;

/*
==================================================
Date & Time Functions (PostgreSQL)
==================================================

1. Part Extraction
- EXTRACT()
- DATE_PART()
- TO_CHAR()
- DATE_TRUNC()
- DATE_TRUNC()
- (DATE_TRUNC for month-end calculation)

2. Format & Casting
- TO_CHAR()
- TO_DATE()
- TO_TIMESTAMP()
- CAST()
- :: (Casting operator)

3. Calculations
- INTERVAL
- + / -
- AGE()
- DATE - DATE
- TIMESTAMP - TIMESTAMP

4. Validation
- TO_DATE()
- TO_TIMESTAMP()





------------------------------------------------------
*/
-- SQL Server	PostgreSQL
-- DAY()	    EXTRACT(DAY FROM date)
-- MONTH()		EXTRACT(MONTH FROM date)
-- YEAR()		EXTRACT(YEAR FROM date)
-- DATEPART()	DATE_PART()
-- DATENAME()	TO_CHAR()
-- DATETRUNC()	DATE_TRUNC()
-- EOMONTH()	DATE_TRUNC() + INTERVAL
/*
EXTRACT(DAY FROM date)
EXTRACT(MONTH FROM date)
EXTRACT(YEAR FROM date)
*/
SELECT
	ORDERID,
	CREATIONTIME,
	EXTRACT(
		DAY
		FROM
			CREATIONTIME
	) AS DAY,
	EXTRACT(
		MONTH
		FROM
			CREATIONTIME
	) AS MONTH,
	EXTRACT(
		YEAR
		FROM
			CREATIONTIME
	) AS YEAR
FROM
	ORDERS;

-- DATE_PART()
SELECT
	ORDERID,
	CREATIONTIME,
	DATE_PART('day', CREATIONTIME) AS CDAY,
	DATE_PART('month', CREATIONTIME) AS CMONTH,
	DATE_PART('year', CREATIONTIME) AS CYEAR,
	DATE_PART('week', CREATIONTIME) AS CWEEK,
	DATE_PART('hour', CREATIONTIME) AS CHOUR,
	DATE_PART('quarter', CREATIONTIME) AS CQUARTER
FROM
	ORDERS;

-- TO_CHAR()
SELECT
	ORDERID,
	CREATIONTIME,
	TO_CHAR(CREATIONTIME, 'DD') AS CDAY,
	TO_CHAR(CREATIONTIME, 'Month') AS CMONTH,
	TO_CHAR(CREATIONTIME, 'YYYY') AS CYEAR,
	TO_CHAR(CREATIONTIME, 'Day') AS CWEEKDAY,
	TO_CHAR(CREATIONTIME, 'HH12:MI AM') AS CHOUR,
	TO_CHAR(CREATIONTIME, 'Q') AS CQUARTER
FROM
	ORDERS;


-- DATE_TRUNC()

SELECT
	ORDERID,
	CREATIONTIME,
	date_trunc('minute', CREATIONTIME) AS CDAY,
	date_trunc('hour', CREATIONTIME) AS CDAY,
	date_trunc('day', CREATIONTIME) AS CDAY,
	date_trunc('month', CREATIONTIME) AS CMONTH,
	date_trunc('year', CREATIONTIME) AS CYEAR

FROM
	ORDERS;	


-- Last day of month (EOMONTH equivalent)
-- DATE_TRUNC() + INTERVAL

SELECT (
    DATE_TRUNC('month', creationtime)  
    + INTERVAL '1 month'
    - INTERVAL '1 day'  
)::DATE end_of_month
FROM ORDERS;


-- How many orders were placed each year?

select extract(year from orderdate) , count(*) as numoforders
from orders
group by extract(year from orderdate);


-- how many orders were placed in each month?

select to_char(orderdate,'month'  ), count(*) as numoforders
from orders
group by to_char( orderdate,'month' );


-- show all orders that were placed during the month of february
select *
from orders
where date_part('month',orderdate)=2;
-- use date_part insted of extract





-- " FORMATING AND CASTING"

select creationtime, to_char(creationtime , 'dd') from orders;
select creationtime, to_char(creationtime , 'ddd') from orders;
select creationtime, to_char(creationtime , 'day') from orders;
select creationtime, to_char(creationtime , 'mm') from orders;
select creationtime, to_char(creationtime , 'month') from orders;


-- show creationTime using the following format:
-- day wed jan q1 2025 12:34:56 pm

SELECT
    TO_CHAR(
        creationtime,
        'FMDay Dy Mon "Q"Q YYYY HH12:MI:SS AM'
    ) AS formatted_creationtime
FROM orders;



-- cast : convert a value in specific datatype

SELECT  cast('235' as integer);
select cast('2025-12-30' as date);
select creationtime , cast(creationtime as date) from orders;


-- interval

select orderdate + interval '3 months' from orders;
select orderdate - interval '10 days' from orders;



-- Age() : diffrence between 2 dates

select AGE('2026-12-30',creationtime) from orders;

-- calculate the age of employees
select * from employees;

select firstname,birthdate, Age(now() , birthdate) from employees;


-- Find the average shipping duration in days for each month
select * from orders;

select  to_char(orderdate,'month') ,  avg(age( shipdate ,orderdate )) as avgduration
from orders
group by to_char(orderdate,'month');

-- find the number of days between each order and pervious order


--"LAG": give the privious value

select orderid , orderdate ,
lag(orderdate) over (order by orderdate) from orders;

--- now 
select orderid , orderdate , lag(orderdate) over (order by orderdate) as priviousdate
, age(orderdate , lag(orderdate) over (order by orderdate)) as timegap
from orders;

