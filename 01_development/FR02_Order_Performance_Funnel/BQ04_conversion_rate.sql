--channel-wise order conversion & cancellation rate

select * from sales_orders so 

select distinct order_status from sales_orders so 

select
	channel, 
	count(*) filter (
where
	order_status in ('Confirmed', 'Shipped', 'Delivered')) as converted_orders,
	round(count(*) filter (where order_status in ('Confirmed', 'Shipped', 'Delivered'))* 100.0 / count(*), 1) as conversion_rate,
	count(*) filter (where order_status='Cancelled') as cancelled_orders,
	round(count(*) filter (where order_status='Cancelled')*100.0 / count(*),1) as cancelled_per
from
	sales_orders so
group by
	channel