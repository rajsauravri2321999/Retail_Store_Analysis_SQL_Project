-- Level 5 : Subqueries (Inner Queries)

# Q1. List all products priced above the average product price.

Select name as Product_Name, Price
From products
Where Price > (Select avg(price) from products)
order by Product_Name;

# Q2. Find customers who have placed at least one order.

Select name as Customer_Name
From Customers
Where Customer_ID in (Select distinct Customer_Id From Orders);

# Q3. Show orders whose total amount is above the average for that customer.

Select * 
from (select *, avg(total_amount) over (partition by customer_id) as avg_amt from orders) t
where total_amount > avg_amt;

# Q4. Display customers who haven’t placed any orders.

Select * From Customers 
where Customer_Id not in (Select distinct Customer_Id 
                                 from orders);

# Q5. Show products that were never ordered.

Select * from products
where Product_Id not in (select distinct product_id 
						        from order_items);
                                

# Q6. Show highest value order per customer.

Select * 
From (Select *, max(total_amount) over (partition by Customer_id) as Max_amt
          from orders) t
where total_amount = Max_amt;


# Q7. Highest Order Per Customer (Including Names).
     
Select *
From (Select c.name as Customer_Name, o.*,
       max(o.total_amount) over (partition by o.customer_id) as Max_amt
From customers c join orders o
     on c.customer_id = o.customer_id) t
Where total_amount = Max_amt;




