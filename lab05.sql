-- USE infs_chwesiukh
-- ------------------------- zad 1 ----------------------------------------
-- CREATE TABLE client LIKE company_2025.CLIENT
-- INSERT INTO infs_chwesiukh.client SELECT * FROM company_2025.CLIENT

-- CREATE TABLE infs_chwesiukh.order LIKE company_2025.ORDER
-- INSERT INTO infs_chwesiukh.order SELECT * FROM company_2025.ORDER

-- CREATE TABLE employee LIKE company_2025.EMPLOYEE
-- INSERT INTO infs_chwesiukh.employee SELECT * FROM company_2025.EMPLOYEE

-- SELECT * FROM infs_chwesiukh.order;
-- SELECT * FROM infs_chwesiukh.order WHERE ORDER_STATUS =5

-- SELECT ORDER_ID,ORDER_STATUS 
-- FROM infs_chwesiukh.order
-- WHERE CLIENT_ID IN (1,3,5)


-- ------------------------------ zad 2 -----------------------------------

-- SELECT * FROM employee WHERE FIRST_NAME LIKE "Agnieszka" AND pensja = 3900
-- SELECT * FROM employee WHERE pensja BETWEEN 5000 AND 7000
-- SELECT * FROM client WHERE IS_COMPANY = 1 AND SHORT_NAME  like "%eco%"

-- ------------------------------ zad 3 -----------------------------------

-- SELECT * FROM infs_chwesiukh.order WHERE ORDER_DATE between "2025-06-01" and "2025-07-1";

-- SELECT * FROM client WHERE TAX_IDENTIFIER is not null ORDER BY SHORT_NAME

-- SELECT * FROM employee ORDER BY birth_date DESC LIMIT 5


-- ------------------------------ zad 4 -----------------------------------

-- SELECT distinct(FIRST_NAME) FROM employee

--  SELECT concat(FIRST_NAME, ' - ', LAST_NAME) FROM infs_chwesiukh.employee WHERE LAST_NAME LIKE "Ko%"

-- SELECT LAST_NAME, pensja FROM employee WHERE DATE_OF_EMPLOYMENT BETWEEN "2010-01-01" and "2014-12-31"


-- ------------------------------ zad 5 -----------------------------------

-- SELECT pensja, pensja*0.75 as "pensja netto", pensja*0.25 as "kwota podatku" from employee

-- SELECT * FROM client WHERE TAX_IDENTIFIER is null

-- SELECT SHORT_NAME FROM client WHERE SHORT_NAME LIKE "K%" OR SHORT_NAME LIKE "%ski" ORDER BY SHORT_NAME




