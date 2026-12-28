--Average order-to-ship and order-to-delivery cycle time by channel, from shippments.

select * from sales_orders so 

select * from shipments s

--Ensure duplicate orders
select
	so.order_id,
	count(*)
from
	sales_orders so 
group by
	order_id 
having count(*)>1;

--Calculate the shipping cycle
select
	so.order_id,
	so.channel,
	so.order_date,
	s.ship_date,
	s.ship_date - so.order_date::date as shipping_days
from
	sales_orders so
left join shipments s on so.order_id= s.order_id 
where s.ship_date is not null 
order by shipping_days desc

--Calculate delivery cycle
select
	so.order_id,
	so.channel,
	so.order_date,
	s.delivery_date,
	s.delivery_date  - so.order_date::date as delivery_days
from
	sales_orders so
left join shipments s on so.order_id= s.order_id 
where s.delivery_date is not null 
order by delivery_days  desc

--Combinig both the cycles, cal avg/median
with shipping_cycle as(
select
	so.order_id,
	so.channel,
	so.order_date,
	s.ship_date,
	s.ship_date - so.order_date::date as shipping_days
from
	sales_orders so
left join shipments s on so.order_id = s.order_id 
where s.ship_date is not null 
order by shipping_days  desc
),
delivery_cycle as (
select
	so.order_id,
	so.channel,
	so.order_date,
	s.delivery_date ,
	s.delivery_date - so.order_date::date as delivery_days
from
	sales_orders so
left join shipments s on
	so.order_id = s.order_id
where
	s.delivery_date is not null
order by
	delivery_days desc
)
select 
	shipping_cycle.channel ,
	round(avg(shipping_cycle.shipping_days),2) as avg_shipping_days ,
	PERCENTILE_CONT(0.5) within group (order by shipping_days) as median_shiping_days,
	round(avg(dc.delivery_days),2) as avg_delivery_days,
	PERCENTILE_CONT(0.5) within group (order by dc.delivery_days) as median_delivery_days
from
	shipping_cycle 
left join 
	delivery_cycle dc on shipping_cycle.order_id = dc.order_id
group by 
	shipping_cycle.channel 


