with bike as(
            SELECT
            RIDE_ID,
			REPLACE(STARTED_AT,'"','') AS Started_at,
			REPLACE(ENDED_AT,'"','') AS Ended_at,
			START_STATION_NAME,
			START_STATIO_ID,
			END_STATION_NAME,
			END_STATION_ID,
			START_LAT,
			START_LNG,
			END_LAT,
			END_LNG,
			MEMBER_CSUAL
            FROM {{ source('demo', 'bike') }}
            WHERE RIDE_ID != '"bikeid"'
)

SELECT * FROM BIKE