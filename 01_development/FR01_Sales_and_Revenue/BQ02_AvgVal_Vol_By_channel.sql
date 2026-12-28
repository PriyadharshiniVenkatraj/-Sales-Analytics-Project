select * from sales_orders so 

--Calculate Avg Order Val & Vol By Channel

select 
	channel,
	round(AVG(so.total_amount),2) as avg_val,
	count(so.order_id ) as volume
from 
	sales_orders so 
where 
	so.order_status = 'Delivered'
group by channel 