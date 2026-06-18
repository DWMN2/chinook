with source as (
        select * from {{ source('raw', 'playlist_track') }}
  ),
  renamed as (
      select
          {{ adapter.quote("playlist_id") }} playlist_track_playlist_id,
        {{ adapter.quote("track_id") }} playlist_track_id

      from source
  )
  select * from renamed
    