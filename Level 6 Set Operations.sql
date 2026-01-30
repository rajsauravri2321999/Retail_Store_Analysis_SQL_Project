-- Level 6 : Set Operations

# Q1. List all customers who have either placed an order or written a product review.

Select c.name as Customer_Name,
	   c.email as Email_ID,
       c.phone as Phone_No
From Customers c
     Left Join Orders o
     on c.Customer_Id = o.customer_id
     
UNION

Select c.name as Customer_Name,
	   c.email as Email_ID,
       c.phone as Phone_No
From Customers c
     Left Join product_reviews pr
	 on c.Customer_Id = pr.customer_id
     
order by Customer_Name Asc;


# Q2. List all customers who have placed an order as well as reviewed a product.


     
Select Customer_ID,
	   name as Customer_Name,
       email as Email_Id,
       phone as Phone_No
From Customers

Where Customer_ID in (
Select distinct o.Customer_ID
From Orders o
Join product_reviews pr
     on o.customer_id = pr.customer_id
);