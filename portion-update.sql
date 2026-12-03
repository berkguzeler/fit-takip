begin;
alter table public.nutrition_logs add column if not exists portion_unit text;
alter table public.nutrition_logs add column if not exists portion_quantity numeric;
alter table public.nutrition_logs add column if not exists portion_grams numeric;
commit;
