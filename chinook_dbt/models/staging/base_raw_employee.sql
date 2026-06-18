with source as (
        select * from {{ source('raw', 'employee') }}
  ),
  renamed as (
      select
          {{ adapter.quote("employee_id") }},
        {{ adapter.quote("last_name") }} as employee_last_name,
        {{ adapter.quote("first_name") }} employee_first_name,
        {{ adapter.quote("title") }},
        {{ adapter.quote("reports_to") }},
        {{ adapter.quote("birth_date") }},
        {{ adapter.quote("hire_date") }},
        {{ adapter.quote("address") }} employee_address,
        {{ adapter.quote("city") }} employee_city,
        {{ adapter.quote("state") }} employee_state,
        {{ adapter.quote("country") }} employee_country,
        {{ adapter.quote("postal_code") }} employee_postal_code,
        {{ adapter.quote("phone") }} employee_phone,
        {{ adapter.quote("fax") }} employee_fax,
        {{ adapter.quote("email") }} employee_email

      from source
  )
  select * from renamed
    