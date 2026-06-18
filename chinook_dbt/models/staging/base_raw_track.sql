with source as (
        select * from {{ source('raw', 'track') }}
  ),
  renamed as (
      select
          {{ adapter.quote("track_id") }},
        {{ adapter.quote("name") }},
        {{ adapter.quote("album_id") }},
        {{ adapter.quote("media_type_id") }},
        {{ adapter.quote("genre_id") }},
        {{ adapter.quote("composer") }},
        {{ adapter.quote("milliseconds") }},
        {{ adapter.quote("bytes") }},
        {{ adapter.quote("unit_price") }}

      from source
  )
  select * from renamed
    