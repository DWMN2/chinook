with source as (
        select * from {{ source('raw', 'genre') }}
  ),
  renamed as (
      select
          {{ adapter.quote("genre_id") }},
        {{ adapter.quote("name") }}

      from source
  )
  select * from renamed
    