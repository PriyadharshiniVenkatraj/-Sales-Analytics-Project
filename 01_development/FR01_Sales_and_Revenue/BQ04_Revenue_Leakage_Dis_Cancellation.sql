-- Revenue lost to cancellations, and discount rate a a % of gross
/*
 * * Cancelled_per = (cancelled_amt)*100.0 / (Booked_amt+Cancelled_amt)
 * discount_per = dis_amount*100.0 / Gross_amt
 * *
 */
select *
from sales_orders so 

with calculated_table as(
	select 
		date_trunc('month', so.order_date)::date as month_start,
		sum(so.total_amount ) filter (where so.order_status = 'Delivered') as booked_revenue,
		sum(so.total_amount ) filter (where so.order_status = 'Cancelled') as cancelled_revenue,
		sum(so.discount_amount ) filter (where so.order_status = 'Delivered') as Discount_amt,
		sum(so.subtotal ) filter (where so.order_status = 'Delivered') as gross_amt
	from
		sales_orders so 
	group by 
		month_start 
)
select 
	month_start,
	round((cancelled_revenue * 100.0) / nullif((booked_revenue + cancelled_revenue ),0),2) as cancelled_per,
	round((discount_amt * 100.0) / nulif(gross_amt,2), 0)  as discount_per
from 
	calculated_table
order by
	month_start 