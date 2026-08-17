{{
    config(
        materialized='table',
        transient=true
    )
}}

select c_custkey as customer_key,c_name as customer_name, c_address as cust_address,c_phone as phone from dbt_sample_cust.sch_sample_cust.tbl_cust_data