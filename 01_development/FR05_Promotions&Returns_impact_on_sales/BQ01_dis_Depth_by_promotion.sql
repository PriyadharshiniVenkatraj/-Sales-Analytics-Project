/*
 *Promo-code redemption rate and average discount depth (discount_amt / subtotal)
 *by promotion 
 *
 *
 *1. High Redemption Rate & Low Discount Depth => High Preferences
 *2. High Redemption Rate & High Discount Depth => 2nd high Preferences
 *3. Low Redemption Rate & Low Discount Depth => 3rd Preferences
 *4, High Redemption Rate & Low Discount Depth => Very low Preferences
 */

select * from promotions p 

select * from sales_orders so 

with total_orders as (
select
	count(so.*) as delivered_orders
from
	sales_orders so
where
	so.order_status = 'Delivered'
)
select
	p.promotion_id ,
	p.promo_code ,
	p.discount_type ,
	p.discount_value,
	count(so.order_id) as redemption_count,
	round(count(so.order_id) * 100.0 / nullif(tot.delivered_orders, 0), 2) as redemption_rate,
	round(sum(so.discount_amount) / nullif(sum(so.subtotal), 0), 2) as avg_dis_depth
from
	promotions p
left join sales_orders so on
	p.promotion_id = so.promotion_id
	and so.order_status = 'Delivered'
cross join total_orders tot
group by
	p.promotion_id ,
	p.promo_code ,
	p.discount_type ,
	p.discount_value,
	tot.delivered_orders
order by
	redemption_rate desc,
	avg_dis_depth asc