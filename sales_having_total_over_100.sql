-- Get order numbers where the quantity of items
-- was greater than 100

select salesorderid, sum(orderqty) as TotalQty
from salesorderdetail

group by salesorderid
having sum(orderqty) > 100
order by TotalQty