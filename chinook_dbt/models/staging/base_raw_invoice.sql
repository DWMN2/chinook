with source as (
        select * from {{ source('raw', 'invoice') }}
  ),
  renamed as (
      select
          {{ adapter.quote("invoice_id") }},
        {{ adapter.quote("customer_id") }},
        {{ adapter.quote("invoice_date") }},
        {{ adapter.quote("billing_address") }},
        {{ adapter.quote("billing_city") }},
        {{ adapter.quote("billing_state") }},
        {{ adapter.quote("billing_country") }},
        {{ adapter.quote("billing_postal_code") }},
        {{ adapter.quote("total") }}

      from source
  )
  select * from renamed
    