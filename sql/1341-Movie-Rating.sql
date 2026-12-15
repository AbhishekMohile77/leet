# Write your MySQL query statement below
(
    select u.name as results from Users u
    join MovieRating mr on mr.user_id=u.user_id
    group by u.user_id
    order by count(u.user_id) desc, u.name asc
    limit 1 
) UNION ALL
(
    select m.title as results from Movies m
    join MovieRating mr on mr.movie_id=m.movie_id
    where year(created_at)=2020 and month(created_at)=2
    group by m.movie_id, m.title
    order by avg(mr.rating) desc, m.title asc
    limit 1
);