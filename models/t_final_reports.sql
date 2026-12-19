
with customers_1 as (
        
    select *  from {{ ref('eph_customers') }}

),

orders_1 as (

    select * from {{ ref('eph_orders') }}

),

customer_orders as (

    select
        customer_id,
        min(order_date) as first_order_date,
        max(order_date) as most_recent_order_date,
        count(*) as number_of_orders
    from orders_1
    group by customer_id

),

final as (

    select
        customers_1.customer_id,
        customers_1.first_name,
        customers_1.last_name,
        customer_orders.first_order_date,
        customer_orders.most_recent_order_date,
        coalesce(customer_orders.number_of_orders, 0)
            as number_of_orders

    from customers_1

    left join customer_orders
        on customers_1.customer_id = customer_orders.customer_id

)

select * from final
