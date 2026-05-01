--data cleaning
select * from coffee;

---Date column
update coffee
set transaction_date = to_date(transaction_date, 'YYYY MM DD');

ALTER TABLE coffee
ALTER COLUMN transaction_date TYPE DATE;

---Time format
update coffee
set transaction_time = to_timestamp(transaction_time, 'HH:II:SS');

ALTER TABLE coffee
ALTER COLUMN transaction_time TYPE TIME
USING TO_TIMESTAMP(transaction_time, 'HH24:MI:SS')::TIME;


---Change the column name 
alter table coffee
rename column transaction_id to transaction_id;




