--skipping specific number
DO $$
declare
  cnt int = 0;
begin 
 loop
    cnt = cnt + 1;
 exit when cnt > 10;
 continue when cnt = 6;
 raise notice '%', cnt;
 end loop;
end;
$$;

--display even numbers
do
$$
declare
  cnt int = 0;
begin
 loop
    cnt = cnt + 1;
 exit when cnt > 10;
 continue when mod(cnt,2) = 1;
 raise notice '%', cnt;
 end loop;
end;
$$;

--display off numbers 
do
$$
declare
  cnt int = 0;
begin
 loop
    cnt = cnt + 1;
 exit when cnt > 10;
 continue when mod(cnt,2) = 0;
 raise notice '%', cnt;
 end loop;
end;
$$;