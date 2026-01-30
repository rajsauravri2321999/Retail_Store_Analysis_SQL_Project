-- Level 2 : Filtering & Formatting

# Q1. Retrieve orders where customer information is missing (possibly due to data migration or deletion)

select * from orders
where customer_id not in (select customer_id from customers) or customer_id is null;

# Q2. Display customer names and emails using column aliases for frontend readability.

select name as Customer_Name, email as Email_ID from customers;

# Q3. Calculate total value per item ordered by multiplying quantity and item price.

select Product_Id, Quantity, Item_Price,
       round(Quantity * Item_Price,2) as Total_Value_Per_Item
       from order_Items;

# Q4. Combine customer name and phone number in a single column.

select name as Customer_Name, Phone, concat(name," - ",phone) as Customer_Name_Phone
from Customers;

# Q5. Extract only the date part from order timestamps for date-wise reporting.

select Order_Id, Customer_Id, Date(order_Date) as Order_Date
from orders;

# Q6. List products that do not have any stock left.

select name as Product_Name, Stock_Quantity
from products
where stock_Quantity = 0;

