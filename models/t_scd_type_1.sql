{{
    config(
        materialized='incremental',
        incremental_strategy='merge',        
        unique_key='empno'
    )
}}

select * from {{ source('s1', 'emp') }}

{% if is_incremental() %}
    -- this filter will only be applied on an incremental run
    where d_updated_date > (select max(d_updated_date) from {{ this }}) 
{% endif %}