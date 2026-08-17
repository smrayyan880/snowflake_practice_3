{% snapshot tbl_ticket_tracking %}
    {{
        config(
            target_schema='sch_sample_cust',
            target_database='dbt_sample_cust',
            unique_key='employee_id',
            strategy='check',
            check_cols=['status']
        )
    }}

    select * from {{ ref('tbl_src_emp_info') }}
 {% endsnapshot %}