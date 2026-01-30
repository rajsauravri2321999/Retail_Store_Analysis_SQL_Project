-- Level 4 : Multi table queries

# Q1. Retrieve order details along with the customer name.

select c.name as Customer_Name,
	   o.*
from Customers c inner join orders o
     on c.customer_id  = o.customer_id;
     
# Q2. Get list of products that have been sold.

select distinct p.name as Product_Name
from products p inner join order_items oi
     on p.product_id = oi.product_id
order by Product_Name;

# Q3. List all orders with their payment method.

select distinct o.Order_ID, p.method as Payment_Method
from Orders o inner join Payments p
     on o.order_id = p.order_id
order by Order_Id;

# Q4. Get list of customers and their orders.

Select c.Customer_ID, c.name as Customer_Name, c.email as Email_ID,
       count(distinct o.Order_ID) as Total_Orders_Placed
from customers c left join orders o
     on c.Customer_id = o.Customer_id
group by Customer_ID;

# Q5. List all products along with order item quantity.

Select p.name as Product_Name, sum(oi.quantity) as Total_Ordered_Qty
from products p left join order_items oi
     on p.product_id = oi.product_id
group by Product_Name order by Total_Ordered_Qty Desc;

# Q6. List all payments including those with no matching orders.

Select distinct py.Payment_ID, o.Order_Id, py.Amount_Paid
From Orders o Right Join Payments py
     on o.order_id = py.order_id;
     

     
# Q7. Combine data from three tables: customer, order, and payment.

Select c.Customer_Id, c.Name, c.Email, c.Phone, c.Created_at,
       o.Order_Id, o.Order_Date, o.Status, o.Total_Amount,
	   py.Payment_Id, py.Payment_Date, py.Amount_Paid, py.Method

From Customers c
     Join Orders o
     on c.Customer_Id = o.Customer_Id
	 Join Payments py
     on py.Order_Id = o.Order_Id;
     




