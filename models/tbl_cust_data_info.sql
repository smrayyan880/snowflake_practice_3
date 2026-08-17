{{
    config(
        materialized='table',
        transient=false
    )
}}

select *from dbt_sample_cust.sch_sample_cust.tbl_cust_data limit 910