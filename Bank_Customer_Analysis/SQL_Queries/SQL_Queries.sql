CREATE DATABASE bank_customer_db;

use bank_customer_db;
show tables;

SELECT * FROM bank_customers LIMIT 5;

-- Count total customers.

select count(*) as total_customers
from bank_customers;

--  Find average account balance.

select avg(balance) as avg_acc_balance
from bank_customers;

--  Identify top 10 customers by balance.

select  customer_id,country, gender, age, balance
from bank_customers
order by balance desc
limit 10;

-- Calculate customer distribution by country.

select country,count(customer_id) as no_of_customers
from bank_customers
group by country
order by no_of_customers desc;

--  Analyze customer churn status.

select churn,count(*) as total_customers
from bank_customers
group by churn;

--  Find customers with multiple bank products.

SELECT customer_id, country, gender, products_number
FROM bank_customers
WHERE products_number > 1
ORDER BY products_number DESC;

--  Calculate average age.

select avg(age) as avg_age
from bank_customers ;

--  Rank customers by balance.

select customer_id,country,balance,rank() over(order by balance desc) as balance_rank
from bank_customers;

--  Find gender-wise customer distribution.

select gender,count(*) as total_customers
from bank_customers
group by gender;

--  Find inactive customers. 

SELECT customer_id, country, gender, age, balance
FROM bank_customers
WHERE active_member = 0;
