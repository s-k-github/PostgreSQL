--consider in table product i have price column. i need discounted price i.e. price * discont_percentage but few products do not have discount hence possibly the result will come as null. to handle null values COALESCE function is used.
--problem statement : get price of product after discount. if no discount then display price
SELECT
	PRODUCT_ID,
	PRODUCT_NAME,
	COALESCE((PRICE * DISCOUNT_PERCENTAGE), PRICE) AS PRODUCT_PRICE
FROM
	PRODUCTS;

SELECT
	PRODUCT_ID,
	PRODUCT_NAME,
	(PRICE - COALESCE(DISCOUNT_PERCENTAGE, 0)) AS PRODUCT_PRICE
FROM
	PRODUCTS;