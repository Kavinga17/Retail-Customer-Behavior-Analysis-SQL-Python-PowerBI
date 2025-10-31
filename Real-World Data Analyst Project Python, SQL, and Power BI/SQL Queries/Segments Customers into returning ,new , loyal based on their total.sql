

/*Segments Customers into returning ,new , loyal based on their total*/

;with customer_seg as(
	select customer_id,
	previous_purchases,
	case 
	    when previous_purchases = 1 then 'New'
		when previous_purchases between 2 and 10 then 'Returning'
		else 'Loyal'
	 
        end as customer_type
from customer_table 

)


select customer_type , count(*) AS "number_of_customers"
from customer_seg
group by customer_type
