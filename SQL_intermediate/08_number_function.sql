-- "NUMBER FUNCTION"
-- ROUND: roundoff

select 3.1526 , ROUND(3.1526, 3) as rounded;
select 3.1526 , ROUND(3.1526, 2) as rounded;
select 3.1526 , ROUND(3.1526, 1) as rounded;
select 3.1526 , ROUND(3.1526, 0) as rounded;

-- ABS: absoult, convert any negative number into positive like modulus

select -10 , abs(-10), abs(10);



