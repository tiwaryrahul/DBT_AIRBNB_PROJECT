{{ config(
    materialized='incremental',
    unique_key='BOOKING_ID'
) }}

with source_data as (

    select *
    from {{ source('staging', 'bookings') }}

    {% if is_incremental() %}
        where CREATED_AT > (
            select coalesce(max(CREATED_AT), '1900-01-01')
            from {{ this }}
        )
    {% endif %}

)

select *
from source_data
