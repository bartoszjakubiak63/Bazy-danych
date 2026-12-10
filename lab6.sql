#zad 1.1
SELECT AVG(pensja) AS srednia_pensja 
FROM EMPLOYEE;
#zad 1.2
SELECT AVG(pensja) AS srednia_pensja,
count(DEPARTMENT_ID) as liczba_pracowników
FROM EMPLOYEE;
#zad 1.3
SELECT AVG(EXTRACT(YEAR FROM CURRENT_DATE) - EXTRACT(YEAR FROM BIRTH_DATE)) AS sredni_wiek 
FROM EMPLOYEE
WHERE EMPLOYEE_NAME IS NOT NULL;

#zad 2.1
select sum(pensja) as laczna_pensja from EMPLOYEE;
#zad 2.2
SELECT JOB_POSITION_ID as id_stanowiska, AVG(pensja) AS srednia_pensja
FROM EMPLOYEE
GROUP BY JOB_POSITION_ID
HAVING COUNT(*) >= 3 AND AVG(pensja) > 3000;
#zad 2.3
SELECT DEPARTMENT_ID, COUNT(DISTINCT pensja) AS liczba_roznych_pensji
FROM EMPLOYEE
GROUP BY DEPARTMENT_ID
HAVING COUNT(*) > 4
ORDER BY liczba_roznych_pensji ASC;

#zad 3.1
create table infs_jakubiakb.DEPARTMENT as select * from company_2025.DEPARTMENT;
create table infs_jakubiakb.JOB_POSITION as select * from company_2025.JOB_POSITION;
#zad 3.2
select d.DEPARTMENT_NAME, count(e.DEPARTMENT_ID) as liczba_pracownikow
from DEPARTMENT d
left join EMPLOYEE e on d.DEPARTMENT_ID = e.DEPARTMENT_ID
group by d.DEPARTMENT_NAME;
# zad 3.3
select d.DEPARTMENT_NAME, concat(e.FIRST_NAME, '-', e.LAST_NAME) as imie_i_nazwisko
from DEPARTMENT d
left join EMPLOYEE e on d.DEPARTMENT_ID = e.DEPARTMENT_ID;

# zad 4.1
SELECT LAST_NAME, DEPARTMENT_ID
FROM EMPLOYEE
NATURAL JOIN DEPARTMENT d
WHERE BIRTH_DATE BETWEEN '1990-01-01' AND '1999-12-31';
#zad 4.2
select concat(e.FIRST_NAME, ' ', e.LAST_NAME) as imie_nazwisko, d.DEPARTMENT_NAME
from EMPLOYEE e
inner join DEPARTMENT d on d.DEPARTMENT_ID = e.DEPARTMENT_ID
where d.DEPARTMENT_NAME like 'Magazyn'
order by e.BIRTH_DATE asc
limit 5;
