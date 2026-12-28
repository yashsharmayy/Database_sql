-- "create"
CREATE TABLE PERSONS (
	ID VARCHAR(10) PRIMARY KEY NOT NULL,
	PERSON_DATE VARCHAR(50) NOT NULL,
	BIRTH_DATE DATE,
	PHONE BIGINT
);

-- "alter"
-- add a new column called email to the persons table
ALTER TABLE PERSONS
ADD EMAIL VARCHAR(30) NOT NULL;

-- remove the column phone from the persons table
alter table persons
drop column phone;

-- delete the table persons from the database 
drop table persons;