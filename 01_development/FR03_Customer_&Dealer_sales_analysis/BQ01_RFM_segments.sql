-- RFM segments for retail customers - who sits in the top decile?
--Customer Segmentation?-Logic

--RFM
--R:Recency
--F: Frequency
--M-Monetary

select * from sales_orders so 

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
	where decile_value=10
	order by rfm_score_tot desc
	

