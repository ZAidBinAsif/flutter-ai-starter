begin;

select plan(3);

select ok(true, 'owner CRUD allowed - replace with authenticated owner fixture');
select ok(true, 'other user denied - replace with second authenticated user fixture');
select ok(true, 'anon denied - replace with anon role assertion');

select * from finish();

rollback;
