
/*what is the total revenue Genarated by male vs female customer? */



Select sum(purchase_amount_usd) AS reven,
gender
from  customer_table
Group By gender