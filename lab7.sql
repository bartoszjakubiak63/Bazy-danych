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


select * from DEPARTMENT;
select * from `ORDER`;
select * from EMPLOYEE;