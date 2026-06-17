-- Line-grain fact source: order details enriched with order-header context and
-- the standard Northwind revenue calculations.
with order_details as (
    select * from {{ ref('stg_northwind__order_details') }}
),

orders as (
    select * from {{ ref('stg_northwind__orders') }}
)

select
    -- degenerate / foreign keys
    order_details.order_id,
    order_details.product_id,
    orders.customer_id,
    orders.employee_id,
    orders.shipper_id,
    cast(orders.ordered_at as date) as order_date,

    -- line attributes
    order_details.unit_price,
    order_details.quantity,
    order_details.discount_rate,

    -- measures (Northwind revenue convention: discount applies to the line total)
    order_details.unit_price * order_details.quantity as gross_amount,
    round(order_details.unit_price * order_details.quantity * order_details.discount_rate, 2) as discount_amount,
    round(order_details.unit_price * order_details.quantity * (1 - order_details.discount_rate), 2) as net_amount
from order_details
inner join orders on order_details.order_id = orders.order_id
