/*Compare the Average Purchas Amounts between Standerd and express Shipping*/

select * from Customer_table,

select ROUND(AVG(purchase_amount_usd),2),
shipping_type
from Customer_table
where shipping_type in ('Standard','Express')
group by shipping_type
