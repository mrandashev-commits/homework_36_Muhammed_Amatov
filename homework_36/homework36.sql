-- Задание 1
select p.name, date(a.action_date) as data_postavki, a.qty, (a.qty * a.price) as summa
from actions a
join products p on a.product_id = p.id
join categories c on p.category_id = c.id
where c.name = 'Monitors' 
and a.action_date < '2017-01-01'
order by a.qty desc
limit 5;

-- Задание 2
select p.name as product_name, s.name as supplier_name, a.qty, a.action_date
from actions a
join products p on a.product_id = p.id
join suppliers s on a.supplier_id = s.id
where a.action_date between '2016-01-01 00:00:00' and '2016-01-31 23:59:59'
order by a.action_date desc;

-- Задание 3
select distinct p.name
from actions a
join products p on a.product_id = p.id
where a.action_date between '2017-01-01' and '2017-12-31';