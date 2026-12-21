create masking policy if not exists TELCO_{{ env }}.CURATED.MP_PHONE as (val varchar)
returns varchar ->
  case when current_role() in ('TELCO_{{ env }}_ENGINEER') then val
       else repeat('X', greatest(length(val) - 4, 0)) || right(val, 4)
  end;

alter table TELCO_{{ env }}.CURATED.DIM_CUSTOMER
  modify column phone set masking policy TELCO_{{ env }}.CURATED.MP_PHONE;
