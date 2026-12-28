/*
 * Does promoted order value/volume outperform non-promoted, net of the discount given?
 */

select
	case
		when so.promotion_id is not null then 'Promoted'
		else 'Not Promoted'
	end as promo_flag,
	count(*) as order_vol,
	round(avg(so.subtotal), 2) as avg_gross_val,
	round(avg(so.discount_amount), 2) as avg_dis_val,
	round(avg(so.total_amount), 2) as avg_net
from
	sales_orders so
where
	so.order_status = 'Delivered'
group by
	promo_flag