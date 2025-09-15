--update column with array type
UPDATE CONTACTS 
	SET PHONES = ARRAY_APPEND(PHONES, '(408)-589-5899')
	WHERE NAME = 'Raju Kumar';

SELECT * FROM CONTACTS
	WHERE NAME = 'Raju Kumar'

--removing specific data from column
UPDATE contacts
	SET phones = array_remove(phones, '(408)-589-5845')
	WHERE name = 'Puja Singh';