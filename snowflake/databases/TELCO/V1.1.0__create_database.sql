create database if not exists TELCO_{{ env }}
  data_retention_time_in_days = 1
  comment = 'Telco pipeline database';
