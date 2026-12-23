-- defining payment methods 
-- one row per order, one column per payment_method (Successful payments only)

{% set payment_methods = ['credit_card', 'gift_card', 'bank_transfer', 'paypal']%}

--Filters successful payments
with payments as (

    select * from {{ref('stg_northvale__payments')}}
    where payment_status = 'success'
)

select order_id,

-- for loop to make the pivot as per the status
-- Dynamically creates payment columns
    {% for method in payment_methods %}
    sum(case when payment_method = '{{ method }}' then amount else 0 end ) as {{ method }}_amount,
    {% endfor %}
    sum(amount) as total_paid
from payments
group by order_id


-- we are pivoting only the payment which have 'success' state

--