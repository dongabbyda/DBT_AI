with orders as (

    select * from {{ ref('stg_orders') }}

),

customers as (

    select * from {{ ref('stg_customers') }}

),

final as (

    select
        orders.id as order_id,
        orders.user_id as customer_id,
        customers.first_name,
        customers.last_name,
        orders.order_date,
        orders.status as order_status

    from orders
    left join customers on orders.user_id = customers.id

)

select * from final
