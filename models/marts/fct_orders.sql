-- Fact table at order grain (one row per order), aggregating line items and
-- adding order-level fulfilment measures.
with orders as (
    select * from {{ ref('stg_northwind__orders') }}
),

items as (
    select
        order_id,
        count(*)              as line_count,
        sum(quantity)         as total_quantity,
        sum(gross_amount)     as gross_amount,
        sum(discount_amount)  as discount_amount,
        sum(net_amount)       as net_amount
    from {{ ref('int_order_items__joined') }}
    group by order_id
)

select
    -- foreign keys
    orders.order_id,
    orders.customer_id,
    orders.employee_id,
    orders.shipper_id,
    cast(orders.ordered_at as date)    as order_date_day,
    cast(orders.required_at as date)   as required_date_day,
    cast(orders.shipped_at as date)    as shipped_date_day,

    -- measures
    items.line_count,
    items.total_quantity,
    items.gross_amount,
    items.discount_amount,
    items.net_amount                                       as order_total,
    orders.freight,
    date_diff('day', orders.ordered_at, orders.shipped_at) as days_to_ship,
    orders.shipped_at is not null                          as is_shipped,
    (orders.shipped_at is not null
        and orders.shipped_at > orders.required_at)        as is_late
from orders
left join items on orders.order_id = items.order_id
