with source as (
        select * from {{ source('raw', 'customer') }}
  ),
  renamed as (
      select
          {{ adapter.quote("customer_id") }},
        {{ adapter.quote("first_name") }} as customer_first_name,
        {{ adapter.quote("last_name") }} as customer_last_name,
        {{ adapter.quote("company") }} customer_company,
        {{ adapter.quote("address") }} customer_address,
        {{ adapter.quote("city") }} customer_city,
        {{ adapter.quote("state") }} customer_state,
        {{ adapter.quote("country") }} customer_country,
        {{ adapter.quote("postal_code") }} customer_postal_code,
        {{ adapter.quote("phone") }} customer_phone,
        {{ adapter.quote("fax") }} customer_fax,
        {{ adapter.quote("email") }} customer_email,
        {{ adapter.quote("support_rep_id") }}

      from source
  )
  select * from renamed
    