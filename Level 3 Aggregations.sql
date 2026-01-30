-- Level 3 : Aggregations

# Q1. Count the total number of orders placed.

select count(distinct order_id) as Total_Order_Placed
from orders;

# Q2. Calculate the total revenue collected from all orders.

select Round(sum(Quantity * Item_Price),2) as Total_Revenue
from order_items;

# Q3. Calculate the average order value.

select round((sum(Quantity * Item_Price) / count(distinct Order_id)),2)
as Average_Order_Value
from order_items;

# Q4. Count the number of customers who have placed at least one order.

select count(distinct customer_id) as Total_Customers
from orders;

# Q5. Find the number of orders placed by each customer.

select Customer_ID, count(order_Id) as Total_Orders
from orders
group by Customer_ID order by Total_Orders Desc;

# Q6. Find total sales amount made by each customer.

select Customer_ID, sum(total_amount) as Total_Sales_Amount
from orders
group by Customer_ID order by Total_Sales_Amount desc;

# Q7. List the number of products sold per category.

select Category, count(distinct name) as Number_Of_Products
from products
group by Category order by Number_Of_Products Desc;

# Q8. Find the average item price per category.

select Category, round((sum(Price)/ count(distinct name)),2) as Average_Item_Price
from products
group by Category order by Average_Item_Price desc;

# Q9. Show number of orders placed per day.

select dayname(order_date) as Days, count(distinct order_id) as Num_Of_Orders
from orders
group by Days order by Num_Of_Orders Desc;

# Q10. List total payments received per payment method.

select method as Payment_Method, sum(amount_paid) as Total_Payments
from payments
group by Payment_Method order by Total_Payments Desc;


