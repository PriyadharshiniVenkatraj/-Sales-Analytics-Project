--order-status funnel - what share of oredrs reach Confirmed, Shipped, and Delivered, and what share end in Cancelled?

select *
from sales_orders so 

--identify orders
select 
	so.order_id,
	case when so.order_status in ('Confirmed', 'Shipped', 'Delivered')  then 1 else 0 end as confirmed,
	case when so.order_status in ('Shipped', 'Delivered') then 1 else 0 end as shipped,
	case when so.order_status = 'Delivered' then 1 else 0 end as delivered,
	case when so.order_status = 'Cancelled' then 1 else 0 end as cancelled
from
	sales_orders so 
	
--caluate  no. of orders
	
with order_stage as (
	select 
		so.order_id,
		case when so.order_status in ('Confirmed', 'Shipped', 'Delivered')  then 1 else 0 end as confirmed,
		case when so.order_status in ('Shipped', 'Delivered') then 1 else 0 end as shipped,
		case when so.order_status = 'Delivered' then 1 else 0 end as delivered,
		case when so.order_status = 'Cancelled' then 1 else 0 end as cancelled
	from
		sales_orders so 
), order_totals as (
	select 
		count(order_id ) as total_orders,
		sum(confirmed) as confirmed_orders,
		sum(shipped) as shipped_ordres,
		sum(delivered ) as delivered_orders,
		sum(cancelled ) as cancelled_orders
	from 
		order_stage
)
select 
	stage, 
	totals,
	round(percentage, 2)
from order_totals 
cross join lateral(
	values
	('Total Orders', total_orders, 100.0),
	('Confirmed Orders', confirmed_orders, confirmed_orders * 100.0/total_orders),
	('Shipped Orders', shipped_ordres, shipped_ordres * 100.0/total_orders),
	('Delivered orders', delivered_orders, delivered_orders * 100.0 / total_orders),
	('Cancelled Orders', cancelled_orders, cancelled_orders * 100.0 / total_orders)
	) as metrices (stage, totals, percentage)