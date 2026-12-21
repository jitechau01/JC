create or replace procedure TELCO_{{ env }}.STAGING.SP_LOAD_CUSTOMER()
returns varchar
language sql
as
$$
begin
  merge into TELCO_{{ env }}.STAGING.CUSTOMER t
  using (
    select customer_id, initcap(customer_name) as customer_name, phone,
           upper(city) as city, plan_type, load_ts
    from TELCO_{{ env }}.RAW.STR_CUSTOMER
    qualify row_number() over (partition by customer_id order by load_ts desc) = 1
  ) s
  on t.customer_id = s.customer_id
  when matched then update set
    customer_name = s.customer_name, phone = s.phone, city = s.city,
    plan_type = s.plan_type, updated_ts = s.load_ts
  when not matched then insert (customer_id, customer_name, phone, city, plan_type, updated_ts)
    values (s.customer_id, s.customer_name, s.phone, s.city, s.plan_type, s.load_ts);

  insert into TELCO_{{ env }}.AUDIT.LOAD_AUDIT (load_id, table_name, rows_loaded, status)
    select TELCO_{{ env }}.RAW.SEQ_LOAD_ID.nextval, 'STAGING.CUSTOMER', :sqlrowcount, 'SUCCESS';

  return 'STAGING.CUSTOMER loaded';
end;
$$;
