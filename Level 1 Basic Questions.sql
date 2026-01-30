-- Level 1 : Basic Questions

# Q1. Retrieve customer names and emails for email marketing.

select name, email from customers;

# Q2. View complete product catalog with all available details.

select * from products;

# Q3. List all unique product categories.

select distinct category from products;

# Q4. Show all products priced above ₹1,000.

select name as Product_Name, Price from products where price > 1000;

# Q5. Display products within a mid-range price bracket (₹2,000 to ₹5,000).

select name as Product_Name, Price from products
where price > 2000 and price < 5000;

# Q6. Fetch data for specific customer IDs (e.g., from loyalty program list)

select customer_id, name, email, phone from customers where customer_id = 12;

# Q7. Identify customers whose names start with the letter ‘A'.

select name from customers where name like "A%";

# Q8. List electronics products priced under ₹3,000.

select name as Electronics_Products, Price from products
where category = 'Electronics' and price < 3000;

# Q9. Display product names and prices in descending order of price

select name as Product_Name, Price from products
order by Price desc;

# Q10. Display product names and prices, sorted by price and then by name.

select name as Product_Name, Price from products
order by Price desc, Product_Name asc;



 