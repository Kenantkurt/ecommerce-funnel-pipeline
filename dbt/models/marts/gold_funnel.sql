with x as (
    select date_format(event_date, 'yyyy-MM')                                    as month,
count(distinct case when event_type = 'view'     then user_id end)   as viewers,
count(distinct case when event_type = 'cart'     then user_id end)   as carters,
count(distinct case when event_type = 'purchase' then user_id end)   as buyers
from {{ref('stg_events')}}
where event_date >= '2019-12-01'
group by month
)

select month,
viewers,
carters,
buyers,
viewers - carters                  as lost_at_cart,
carters - buyers                   as lost_at_purchase,
round(carters / viewers * 100, 1)  as cart_rate_pct,
round(buyers  / viewers * 100, 1)  as purchase_rate_pct,
round(buyers  / carters *100, 1)   as cart_to_purchase_pct
from x 