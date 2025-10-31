select * from Customer_table;

/*Wich are the Top 5 products with the highest average review rating??*/

select item_purchased ,round(AVG(review_rating::numeric),2) as Average_Review
from Customer_table
Group By  item_purchased
Order By AVG(review_rating) DESC 
limit 5