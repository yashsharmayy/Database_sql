-- "INSERT": manually
INSERT INTO
	CUSTOMERS (ID, FIRST_NAME, COUNTRY, SCORE)
VALUES
	(6, 'yash', 'USA', 520),
	(7, 'Rahul', 'India', 450),
	(8, 'Aman', 'USA', 620),
	(9, 'Priya', 'Canada', 780),
	(10, 'Rohit', 'UK', 350),
	(11, 'Neha', 'Australia', 900);

SELECT
	*
FROM
	CUSTOMERS;

-- "interst ": from another table
-- copy data from 'customers' from into'persons
SELECT
	*
FROM
	PERSONS;

INSERT INTO
	PERSONS (ID, PERSON_NAME, BIRTH_DATE, PHONE)
SELECT
	ID,
	FIRST_NAME,
	NULL,
	123
FROM
	CUSTOMERS;

-- "UPDATE"
UPDATE CUSTOMERS
SET
	SCORE = 0
WHERE
	ID = 6;

SELECT * FROM CUSTOMERS;

-- update all customers with a null score by setting their score to 0
update customers
set score = 0
where score is null;

-- "DELETE"
-- delete all customers with an id greater than 5
delete from customers 
where id >5;

-- delete all data from the persons table 

delete from persons;
select * from persons;

-- or use truncate it is fast for deleteing all the data
truncate table persons;