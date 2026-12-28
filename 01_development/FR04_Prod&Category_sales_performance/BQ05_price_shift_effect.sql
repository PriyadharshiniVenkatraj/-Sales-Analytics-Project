select *
from price_history ph 

select * from sales_order_lines sol 

select * from sales_orders so 

with prev_price_table as (
select
	ph.part_id ,
	ph.effective_date as change_date,
	ph.list_price as curr_price,
	lag(ph.list_price) over (partition by ph.part_id
order by
	ph.effective_date) as prev_price
from
	price_history ph
),
price_change_table as (
select
	*
from
	prev_price_table
where
	prev_price is not null
	and prev_price <> curr_price 
)
select
	pct.*,
	(curr_price - prev_price)*100.0 / prev_price as price_chnage_pct,
	coalesce(sum(sol.quantity) filter (
where
	so.order_date < pct.change_date
	and so.order_date >= pct.change_date - interval '30 days'), 0) as vol_bef_30_days,
	coalesce (sum(sol.quantity) filter(where so.order_date > pct.change_date and so.order_date <= pct.change_date + interval '30 days'),
	0) as vol_after_30days
from
	price_change_table pct
join sales_order_lines sol on
	sol.part_id = pct.part_id
join sales_orders so on
	so.order_id = sol.order_id
	and so.order_status = 'Delivered'
group by
	pct.part_id ,
	pct.change_date ,
	pct.prev_price ,
	pct.curr_price
order by
	pct.part_id ,
	pct.change_date 