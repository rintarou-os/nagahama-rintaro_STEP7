--設問1
select *
from `users`;

--2
select *
from `users`
where created_at >= '2024-01-01'
and created_at <'2025';

--3
select 
from `users`
where `age` < '30'
and gender = 'female';

--4
select
product_name,price
from `product`;

--5
SELECT users.name, orders.order_date
FROM `orders`
JOIN `users`
ON orders.user_id = users.id;

--6
select
products.product_name,
order_items.quantity,
products.price,
products.price * order_items.quantity AS '合計'
from `order_items`
join `products`
on order_items.product_id = products.id;

--7
select
users.name,
count(orders.id)as order_count
from `users`
left join orders
on users.id = orders.user_id
group by users.id,users.name;

--8
select
users.name,
sum(products.price * order_items.quantity)as total
FROM `users`
JOIN `orders`
ON users.id = orders.user_id
JOIN order_items
ON orders.id = order_items.order_id
JOIN products
ON order_items.product_id = products.id
GROUP BY users.id, users.name;

--9
select
users.name,
sum(products.price * order_items.quantity) as total
from
`users`
join
`orders`
ON users.id = orders.user_id
JOIN order_items
ON orders.id = order_items.order_id
JOIN products
ON order_items.product_id = products.id
group by users.id,users.name
group by total desc
limit 1;

--10
select
products.product_name,
sum(order_items.quantity)as total
from `order_items`
join
`products`
on order_items.product_id = products.id
group by products.id,products.product_name;

--11
select
`users` *
from  
`users`
left JOIN
`orders`
on
users.id = orders.users_id
where orders.id is null;

--12
select
`order_id`
from`order_items`
group by
order_id
having count(distinct product_id) >= 2;

--13
select distinct
users.name
from
`users`
join
`orders`
ON users.id = orders.user_id
JOIN `order_items`
ON orders.id = order_items.order_id
JOIN `products`
ON order_items.product_id = products.id
where
products.product_name = 'テレビ';

--14
SELECT
 orders.order_date,
  users.name,
  products.product_name,
  order_items.quantity,
  products.price * order_items.quantity AS total
FROM `order_items`
JOIN `orders`
ON order_items.order_id = orders.id
JOIN `users`
ON orders.user_id = users.id
JOIN `products`
ON order_items.product_id = products.id;

--15
select
products.product_name,
sum(order_items.quantity)as total
from`order_items`
join `products`
on order_items.product_id = products.id
group by products.id,products.product_name
order by total desc
limit 1;

--16
select
  DATE_FORMAT(order_date, '%Y-%m') AS order_month,
  COUNT(*) AS order_count
FROM orders
GROUP BY DATE_FORMAT(order_date, '%Y-%m');

--17
select
products.*
from `products`
left join `order_items`
on products.id, = order_items.product.id
where order_items.id is null;

--18
create index idx_order_items_product_id
on order_items(product_id);

--19
select
users.name,
avg(total.total)as average_order_amount
from `users`
join `orders`
on users.id = orders.user_id
join(
    select
    orders.id as order_id,
    sum(products.price * order_items.quantity)as order_total
    from `orders`
    join `orders_items`
    on order.id = order_items.order_id
    group by orders.id
)as order_totals
on orders.id = order_totals.order_id
group by users.id,users.name;

--20
select
users.name,
max(orders.order_date)as latest_order_date
from `users`
join `orders`
on users.id = orders.user_id
group by user.id,users.name;

--21
insert into users(id, name, age, gender, created_at)
values(6, '中村愛', 25, 'female', '2025-06-01');

--22
insert into products(id,product_name,price)
values (6,'エアコン', 60000);

--23
insert into orders(id,user_id,order_date)
values(10,1,'2025-06-10');

--24
insert into order_items(id,order_id,product_id,quantity)
values (10,10,6,1);

--25
update users
set age = 24
where name ='田中美咲';

--26
update products
set price = price * 1.1;

--27
update orders
set order_date = '2024-05-01'
where order_date < '2024-05-01';

--28
DELETE FROM order_items
WHERE order_id IN (
  SELECT id
  FROM orders
  WHERE user_id = (
    SELECT id
    FROM users
    WHERE name = '高橋健一'
  )
);

DELETE FROM orders
WHERE user_id = (
  SELECT id
  FROM users
  WHERE name = '高橋健一'
);

delete from users
where name='高橋健一';

--29
delete from order_items
where order_id = 5;

--30
delete from products
where id not in(
    select distinct product_id
    from order_items
);