with cte as (
    select 
    t.*,
    w.* 
    from {{ ref("trip_fact") }} t
    left join {{ ref('dailyWeather') }} w
    on t.Trip_Date = w.DailyWeather
    order by Trip_Date desc
    limit 10
    )
select * from cte

