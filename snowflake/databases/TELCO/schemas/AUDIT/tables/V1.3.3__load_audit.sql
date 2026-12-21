create table if not exists TELCO_{{ env }}.AUDIT.LOAD_AUDIT (
  load_id       number,
  table_name    varchar,
  rows_loaded   number,
  status        varchar,
  error_message varchar,
  load_ts       timestamp_ntz default current_timestamp()
);
