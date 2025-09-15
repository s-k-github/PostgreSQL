DO $$
declare
 n integer:= 0;
 cnt integer := 10 ;  
begin
loop  
exit when cnt = n ;
raise notice '%', cnt;  
cnt := cnt - 1 ;  
end loop;  
end; $$;

--for loop
DO $$
BEGIN
    FOR cnt IN 1..10 LOOP
        RAISE NOTICE 'cnt: %', cnt;
    END LOOP;
END; $$

DO $$
BEGIN
    FOR cnt IN REVERSE 10..1 LOOP
        RAISE NOTICE 'cnt: %', cnt;
    END LOOP;
END; $$