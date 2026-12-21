create table if not exists TELCO_{{ env }}.STAGING.CUSTOMER (
  customer_id   varchar not null,
  customer_name varchar,
  phone         varchar,
  city          varchar,
  plan_type     varchar,
  updated_ts    timestamp_ntz,
  constraint pk_customer primary key (customer_id)
);
