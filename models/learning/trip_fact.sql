with
    trips as (

        select
            ride_id,
            -- rideable_type,
            date(TRY_TO_TIMESTAMP_NTZ(started_at)) as trip_date,
            start_statio_id as start_station_id,
            end_station_id,
            member_csual as member_casual,
            timestampdiff(
                second, to_timestamp(started_at), to_timestamp(ended_at)
            ) as trip_duration_seconds

        from {{ ref('stgBike') }}

        where ride_id != 'ride_id'

    )

select *
from trips
