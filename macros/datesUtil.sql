{% macro season(x) %}

CASE WHEN MONTH(TRY_TO_TIMESTAMP_NTZ(STARTED_AT)) IN (12,1,2)
    THEN 'winter'
    WHEN MONTH(TRY_TO_TIMESTAMP_NTZ(STARTED_AT)) IN (3,4,5)
    THEN 'Spring'
    WHEN MONTH(TRY_TO_TIMESTAMP_NTZ(STARTED_AT)) IN (6,7,8)
    THEN 'Summer'
    ELSE 'Autumn'
    END

{% endmacro %}

{% macro dayType(x) %}

CASE WHEN DAYNAME(TRY_TO_TIMESTAMP_NTZ(STARTED_AT)) IN ('Sat','Sun')
THEN 'Weeknd'
ELSE 'Business_Day'
END 

{% endmacro %}