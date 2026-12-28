/*
 *How does dealer tier performance differ in terms of average credit limit, average delivered revenue per dealer, and creadit utilization?
 * 
 */

select * from dealers d 

select * from sales_orders so 

with data as(
select
	d.dealer_tier ,
	d.dealer_id ,
	d.credit_limit ,
	sum(so.total_amount) as total_revenue
from
	dealers d
left join sales_orders so on
	so.dealer_id = d.dealer_id
where
	so.dealer_id is not null and so.order_status = 'Delivered'
group by
	d.dealer_tier ,
	d.dealer_id ,
	d.credit_limit
)
select
	dealer_tier ,
	count(dealer_id) as tot_dealers,
	round(avg(credit_limit),2) as avg_credit_lmt, 
	round(avg(total_revenue),2) as avg_revenue_per_dealer,
    ROUND((SUM(total_revenue) / NULLIF(SUM(credit_limit), 0)) * 100, 2) AS credit_utilization_pct
from
	data
group by
	dealer_tier 