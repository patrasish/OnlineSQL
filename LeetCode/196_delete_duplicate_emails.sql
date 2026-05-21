with to_be_deleted as(
    select id
    from person a
    where exists(select 1 from person b where a.id > b.id and a.email = b.email)
)
delete from person where id in (select id from to_be_deleted);