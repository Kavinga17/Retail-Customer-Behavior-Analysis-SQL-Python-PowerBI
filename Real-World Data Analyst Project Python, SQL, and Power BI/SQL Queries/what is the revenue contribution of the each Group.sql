
/*what is the revenue contribution of the each Group*/

select age_group,
sum(purchase_amount_usd) as Total_Revenue 
from customer_table
group by age_group
order by Total_Revenue DESC