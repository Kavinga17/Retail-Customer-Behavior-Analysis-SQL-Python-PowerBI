
select * from Customer_table;

/*Wich customers used a discount but still spent more that the Average Purchase Amount?*/


select customer_id,purchase_amount_usd
from Customer_table
where discount_applied = 'Yes' and purchase_amount_usd > (select avg(purchase_amount_usd) Average_Purchase_amount from Customer_table )

