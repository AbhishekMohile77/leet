# Write your MySQL query statement below
with temp as (
    select id,
        temperature,
        recordDate,
        lag (temperature,1) over (order by recordDate) as prev_temp,
        lag (recordDate,1) over (order by recordDate) as prev_day
    from Weather
)
select id from temp
where temperature>prev_temp and datediff(recordDate,prev_day)=1;