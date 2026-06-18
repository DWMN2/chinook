with source as (
        select * from {{ source('raw', 'media_type') }}
  ),
  renamed as (
      select
          {{ adapter.quote("media_type_id") }},
        {{ adapter.quote("name") }} as media_name

      from source
  )
  select * from renamed
    