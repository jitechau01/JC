-- Repeatable: rerun whenever grants change
grant usage on warehouse TELCO_{{ env }}_LOAD_WH to role TELCO_{{ env }}_ENGINEER;
grant usage on warehouse TELCO_{{ env }}_BI_WH   to role TELCO_{{ env }}_ANALYST;
grant usage on database TELCO_{{ env }} to role TELCO_{{ env }}_ANALYST;
grant usage on schema TELCO_{{ env }}.CURATED to role TELCO_{{ env }}_ANALYST;
grant select on all views in schema TELCO_{{ env }}.CURATED to role TELCO_{{ env }}_ANALYST;
grant select on future views in schema TELCO_{{ env }}.CURATED to role TELCO_{{ env }}_ANALYST;
grant all on database TELCO_{{ env }} to role TELCO_{{ env }}_ENGINEER;
grant all on all schemas in database TELCO_{{ env }} to role TELCO_{{ env }}_ENGINEER;
