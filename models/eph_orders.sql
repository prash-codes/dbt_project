{{
    config(
        materialized='ephemeral'
    )
}}

select
        order_id,
        customer_id,
        order_date,
        status
    from {{ source('s1', 'orders') }}