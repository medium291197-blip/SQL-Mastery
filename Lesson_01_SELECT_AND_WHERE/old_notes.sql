-- Session-3 Select and where

-- =======================================================================
-- 1) Order by
-- =======================================================================

-- SELECT * FROM `yrana6-495616.yrana291197.Orders` order by order_date desc;
select * from yrana6-495616.day3.orders limit 10;

-- ==============================================================================================================================================
-- 1) Distinct | It is used to eliminate duplicate records and return only unique values from the result set. 
-- Multiple columns: Evaluates the combination of values across all selected columns
-- ==============================================================================================================================================

select distinct ship_mode from yrana291197.Orders;
-- ship_mode
-- Second Class
-- Standard Class
-- First Class
-- Same Day

select distinct ship_mode, segment from yrana291197.Orders limit 2;
-- ship_mode	segment
-- Second Class	Consumer
-- Standard Class	Consumer

-- ==============================================================================================================================================
-- 2) Filter data | where conditions work row by row
-- ==============================================================================================================================================

-- Select all rows where ship_mode = "First Class"
select * from yrana291197.Orders where ship_mode = 'First Class';

-- Select all rows where order_date = '2020-12-08'
select * from yrana291197.Orders where order_date = Date '2020-12-08';

-- Select all rows where quantity > 5
select order_date, quantity  from yrana291197.Orders where quantity > 5 order by quantity desc;

-- ==============================================================================================================================================
-- 3) Between | Boundary dates are also included
-- ==============================================================================================================================================
select order_date, quantity  from yrana291197.Orders where order_date between '2020-12-08' and '2020-12-10' order by quantity desc;

-- ==============================================================================================================================================
-- 4) in | Give list of values for which we need to filter
-- ==============================================================================================================================================

select * from yrana291197.Orders where ship_mode in ('First Class', 'Same Day');

-- ==============================================================================================================================================
-- 5) >= | Using > with string columns | sorting them in alphabetical order
-- ==============================================================================================================================================

select distinct ship_mode from yrana291197.Orders where ship_mode >= 'Second Class';
-- ship_mode
-- Second Class
-- Standard Class

-- ==============================================================================================================================================
-- 6) AND | Multiple conditions in where
-- Or -> increase rows
-- And -> decrease rows 
-- ==============================================================================================================================================
select row_id, ship_mode, quantity from yrana291197.Orders where ship_mode in ('Second Class') and quantity = 5 limit 2;

-- ==============================================================================================================================================
-- 7) Creating new columns from existing columns
-- ==============================================================================================================================================

select order_id, profit, sales,  profit/sales as ratio from yrana291197.Orders limit 2;


-- ==============================================================================================================================================
-- 8) CURRENT_DATETIME() | Get current date
-- ==============================================================================================================================================

select CURRENT_DATETIME();--2026-05-11T15:59:46.584015

-- ==============================================================================================================================================
-- 9) Pattern matching
-- ==============================================================================================================================================

-- Select all the customer where customer_name starts with c
select
 order_id, 
 order_date,
 customer_name
from yrana291197.Orders
where customer_name like "C%" -- C_anything_after_that
limit 2;

-- Select all the customer where customer_name ends with Allen
select
 order_id, 
 order_date,
 customer_name
from yrana291197.Orders
where customer_name like "%Allen" -- anything_before_that_allen
limit 2;

-- Select all the customers starting and ending with anything but should have "ven" in middle
select
 order_id, 
 order_date,
 customer_name
from yrana291197.Orders
where customer_name like "%ven%" -- anything_before_that_allen
limit 2;

-- ==============================================================================================================================================
-- upper function(changes to upper case)
-- ==============================================================================================================================================

select
 order_id, 
 order_date,
 customer_name
from yrana291197.Orders
where upper(customer_name) like "A%A" 
limit 2;

-- ==============================================================================================================================================
--  _ wildcard
-- Unlike the percent sign (%), which matches zero or more characters, the underscore is strict: it must match one character per underscore
-- ==============================================================================================================================================

select
 order_id, 
 order_date,
 customer_name
from yrana291197.Orders
where upper(customer_name) like "_L%" 
limit 2;
-- order_id	order_date	customer_name
-- CA-2019-153738	2019-09-20	Alejandro Grove
-- CA-2020-158610	2020-09-19	Clytie Kelty

-- Questions
-- 1- write a sql to get all the orders where customers name has "a" as second character and "d" as fourth character (58 rows)

select count(*) from (
  select * from yrana291197.Orders where customer_name like "_a_d%"
);--58

-- 2- write a sql to get all the orders placed in the month of dec 2020 (352 rows) 
select count(*) from (
  select * from yrana291197.Orders where order_date between date '2020-12-01' and date '2020-12-31'
);--352

-- 3(imp)- write a query to get all the orders where ship_mode is neither in 'Standard Class' nor in 'First Class' and ship_date is after nov 2020 (944 rows)
select count(*) from (
  select * from yrana291197.Orders where ship_mode != 'Standard Class' and ship_mode != 'First Class' and ship_date > '2020-11-30'
  );--944

-- 4(imp)- write a query to get all the orders where customer name neither start with "A" and nor ends with "n" (9815 rows)
select count(*) from (
  select * from yrana291197.Orders where customer_name not like 'A%' and customer_name not like '%n'
  );--6988

-- this also excludes cases like Aman Sharma which should be included as it doesn't end with n  

select count(*) from (
  select * from yrana291197.Orders where customer_name not like 'A%n' 
  );--9815

-- 5- write a query to get all the orders where profit is negative (1871 rows)
select count(*) from (
  select * from yrana291197.Orders where profit < 0 
  );--1871

-- 6- write a query to get all the orders where either quantity is less than 3 or profit is 0 (3348)
select count(*) from (
  select * from yrana291197.Orders where profit = 0 or quantity < 3
  );--3348

-- 7- your manager handles the sales for South region and he wants you to create a report of all the orders in his region where some discount is provided to the customers (815 rows)
select count(*) from (
  select * from yrana291197.Orders where Region = 'South' and discount > 0
  );--815

-- 8- write a query to find top 5 orders with highest sales in furniture category 
select * from yrana291197.Orders where category = 'Furniture' order by sales desc limit 5;

-- 9- write a query to find all the records in technology and furniture category for the orders placed in the year 2020 only (1021 rows)
select count(*) from (
  select * from yrana291197.Orders where category in  ('Furniture','Technology') and extract(year from order_date) in (2020)
  );--1021

-- 10-write a query to find all the orders where order date is in year 2020 but ship date is in 2021 (33 rows)
select count(*) from (
  select * from yrana291197.Orders where extract(year from ship_date) in (2021) and extract(year from order_date) in (2020)
  );--33















