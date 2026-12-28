-- operators 
-- "comparison operators"


-- retrive all customers who are form germany
select * from customers 
where country = 'Germany';

-- retrive all customers who are not form germany

select * from customers 
where country != 'Germany';


-- retrive all customers with a score greater than 500
select * from customers 
where score >500;

-- retirve all customers with a score of 500 or more

select * from customers 
where score >=500;

-- retrive all customers with a score lower than 500
select * from customers 
where score <500;

-- retirve all customers with a score of 500 or less

select * from customers 
where score <=500;




-- retrieve all customers who are form USA and have a score 
-- greter than 500

select * from customers 
where country = 'USA' and score>500;


-- retrieve all customers who are either from the USA or have a score greter than 500
select * from customers
where country = 'USA' or score >500;

--  retrieve all customers with a score NOT less than 500
select * from customers 
where not score <500;

-- range operator (between)

-- retrieve all customers whose score falls in the range between 100 and 500
select * from customers 
where score between 100 and 500;



-- "IN or NOT IN operator"

-- retrieve all customers form either germany or USA
select * from customers 
where country in ('Germany','USA');


-- "LIKE"

-- find all customers whose first name starts with 'M'

select * from customers 
where first_name like 'M%';

-- find all customers whose first name ends with 'n'

select * from customers 
where first_name like '%n';

-- find all customers whose first name contain 'r'
select * from customers 
where first_name like '%r%';

-- find all customers whose firstname has 'r' in the third position
select * from customers 
where first_name like '__r%';


