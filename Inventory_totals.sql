select prod.name, prod.productnumber, SUM(pinv.quantity)
from production.product prod
join production.productinventory pinv on pinv.productid = prod.productid
group by prod.name, prod.productnumber
order by prod.name