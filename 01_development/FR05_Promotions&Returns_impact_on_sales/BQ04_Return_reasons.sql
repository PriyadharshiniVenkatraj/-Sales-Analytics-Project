/*
 * Most common return reasons, and which products or channels concentrate them.
*/


select * from "returns" r 

--most common reasons

select
	r.reason ,
	count(*) as tot_reasons,
	sol.part_id 
from
	"returns" r
join return_lines rl on r.return_id = rl.return_id 
join sales_order_lines sol on sol.order_line_id  = rl.order_line_id 
group by
	r.reason,
	sol.part_id 
order by
	tot_reasons desc


-- sales_channel
select
	r.reason ,
	count(*) as tot_reasons
from
	"returns" r
join sales_orders so on so.order_id  = r.order_id 
group by
	r.reason,
	so.channel 
order by
	tot_reasons desc	