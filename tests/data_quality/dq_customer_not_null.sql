-- Should return 0 rows (run with the env database, e.g. TELCO_DEV)
select * from TELCO_DEV.RAW.CUSTOMER where customer_id is null;
