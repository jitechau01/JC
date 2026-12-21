# Naming standards

| Object | Pattern | Example |
| --- | --- | --- |
| Database | `<PROJECT>_<ENV>` | `TELCO_DEV` |
| Schema | layer name | `RAW`, `STAGING`, `CURATED` |
| File format | `FF_<TYPE>` | `FF_CSV` |
| Stage | `STG_<SOURCE>` | `STG_TELCO_S3` |
| View | `VW_<NAME>` | `VW_ACTIVE_CUSTOMERS` |
| Versioned script | `V<x.y.z>__<desc>.sql` | `V1.0.2__create_raw_customer.sql` |
| Repeatable script | `R__<desc>.sql` | `R__vw_active_customers.sql` |
| dbt staging model | `stg_<entity>` | `stg_customer` |
| dbt mart model | `fct_` / `dim_` | `dim_customer` |
