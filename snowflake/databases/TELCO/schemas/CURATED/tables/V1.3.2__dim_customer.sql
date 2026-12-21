create table if not exists TELCO_{{ env }}.CURATED.DIM_CUSTOMER (
  customer_key  number autoincrement,
  customer_id   varchar,
  customer_name varchar,
  phone         varchar,
  city          varchar,
  plan_type     varchar,
  valid_from    timestamp_ntz,
  valid_to      timestamp_ntz,
  is_current    boolean
);
