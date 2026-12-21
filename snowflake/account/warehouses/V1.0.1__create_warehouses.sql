create warehouse if not exists TELCO_{{ env }}_LOAD_WH
  warehouse_size = 'XSMALL' auto_suspend = 60 auto_resume = true initially_suspended = true;
create warehouse if not exists TELCO_{{ env }}_BI_WH
  warehouse_size = 'XSMALL' auto_suspend = 60 auto_resume = true initially_suspended = true;
