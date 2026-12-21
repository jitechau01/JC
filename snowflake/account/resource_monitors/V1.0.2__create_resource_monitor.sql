create resource monitor if not exists TELCO_{{ env }}_RM
  with credit_quota = 10 frequency = monthly start_timestamp = immediately
  triggers on 80 percent do notify on 100 percent do suspend;
alter warehouse TELCO_{{ env }}_LOAD_WH set resource_monitor = TELCO_{{ env }}_RM;
