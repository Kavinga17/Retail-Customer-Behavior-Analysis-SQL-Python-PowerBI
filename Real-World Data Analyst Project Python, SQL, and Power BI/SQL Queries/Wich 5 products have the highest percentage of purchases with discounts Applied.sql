
select * from customer_table;

/*Wich 5 products have the highest percentage of purchases with discounts Applied??*/

select item_purchased, 
ROUND(100*sum(case when discount_applied = 'Yes' Then 1 ELSE 0 END)/COUNT(*),2) as discount_rate 
from customer_table
group by item_purchased 
Order by discount_rate DESC
limit 5

