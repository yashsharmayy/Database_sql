-- "STRING FUNCTION"

-- ": Manipulation"

-- 'CONCAT'

/* Concatenate first name and country into one coloumn */

select * from customers;

select concat(firstname ,'-', country) as name_country from customers;



-- 	'UPPER & LOWER'

-- convert first name to lowercase
select lower(firstname) from customers;

-- convert first name to uppercase
select upper(firstname) from customers;


-- "TRIM"
-- Find customers whose firstname containes leading or trailing spaces

select firstname from customers 
where firstname != trim(firstname);

select * from customers;

-- "REPLACE"


select '123-456-789' as phone, replace('123-456-789','-','/') ;

-- replace file extence from txt to csv
select 'report.txt' as txt , replace('report.txt','.txt','.csv') as csv_textention;


-- ":calculation"

-- Length: caluclate the length

-- calculate the length of each customer firstname

select firstname , length(firstname) from customers;


-- "String extraction"


-- 'LEFT': Extracts specific number of characters form the start

-- retrieve the first two characters of each first name 
select firstname , left(trim(firstname),2) as first_two_char from customers;



-- 'RIGHT': Extracts specific number of characters from the end

-- retrieve the last two characters of each first name 
select firstname , right(trim(firstname),2) as first_two_char from customers;



-- 'substring': extracts a part of string at a specified position

-- retrieve a list of customers first names removing the first character

select firstname , substring(firstname,2,length(firstname)) as sub_name from customers;











