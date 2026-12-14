# Write your MySQL query statement below
select * from Cinema
where
    id%2<>0 and Trim(description)!="boring"
order by rating desc;