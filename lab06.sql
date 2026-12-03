-- --------------------------zad 1 -----------------------------
-- SELECT AVG(pensja) from employee;
-- SELECT AVG(pensja), COUNT(JOB_POSITION_ID) from employee group by JOB_POSITION_ID;
-- SELECT AVG(TIMESTAMPDIFF(YEAR, BIRTH_DATE, CURDATE())) as "średni wiek" from employee group by department_id
-- --------------------------zad 2 -----------------------------
-- SELECT DEPARTMENT_ID , sum(pensja) from employee group by DEPARTMENT_ID order by DEPARTMENT_ID desc
-- SELECT JOB_POSITION_ID, AVG(pensja) from employee group by JOB_POSITION_ID having count(*) >= 3 and avg(pensja) > 3000;

-- do zmiany
-- SELECT DISTINCT(pensja) FROM employee where DEPARTMENT_ID IN(SELECT DEPARTMENT_ID FROM employee group by DEPARTMENT_ID having count(*) > 4)order by pensja asc;

-- --------------------------zad 3------------------------------
-- CREATE TABLE JOB_POSITION AS SELECT * FROM company_2025.JOB_POSITION;
-- SELECT d.DEPARTMENT_NAME, count(e.EMPLOYEE_NAME)  FROM employee e LEFT JOIN DEPARTMENT d ON e.DEPARTMENT_ID = d.DEPARTMENT_ID group by d.DEPARTMENT_NAME
-- SELECT d.DEPARTMENT_NAME, group_concat(e.FIRST_NAME, " ", e.LAST_NAME)  FROM employee e LEFT JOIN DEPARTMENT d ON e.DEPARTMENT_ID = d.DEPARTMENT_ID group by d.DEPARTMENT_NAME;
-- --------------------------zad 4 -----------------------------
-- SELECT e.LAST_NAME,d.DEPARTMENT_NAME  FROM employee e NATURAL JOIN DEPARTMENT d where BIRTH_DATE between "1990-01-01" and "1999-12-31" 
-- SELECT e.FIRST_NAME, e.LAST_NAME from employee e natural join JOB_POSITION j where j.POSITION_NAME like "Magazynier" order by e.BIRTH_DATE desc LIMIT 5;
-- SELECT concat(c1.SHORT_NAME, " - ", c2.SHORT_NAME) 
-- from client c1, client c2
-- WHERE c1.CLIENT_ID + 5 = c2.CLIENT_ID;
-- -------------------------zad 5------------------------------
-- SELECT d.DEPARTMENT_NAME, avg(e.pensja) 
-- FROM DEPARTMENT d 
-- natural join employee e 
-- where DEPARTMENT_NAME not like "IT" OR DEPARTMENT_NAME not like "HR"
-- group by d.DEPARTMENT_NAME
-- HAVING count(e.EMPLOYEE_NAME) > 3;

-- SELECT p.POSITION_NAME, group_concat(e.FIRST_NAME, " ", e.LAST_NAME, " - ", e.BIRTH_DATE, " - " , d.DEPARTMENT_NAME) 
-- from employee e natural join JOB_POSITION p natural join DEPARTMENT d
-- group by p.POSITION_NAME

