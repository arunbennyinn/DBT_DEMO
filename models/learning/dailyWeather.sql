WITH dailyWeather AS (

select 
DATE(TIME) as dailyWeather,
weather,
temp,
pressure,
humidity,
clouds
FROM {{ source('demo', 'weather') }}
-- limit 10
),

daily_weather_agg as (

select 
dailyWeather,
weather,
-- count(weather),
-- row_number() over (partition by dailyWeather order by count(weather) desc) AS row_number
round(avg(temp)) as Average_Temperature,
round(avg(pressure)) as Average_Pressue,
round(avg(humidity))as Average_Humidity,
round(avg(clouds)) as Average_clouds
from dailyWeather
group by dailyWeather, weather
qualify row_number() over (partition by dailyWeather order by count(weather) desc) =1
)



select * from daily_weather_agg