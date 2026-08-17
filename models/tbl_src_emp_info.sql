{{
    config(
        materialized='table',
        transient=false
    )
}}

select * from {{ source('src', 'tbl_emp_info') }}