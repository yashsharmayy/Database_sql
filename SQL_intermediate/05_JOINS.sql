-- "JOINS"

-- NO join: Returns data from tables without combining them 
-- retrieve all data from customers and orders in two different results

select * from customers;
select * from orders;

-- "INNER JOIN"

-- get all customers along with their orders but only for customers 
-- who have placed an order
select c.first_name, o.order_date,o.sales from customers as c
inner join orders as o
on c.id = o.customer_id;