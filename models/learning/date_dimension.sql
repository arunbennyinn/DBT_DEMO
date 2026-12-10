with CTE AS (

select
DATE(TRY_TO_TIMESTAMP_NTZ(STARTED_AT)) as strDate,
HOUR(TRY_TO_TIMESTAMP_NTZ(STARTED_AT)) as strHour,
DAYOFWEEK(TRY_TO_TIMESTAMP_NTZ(STARTED_AT)) as strDay,
DAYNAME(TRY_TO_TIMESTAMP_NTZ(STARTED_AT)) as strDayName,

CASE WHEN DAYNAME(TRY_TO_TIMESTAMP_NTZ(STARTED_AT)) IN ('Sat','Sun')
THEN 'Weeknd'
ELSE 'Business_Day'
END AS dayType,

CASE WHEN MONTH(TRY_TO_TIMESTAMP_NTZ(STARTED_AT)) IN (12,1,2)
    THEN 'winter'
    WHEN MONTH(TRY_TO_TIMESTAMP_NTZ(STARTED_AT)) IN (3,4,5)
    THEN 'Spring'
    WHEN MONTH(TRY_TO_TIMESTAMP_NTZ(STARTED_AT)) IN (6,7,8)
    THEN 'Summer'
    ELSE 'Autumn'
    END AS stationOfYear

from {{ source('demo', 'bike') }}
where STARTED_AT != 'started_at'

)

select * from CTE