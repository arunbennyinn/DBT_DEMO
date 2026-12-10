with CTE AS (

select
DATE(TRY_TO_TIMESTAMP_NTZ(STARTED_AT)) as strDate,
HOUR(TRY_TO_TIMESTAMP_NTZ(STARTED_AT)) as strHour,
DAYOFWEEK(TRY_TO_TIMESTAMP_NTZ(STARTED_AT)) as strDay,
DAYNAME(TRY_TO_TIMESTAMP_NTZ(STARTED_AT)) as strDayName,

{{dayType('STARTED_AT')}} as dayType,

{{season('STARTED_AT')}} as SEASON

from {{ source('demo', 'bike') }}
where STARTED_AT != 'started_at'

)

select * from CTE