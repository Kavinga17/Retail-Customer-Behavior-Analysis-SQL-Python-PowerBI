
select * from Customer_table;

/* Do suscribe customers spend more ?? Compare average spend and total revenue beetween suscribers and non subscribers....*/


select
subscription_status,
count(customer_id),
sum(purchase_amount_usd) Total_Revenue,
ROUND(avg(purchase_amount_usd),2) Average_Purchase_Amount
from Customer_table
group by subscription_status
