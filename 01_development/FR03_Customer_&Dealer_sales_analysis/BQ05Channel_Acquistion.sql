/*
 * Which acquistion_channel produces the highest-value customers?
*/

select *
from retail_customers rc 

select
	rc.acquisition_channel ,
	count(distinct rc.customer_id) as tot_cutomers,
	sum(so.total_amount) filter(where order_status = 'Delivered') as total_revenue,
	round(sum(so.total_amount) filter(where order_status = 'Delivered') * 1.0 /
	nullif(count(distinct rc.customer_id),0),2) as revenue_per_cust
from
	retail_customers rc
left join sales_orders so on rc.customer_id = so.customer_id 
group by
	rc.acquisition_channel
order by 
	revenue_per_cust desc 