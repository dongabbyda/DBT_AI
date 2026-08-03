with customers as (

    select * from {{ ref('stg_customers') }}

),

orders as (

    select * from {{ ref('stg_orders') }}

),

final as (

    select
        customers.id as customer_id,
        customers.first_name,
        customers.last_name

    from customers
    left join orders on orders.user_id = customers.id
    where orders.id is null

)

select * from final
