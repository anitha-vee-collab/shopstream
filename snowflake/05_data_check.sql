-- Row count equal between raw and stg
select (select count(*) from shopstream.raw.customer) as RAW_COUNT,
(select count(*) from shopstream.dbt_dev.stg_customer) as stg_COUNT;

--No of records in each load/date
select file_date, count(*) as rows_in_file
from shopstream.dbt_dev.stg_customer
group by file_date
order by file_date;

-- Customers with > 1 versions 
select customer_id, count(*) as versions,
listagg(to_char(file_date), ', ') within group (order by file_date) as seen_in_files
from shopstream.dbt_dev.stg_customer
group by customer_id
having count(*) > 1;