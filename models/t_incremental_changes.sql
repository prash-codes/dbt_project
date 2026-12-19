{{
    config(
        materialized='incremental',
        unique_key='empno'
    )
}}

select * from {{ source('s1', 'emp') }}