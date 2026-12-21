create table if not exists TELCO_{{ env }}.RAW.CUSTOMER (
  customer_id   varchar,
  customer_name varchar,
  phone         varchar,
  city          varchar,
  plan_type     varchar,
  file_name     varchar,
  load_ts       timestamp_ntz default current_timestamp()
);
