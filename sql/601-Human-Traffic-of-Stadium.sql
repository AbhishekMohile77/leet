# Write your MySQL query statement below
with temo as (
    select id,visit_date,people,
        id - row_number() over(order by id) as diff
    from Stadium
    where people>=100
)
select id,visit_date,people
from temo
where diff in (select diff from temo group by diff having count(*)>=3);