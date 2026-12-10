# Write your MySQL query statement below
with temp as (
    select D.name as Department,
        E.name as Employee,
        E.salary as Salary,
        dense_rank() over(partition by D.name order by salary desc) as sal_rank
    from Employee E
    join Department D
    on E.departmentID = D.id
)
select Department,
        Employee,
        Salary
from temp
where sal_rank<4;