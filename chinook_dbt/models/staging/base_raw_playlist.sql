with source as (
        select * from {{ source('raw', 'playlist') }}
  ),
  renamed as (
      select
          {{ adapter.quote("playlist_id") }},
        {{ adapter.quote("name") }} as playlist_name

      from source
  )
  select * from renamed
    