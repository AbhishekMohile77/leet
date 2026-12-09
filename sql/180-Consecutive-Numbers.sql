# Write your MySQL query statement below
with temp as (select 
	id,
    num,
    lead(num,1) over() consec1,
    lead(num,2) over() consec2
from Logs
)
select distinct num as ConsecutiveNums
from temp
where (num=consec1) and (num=consec2);