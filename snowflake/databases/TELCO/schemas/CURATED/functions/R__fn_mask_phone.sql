create or replace function TELCO_{{ env }}.CURATED.FN_MASK_PHONE(phone varchar)
returns varchar
as
$$
  repeat('X', greatest(length(phone) - 4, 0)) || right(phone, 4)
$$;
