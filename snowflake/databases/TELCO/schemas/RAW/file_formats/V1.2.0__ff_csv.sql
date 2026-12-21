create file format if not exists TELCO_{{ env }}.RAW.FF_CSV
  type = csv skip_header = 1 field_optionally_enclosed_by = '"' null_if = ('', 'NULL');
