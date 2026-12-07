select 
event_time,
event_type,
product_id,
category_id,
category_code,
brand,
price,
user_id,
user_session,
source_file,
event_date 
from {{source('ecommerce','events_silver')}}