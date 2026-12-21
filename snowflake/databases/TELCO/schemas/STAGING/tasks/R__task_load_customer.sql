create or replace task TELCO_{{ env }}.STAGING.TASK_LOAD_CUSTOMER
  warehouse = TELCO_{{ env }}_LOAD_WH
  schedule = '15 MINUTE'
  when system$stream_has_data('TELCO_{{ env }}.RAW.STR_CUSTOMER')
as
  call TELCO_{{ env }}.STAGING.SP_LOAD_CUSTOMER();

-- Tasks are created suspended. Start it with:
-- alter task TELCO_{{ env }}.STAGING.TASK_LOAD_CUSTOMER resume;
