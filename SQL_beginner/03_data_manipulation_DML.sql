-- "INSERT": manually

INSERT INTO CUSTOMERS(id,first_name , country, score) 
values
(6,'yash','USA',520),
(7, 'Rahul', 'India', 450),
(8, 'Aman', 'USA', 620),
(9, 'Priya', 'Canada', 780),
(10, 'Rohit', 'UK', 350),
(11, 'Neha', 'Australia', 900);

select * from customers;

-- "interst ": from another table
-- copy data from 'customers' from into'persons
select * from persons;

INSERT INTO persons (id, person_name, birth_date, phone)
SELECT
    id,
    first_name,
    NULL,
    123
FROM customers;

