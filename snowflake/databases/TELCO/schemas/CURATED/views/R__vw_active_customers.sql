create or replace view TELCO_{{ env }}.CURATED.VW_ACTIVE_CUSTOMERS as
select customer_id, customer_name, phone, city, plan_type
from TELCO_{{ env }}.CURATED.DIM_CUSTOMER
where is_current;
