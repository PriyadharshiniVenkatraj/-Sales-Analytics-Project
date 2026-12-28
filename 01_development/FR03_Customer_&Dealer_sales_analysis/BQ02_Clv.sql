--Saving customer segment
-- RFM segments for retail customers - who sits in the top decile?
--Customer Segmentation?-Logic

--RFM
--R:Recency
--F: Frequency
--M-Monetary

create view customer_segment as
with last_date as(
select 
	max(so.order_date)::date business_last_date
from sales_orders so 
),
customer_data as(
select 
	so.customer_id,
	max(so.order_date)::date as customer_last_date,
	count(distinct so.order_id ) as frequency,
	sum(so.total_amount) as monetary
from sales_orders so
group by so.customer_id
),
rfm_values as(
select
	cd.customer_id,
	ld.business_last_date -cd.customer_last_date as recency,
	cd.frequency,
	cd.monetary 
from customer_data cd
cross join last_date ld
), rfm_score as (
select 
	*,
	ntile(5) over(order by recency desc) as recency_score,
	ntile(5) over(order by frequency asc) as frequency_score,
	ntile(5) over(order by monetary asc) as monetary_score, 
	ntile(10) over(order by monetary asc) as decile_value
from
	rfm_values
)
select 
	customer_id,
	recency_score + frequency_score + monetary_score as rfm_score_tot,
	case
		when recency_score=5 and frequency_score=5 and monetary_score=5 then 'Champion'
		when recency_score>=4 and frequency_score>=3 then 'Loyal'
		when recency_score>=2 and frequency_score<=2  then 'Risk'
		when recency_score=1 and frequency_score=1 then 'Lost'
		else 'Intermediate'
	end as RFM_Segment
from rfm_score 
	
--An approximate CLV per customer and per segment

SELECT * FROM sales_orders so 

/*
*Customer Lifetime Value (clv) = AoV * Purchase Frequency * Life Span
*Average Order Value (AoV) = Total revenue / Total Orders
*Purchase Frequncy = Total Orders / Life span
*Life Span = Last Order Date - First Order Date (Range)
*/

create view customer_clv as
with customer_order as(
select
	so.customer_id,
	sum(so.total_amount) as total_revenue,
	count(*) as total_orders,
	round((max(order_date)::date - min(order_date)::date) * 1.0 / 365.0, 2) as lifespan
from
	sales_orders so
group by 
	so.customer_id 
),
clv_values as (
select 
	customer_id,
	total_revenue * 1.0 / nullif(total_orders, 0) as AoV,
	total_orders * 1.0 / nullif(lifespan, 0) as PurchaseFreq,
	lifespan
from
	customer_order 
)
select
	customer_id,
	aov * purchasefreq * lifespan as clv
from
	clv_values
	

--CLV per segment
select 
	 cs.rfm_segment,
	 round(sum(cc.clv ),2) as tot_clv,
	 round(avg(cc.clv),2) as avg_clv
from customer_segment cs 
left join customer_clv cc on cc.customer_id = cs.customer_id 
group by cs.rfm_segment