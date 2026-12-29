#zad1.1
create table infs_jakubiakb.CLIENT_ADDRESS as select * from company_2025.CLIENT_ADDRESS;

select c.FULL_NAME, ca.STREET, char_length(ca.STREET) as dlugosc_nazwy_ulicy, left(ca.STREET,5) as pierwsze_5_LITER
from CLIENT c
inner join CLIENT_ADDRESS ca on c.CLIENT_ID = ca.CLIENT_ID;

#zad1.2
select c.SHORT_NAME, ca.ADDRESS_TYPE
from CLIENT c
left join CLIENT_ADDRESS ca on c.CLIENT_ID = ca.CLIENT_ID;

#zad1.3
create table infs_jakubiakb.CATEGORY as select * from company_2025.CATEGORY;

select p.PRODUCT_NAME, c.CATEGORY_NAME, left(p.PRODUCT_NAME,3) as pierwsze_3_znaki
from PRODUCT p
inner join CATEGORY c on p.CATEGORY_ID = c.CATEGORY_ID;

#zad1.4
select distinct p.PRODUCT_ID, p.PRODUCT_NAME, p.`DESCRIPTION`
from PRODUCT p
right join ORDER_POSITION op on p.PRODUCT_ID = op.PRODUCT_ID
order by p.PRODUCT_NAME;

#zad2.1
select c.FULL_NAME, group_concat(distinct o.ORDER_NUMBER order by o.ORDER_NUMBER separator ', ') as numer_zamówienia, 
group_concat(distinct o.ORDER_DATE order by o.ORDER_DATE separator ', ') as data_zamówienia, 
group_concat(distinct datediff(CURDATE(), o.ORDER_DATE) order by datediff(CURDATE(), o.ORDER_DATE) separator ', ') as ile_dni_minelo
from CLIENT c
left join `ORDER` o on c.CLIENT_ID = o.CLIENT_ID
group by c.FULL_NAME
order by c.FULL_NAME;

#zad2.2
create table infs_jakubiakb.ORDER_STATUS as select * from company_2025.ORDER_STATUS;

select o.ORDER_NUMBER, date_add(o.ORDER_DATE, interval 14 day) as termin_platnosci, os.STATUS_NAME
from `ORDER` o
inner join ORDER_STATUS os on o.ORDER_STATUS = os.STATUS_ID
where os.STATUS_NAME not in ('Zwrocene', 'Zamkniente');

#zad2.3
select concat(e.FIRST_NAME," ",e.LAST_NAME) as imie_nazwisko, e.DATE_OF_EMPLOYMENT, dayname(e.DATE_OF_EMPLOYMENT) as dzien_tygodnia, d.DEPARTMENT_NAME
from EMPLOYEE e
left join DEPARTMENT d on e.DEPARTMENT_ID = d.DEPARTMENT_ID;

#zad2.4
select c.CLIENT_ID, datediff(max(o.ORDER_DATE),min(o.ORDER_DATE)) as roznica_dat_zamowienia
from CLIENT c
left join `ORDER` o on c.CLIENT_ID = o.CLIENT_ID
group by c.CLIENT_ID;

#zad3.1
select c.SHORT_NAME, group_concat(ca.STREET separator ', ') as lista_adresow
from CLIENT c
left join CLIENT_ADDRESS ca on c.CLIENT_ID = ca.CLIENT_ID
group by c.CLIENT_ID;

#zad3.2
select CITY, group_concat(distinct left(POSTAL_CODE,2) separator ', ') as skrócony_kod_pocztowy
from CLIENT_ADDRESS
group by CITY;

#zad3.3
select concat_ws(' ', e.FIRST_NAME, e.LAST_NAME, d.DEPARTMENT_NAME, datediff(curtime(), e.DATE_OF_EMPLOYMENT)) as dane_pracownika
from EMPLOYEE e
right join DEPARTMENT d on e.DEPARTMENT_ID=d.DEPARTMENT_ID
order by e.LAST_NAME;

#zad3.4
select concat(c.FULL_NAME, ', ', c.SHORT_NAME) as nazwy_klienta, group_concat(distinct right(o.ORDER_NUMBER,3) order by right(o.ORDER_NUMBER,3) asc separator ', ') as numery_zamówień
from CLIENT c
right join `ORDER` o on c.CLIENT_ID=o.CLIENT_ID
group by nazwy_klienta
order by nazwy_klienta;

#zad3.5
select concat(FIRST_NAME, ' ', LAST_NAME) as imie ,concat(LOWER(left(FIRST_NAME,3)),UPPER(right(LAST_NAME,4)),char_length(concat(FIRST_NAME,LAST_NAME))) as kod_pracownika
from EMPLOYEE
order by imie;
select * from CLIENT_ADDRESS;
