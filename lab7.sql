#zad1.1
select distinct c.FULL_NAME
from `CLIENT` c
left join `ORDER` o on c.CLIENT_ID=o.CLIENT_ID
where o.ORDER_ID is null;

#zad1.2
create table infs_jakubiakb.INVENTORY as select * from company_2025.INVENTORY;
create table infs_jakubiakb.UNIT_OF_MEASUREMENT as select * from company_2025.UNIT_OF_MEASUREMENT;

select u.*
from INVENTORY i
right join UNIT_OF_MEASUREMENT u on i.UNIT_ID=u.UNIT_ID
where i.PRODUCT_ID is null;

#zad1.3
create table infs_jakubiakb.PRODUCT as select * from company_2025.PRODUCT;
create table infs_jakubiakb.ORDER_POSITION as select * from company_2025.ORDER_POSITION;

select AVG(o.SELL_PRICE - p.PURCHASE_PRICE) as sredni_zysk, p.PRODUCT_NAME
from PRODUCT p
inner join ORDER_POSITION o on p.PRODUCT_ID=o.PRODUCT_ID
group by p.PRODUCT_NAME
ORDER by sredni_zysk desc;

#zad2.1
SELECT d.DEPARTMENT_NAME
FROM DEPARTMENT d
LEFT JOIN EMPLOYEE e ON d.DEPARTMENT_ID = e.DEPARTMENT_ID
LEFT JOIN `ORDER` o ON e.EMPLOYEE_NAME = o.EMPLOYEE_ID
LEFT JOIN ORDER_POSITION op ON o.ORDER_ID = op.ORDER_ID
GROUP BY d.DEPARTMENT_ID, d.DEPARTMENT_NAME;

#zad2.2
select d.DEPARTMENT_NAME, sum(op.SELL_PRICE) as łączna_wartość_zamówień
from DEPARTMENT d
left join EMPLOYEE e on d.DEPARTMENT_ID=e.DEPARTMENT_ID
left join `ORDER` o on o.EMPLOYEE_ID=e.EMPLOYEE_NAME
left join ORDER_POSITION op on op.ORDER_ID=o.ORDER_ID
group by d.DEPARTMENT_ID, d.DEPARTMENT_NAME
order by d.DEPARTMENT_ID desc;

#zad2.3
select d.DEPARTMENT_NAME, sum(op.SELL_PRICE) as łączna_wartość_zamówień, os.STATUS_NAME
from DEPARTMENT d
left join EMPLOYEE e on d.DEPARTMENT_ID=e.DEPARTMENT_ID
left join `ORDER` o on o.EMPLOYEE_ID=e.EMPLOYEE_NAME
left join ORDER_POSITION op on op.ORDER_ID=o.ORDER_ID
left join ORDER_STATUS os on os.STATUS_ID=o.ORDER_STATUS
group by d.DEPARTMENT_ID, d.DEPARTMENT_NAME, os.STATUS_ID, os.STATUS_NAME
order by d.DEPARTMENT_ID, os.STATUS_NAME desc;

#zad3.1
select concat(p.PRODUCT_NAME, '(', p.DESCRIPTION, ')') as produkt
from PRODUCT p;

#zad3.2
select concat_ws(', ', PRODUCT_ID, CATEGORY_ID, PRODUCT_NAME, PURCHASE_PRICE, DESCRIPTION) as produkt
from PRODUCT;

#zad3.3
select d.DEPARTMENT_NAME, group_concat(concat_ws(' ', e.FIRST_NAME, e.LAST_NAME) order by e.LAST_NAME asc separator ', ') as lista_pracowników
from DEPARTMENT d
left join EMPLOYEE e on d.DEPARTMENT_ID=e.DEPARTMENT_ID
group by d.DEPARTMENT_NAME, d.DEPARTMENT_ID
order by d.DEPARTMENT_ID desc;

#zad3.4
select c.CATEGORY_NAME, group_concat(concat_ws(', ', p.PRODUCT_NAME)) as nazwa_produktu
from CATEGORY c
right join PRODUCT p on p.CATEGORY_ID=c.CATEGORY_ID
group by c.CATEGORY_NAME;

#zad4.1
select o.ORDER_NUMBER, if(os.STATUS_ID in (3,4,7,10), 'Zakończone', 'Inny') as status_zamówienia
from `ORDER` o
left join ORDER_STATUS os on o.ORDER_STATUS=os.STATUS_ID
order by o.ORDER_NUMBER desc;

#zad4.2
select p.PRODUCT_NAME, 
case 
when i.AMOUNT = 0 or i.AMOUNT is null then 'Brak'
when i.AMOUNT < 10 then 'Mała ilość'
when i.AMOUNT <= 30 then 'Średnia ilość'
else 'Duż ilość'
end as dostępność
from PRODUCT p
left join INVENTORY i on p.PRODUCT_ID = i.PRODUCT_ID;

#zad4.3
SELECT 
    IFNULL(TAX_IDENTIFIER, 'Klient indywidualny') AS identyfikator_podatkowy
FROM CLIENT;

#zad5.1
SELECT CITY, LEFT(POSTAL_CODE, 2) AS poczatek_kodu
FROM CLIENT_ADDRESS;

#zad5.2
SELECT ca.CITY, GROUP_CONCAT(DISTINCT LEFT(ca.POSTAL_CODE, 2) ORDER BY LEFT(ca.POSTAL_CODE, 2) ASC SEPARATOR ', ') AS kody_pocztowe
FROM `CLIENT` c
LEFT JOIN `ORDER` o ON c.CLIENT_ID = o.CLIENT_ID
INNER JOIN CLIENT_ADDRESS ca ON c.CLIENT_ID = ca.CLIENT_ID
WHERE o.ORDER_ID IS NULL
GROUP BY ca.CITY;

#zad5.3
SELECT SUBSTRING_INDEX(SUBSTRING_INDEX(STREET, ' ', 2), ' ', -1) AS nazwa_ulicy
FROM CLIENT_ADDRESS;
select * from INVENTORY;
