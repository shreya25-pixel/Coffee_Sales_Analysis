drop table if exists coffee;
create table coffee(
transaction_id	int,
transaction_date date,	
transaction_time varchar(120),	
transaction_qty	int,
store_id int,	
store_location varchar(120),
product_id int,
unit_price	varchar(120),
product_category varchar(120),	
product_type varchar(120),	
product_detail varchar(120)

)

select * from coffee;

---Metadata for table
SELECT column_name, data_type
FROM information_schema.columns
WHERE table_name = 'coffee';