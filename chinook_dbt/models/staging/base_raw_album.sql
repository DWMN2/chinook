with source as (
        select * from {{ source('raw', 'album') }}
        ),

  renamed as (
      select *
          

      from source
  )

select * from renamed