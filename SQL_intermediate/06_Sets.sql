-- " SET OPERATOR "
-- "UNION" : All data but remove only duplicate
-- combine the data from employee and customers into the table
SELECT
	FIRSTNAME,
	LASTNAME
FROM
	CUSTOMERS
UNION
SELECT
	FIRSTNAME,
	LASTNAME
FROM
	EMPLOYEES;

-- "UNION ALL" : All data including duplicates
-- TIP: union all faster than union ,
-- If u know there is no duplicate data then use union all.
/* combine the data from employees and customers into one table,
including duplicates. */
SELECT
	FIRSTNAME,
	LASTNAME
FROM
	CUSTOMERS
UNION ALL
SELECT
	FIRSTNAME,
	LASTNAME
FROM
	EMPLOYEES;

-- "EXCEPT" : return all distinct row form the first query that are not found in the second query.
-- same like anti left join but vertical 
-- find employess who are not customers at same time.
SELECT
	FIRSTNAME,
	LASTNAME
FROM
	EMPLOYEES
EXCEPT
SELECT
	FIRSTNAME,
	LASTNAME
FROM
	CUSTOMERS;

-- find customers who are not employess at same time.
SELECT
	FIRSTNAME,
	LASTNAME
FROM
	CUSTOMERS
EXCEPT
SELECT
	FIRSTNAME,
	LASTNAME
FROM
	EMPLOYEES;

-- INTERSECT : only give common row 
-- similar to inner join only give distinct value
-- Find the employee who are also customers 
SELECT
	FIRSTNAME,
	LASTNAME
FROM
	CUSTOMERS
INTERSECT
SELECT
	FIRSTNAME,
	LASTNAME
FROM
	EMPLOYEES;

/* Task: orders are stored in separate tables
( Orders and ordersArchive). combine all orders into one report
without duplicates. */
SELECT
	ORDERID,
	PRODUCTID,
	CUSTOMERID,
	SALESPERSONID,
	ORDERDATE,
	SHIPDATE,
	ORDERSTATUS,
	SHIPADDRESS,
	BILLADDRESS,
	QUANTITY,
	SALES,
	CREATIONTIME
FROM
	ORDERS
UNION
SELECT
	ORDERID,
	PRODUCTID,
	CUSTOMERID,
	SALESPERSONID,
	ORDERDATE,
	SHIPDATE,
	ORDERSTATUS,
	SHIPADDRESS,
	BILLADDRESS,
	QUANTITY,
	SALES,
	CREATIONTIME
FROM
	ORDERSARCHIVE;