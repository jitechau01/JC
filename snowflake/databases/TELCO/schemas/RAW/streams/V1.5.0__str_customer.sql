create stream if not exists TELCO_{{ env }}.RAW.STR_CUSTOMER
  on table TELCO_{{ env }}.RAW.CUSTOMER append_only = true;
