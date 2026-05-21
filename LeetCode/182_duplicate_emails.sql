-- using subquery

select distinct(A.email)
from Person A
where exists(
    select 1
    from Person B
    where (A.id != B.id) and (A.email = B.email)
);

-- using aggregation

select email
from(
    select email, count(1) as cnt
    from person
    group by(email)
)as temp
where cnt > 1;