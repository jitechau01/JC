create role if not exists TELCO_{{ env }}_ENGINEER;
create role if not exists TELCO_{{ env }}_ANALYST;
grant role TELCO_{{ env }}_ANALYST to role TELCO_{{ env }}_ENGINEER;
grant role TELCO_{{ env }}_ENGINEER to role SYSADMIN;
