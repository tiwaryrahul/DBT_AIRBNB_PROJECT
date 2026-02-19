{% snapshot dim_hosts %}

{{
    config(
        target_database='AIRBNB',
        target_schema='gold',
        unique_key='HOST_ID',
        strategy='timestamp',
        updated_at='CREATED_AT',
        dbt_valid_to_current="to_date('9999-12-31')"
    )
}}

select *
from {{ ref('silver_hosts') }}

{% endsnapshot %}

