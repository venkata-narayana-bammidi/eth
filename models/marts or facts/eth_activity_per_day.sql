{{config(
    materialized='table',
    tags=['daily']
)}}
select
date,
transaction_category,
count(*) as tx_count,
{{ conversion('value', 18) }} as sum_eth_value

from {{ ref('stg_transactions_enrinched') }}

group by 
date,
transaction_category 

