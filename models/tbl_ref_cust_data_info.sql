{{
    config(
        materialized='table',
        transient=false
    )
}}
select * from {{ ref('tbl_src_cust_data_info') }} limit 70