{{
    config(
        materialized='table',
        transient=false
    )
}}

select cust_data.c_custkey as customer_key,cust_data.c_name as customer_name,cust_data.c_address as address,nation_data.n_name as nation from {{ source('src', 'tbl_cust_data') }} cust_data
inner join {{ source('src', 'tbl_nation_data') }} nation_data on cust_data.c_nationkey=nation_data.n_nationkey