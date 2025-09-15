DO $$
DECLARE
    p_price DECIMAL := 1000;
    p_discount DECIMAL := NULL;
    final_price DECIMAL;
BEGIN
    IF p_discount IS NOT NULL AND p_discount > 0 THEN
        final_price := p_price * (1 - p_discount / 100);
    ELSE
        final_price := p_price;
    END IF;

    RAISE NOTICE 'Final Price = %', final_price;
END $$ 
LANGUAGE PLPGSQL;