-- using join
select customers.name as customers
from customers left join orders on(customers.id = orders.customerid)
where orders.id is null;

-- using subquery

select name as customers
from Customers
where id not in (select customerid from orders);