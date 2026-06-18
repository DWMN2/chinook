with source as (
        select * from {{ source('raw', 'invoice_line') }}
  ),
  renamed as (
      select
          {{ adapter.quote("invoice_line_id") }},
        {{ adapter.quote("invoice_id") }},
        {{ adapter.quote("track_id") }},
        {{ adapter.quote("unit_price") }},
        {{ adapter.quote("quantity") }}

      from source
  )
  select * from renamed
    