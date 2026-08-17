{{
    config(
        materialized='table'
    )
}}

select * from {{ source('src', 'tbl_cust_data') }} limit 320