-- Fit Takip V2: mevcut kayıtları silmez. Önce yedek alın.
begin;
alter table public.workout_logs add column if not exists rir numeric;
create table if not exists public.fit_v2_preferences (user_id uuid primary key references auth.users(id) on delete cascade, data jsonb not null default '{}'::jsonb);
alter table public.fit_v2_preferences enable row level security;
drop policy if exists fit_v2_own on public.fit_v2_preferences;
create policy fit_v2_own on public.fit_v2_preferences for all to authenticated using (auth.uid()=user_id) with check (auth.uid()=user_id);
grant select,insert,update,delete on public.fit_v2_preferences to authenticated;

-- Kütüphane satırları: yalnızca aynı isim yoksa eklenir.
insert into public.foods (name,calories,protein,carbs,fat) select 'Dana kıyma %5 (çiğ)',137,21,0,5 where not exists (select 1 from public.foods where name='Dana kıyma %5 (çiğ)');
insert into public.foods (name,calories,protein,carbs,fat) select 'Dana kıyma %10 (çiğ)',176,20,0,10 where not exists (select 1 from public.foods where name='Dana kıyma %10 (çiğ)');
insert into public.foods (name,calories,protein,carbs,fat) select 'Dana kıyma %15 (çiğ)',215,19,0,15 where not exists (select 1 from public.foods where name='Dana kıyma %15 (çiğ)');
insert into public.foods (name,calories,protein,carbs,fat) select 'Dana kıyma %20 (çiğ)',254,17,0,20 where not exists (select 1 from public.foods where name='Dana kıyma %20 (çiğ)');
insert into public.foods (name,calories,protein,carbs,fat) select 'Tatlı patates (çiğ)',86,1.6,20.1,0.1 where not exists (select 1 from public.foods where name='Tatlı patates (çiğ)');
insert into public.foods (name,calories,protein,carbs,fat) select 'Yulaf (kuru)',379,13.2,67.7,6.5 where not exists (select 1 from public.foods where name='Yulaf (kuru)');
insert into public.foods (name,calories,protein,carbs,fat) select 'Whey protein (örnek)',400,80,7,6 where not exists (select 1 from public.foods where name='Whey protein (örnek)');
insert into public.foods (name,calories,protein,carbs,fat) select 'Zeytinyağı',884,0,0,100 where not exists (select 1 from public.foods where name='Zeytinyağı');
insert into public.foods (name,calories,protein,carbs,fat) select 'Tavuk göğsü (çiğ)',120,22.5,0,2.6 where not exists (select 1 from public.foods where name='Tavuk göğsü (çiğ)');
insert into public.foods (name,calories,protein,carbs,fat) select 'Hindi göğsü (çiğ)',114,24,0,1.5 where not exists (select 1 from public.foods where name='Hindi göğsü (çiğ)');
insert into public.foods (name,calories,protein,carbs,fat) select 'Dana bonfile (çiğ)',148,21,0,7 where not exists (select 1 from public.foods where name='Dana bonfile (çiğ)');
insert into public.foods (name,calories,protein,carbs,fat) select 'Dana antrikot (çiğ)',220,19,0,16 where not exists (select 1 from public.foods where name='Dana antrikot (çiğ)');
insert into public.foods (name,calories,protein,carbs,fat) select 'Kuzu eti (çiğ)',250,17,0,20 where not exists (select 1 from public.foods where name='Kuzu eti (çiğ)');
insert into public.foods (name,calories,protein,carbs,fat) select 'Tavuk but (çiğ)',145,19,0,8 where not exists (select 1 from public.foods where name='Tavuk but (çiğ)');
insert into public.foods (name,calories,protein,carbs,fat) select 'Somon (çiğ)',208,20,0,13 where not exists (select 1 from public.foods where name='Somon (çiğ)');
insert into public.foods (name,calories,protein,carbs,fat) select 'Ton balığı (suda)',116,26,0,1 where not exists (select 1 from public.foods where name='Ton balığı (suda)');
insert into public.foods (name,calories,protein,carbs,fat) select 'Sardalya (konserve)',208,25,0,11 where not exists (select 1 from public.foods where name='Sardalya (konserve)');
insert into public.foods (name,calories,protein,carbs,fat) select 'Levrek (çiğ)',97,18,0,2 where not exists (select 1 from public.foods where name='Levrek (çiğ)');
insert into public.foods (name,calories,protein,carbs,fat) select 'Çipura (çiğ)',125,20,0,5 where not exists (select 1 from public.foods where name='Çipura (çiğ)');
insert into public.foods (name,calories,protein,carbs,fat) select 'Karides (çiğ)',85,20,0,0.5 where not exists (select 1 from public.foods where name='Karides (çiğ)');
insert into public.foods (name,calories,protein,carbs,fat) select 'Yumurta',143,12.6,0.7,9.5 where not exists (select 1 from public.foods where name='Yumurta');
insert into public.foods (name,calories,protein,carbs,fat) select 'Yumurta beyazı',52,11,0.7,0.2 where not exists (select 1 from public.foods where name='Yumurta beyazı');
insert into public.foods (name,calories,protein,carbs,fat) select 'Patates (çiğ)',77,2,17,0.1 where not exists (select 1 from public.foods where name='Patates (çiğ)');
insert into public.foods (name,calories,protein,carbs,fat) select 'Pirinç (kuru)',365,7,80,0.7 where not exists (select 1 from public.foods where name='Pirinç (kuru)');
insert into public.foods (name,calories,protein,carbs,fat) select 'Pirinç (pişmiş)',130,2.7,28,0.3 where not exists (select 1 from public.foods where name='Pirinç (pişmiş)');
insert into public.foods (name,calories,protein,carbs,fat) select 'Bulgur (kuru)',342,12,76,1.3 where not exists (select 1 from public.foods where name='Bulgur (kuru)');
insert into public.foods (name,calories,protein,carbs,fat) select 'Makarna (kuru)',350,12,72,1.5 where not exists (select 1 from public.foods where name='Makarna (kuru)');
insert into public.foods (name,calories,protein,carbs,fat) select 'Makarna (pişmiş)',158,5.8,31,0.9 where not exists (select 1 from public.foods where name='Makarna (pişmiş)');
insert into public.foods (name,calories,protein,carbs,fat) select 'Tam buğday ekmeği',247,13,41,4.2 where not exists (select 1 from public.foods where name='Tam buğday ekmeği');
insert into public.foods (name,calories,protein,carbs,fat) select 'Beyaz ekmek',265,9,49,3.2 where not exists (select 1 from public.foods where name='Beyaz ekmek');
insert into public.foods (name,calories,protein,carbs,fat) select 'Kinoa (kuru)',368,14,64,6 where not exists (select 1 from public.foods where name='Kinoa (kuru)');
insert into public.foods (name,calories,protein,carbs,fat) select 'Nohut (haşlanmış)',164,8.9,27.4,2.6 where not exists (select 1 from public.foods where name='Nohut (haşlanmış)');
insert into public.foods (name,calories,protein,carbs,fat) select 'Kuru fasulye (haşlanmış)',127,8.7,23,0.5 where not exists (select 1 from public.foods where name='Kuru fasulye (haşlanmış)');
insert into public.foods (name,calories,protein,carbs,fat) select 'Yeşil mercimek (haşlanmış)',116,9,20,0.4 where not exists (select 1 from public.foods where name='Yeşil mercimek (haşlanmış)');
insert into public.foods (name,calories,protein,carbs,fat) select 'Kırmızı mercimek (kuru)',352,25,60,1.1 where not exists (select 1 from public.foods where name='Kırmızı mercimek (kuru)');
insert into public.foods (name,calories,protein,carbs,fat) select 'Tereyağı',717,0.9,0.1,81 where not exists (select 1 from public.foods where name='Tereyağı');
insert into public.foods (name,calories,protein,carbs,fat) select 'Avokado',160,2,8.5,14.7 where not exists (select 1 from public.foods where name='Avokado');
insert into public.foods (name,calories,protein,carbs,fat) select 'Fıstık ezmesi',588,25,20,50 where not exists (select 1 from public.foods where name='Fıstık ezmesi');
insert into public.foods (name,calories,protein,carbs,fat) select 'Badem',579,21,22,50 where not exists (select 1 from public.foods where name='Badem');
insert into public.foods (name,calories,protein,carbs,fat) select 'Fındık',628,15,17,61 where not exists (select 1 from public.foods where name='Fındık');
insert into public.foods (name,calories,protein,carbs,fat) select 'Ceviz',654,15,14,65 where not exists (select 1 from public.foods where name='Ceviz');
insert into public.foods (name,calories,protein,carbs,fat) select 'Kaju',553,18,30,44 where not exists (select 1 from public.foods where name='Kaju');
insert into public.foods (name,calories,protein,carbs,fat) select 'Antep fıstığı',560,20,27,45 where not exists (select 1 from public.foods where name='Antep fıstığı');
insert into public.foods (name,calories,protein,carbs,fat) select 'Yoğurt (tam yağlı)',61,3.5,4.7,3.3 where not exists (select 1 from public.foods where name='Yoğurt (tam yağlı)');
insert into public.foods (name,calories,protein,carbs,fat) select 'Süzme yoğurt (örnek)',97,9,4,5 where not exists (select 1 from public.foods where name='Süzme yoğurt (örnek)');
insert into public.foods (name,calories,protein,carbs,fat) select 'Kefir',55,3.5,4.5,2.5 where not exists (select 1 from public.foods where name='Kefir');
insert into public.foods (name,calories,protein,carbs,fat) select 'Süt (tam yağlı)',61,3.2,4.8,3.3 where not exists (select 1 from public.foods where name='Süt (tam yağlı)');
insert into public.foods (name,calories,protein,carbs,fat) select 'Süt (yağsız)',34,3.4,5,0.1 where not exists (select 1 from public.foods where name='Süt (yağsız)');
insert into public.foods (name,calories,protein,carbs,fat) select 'Lor (örnek)',100,18,3,2 where not exists (select 1 from public.foods where name='Lor (örnek)');
insert into public.foods (name,calories,protein,carbs,fat) select 'Kaşar',350,25,2,27 where not exists (select 1 from public.foods where name='Kaşar');
insert into public.foods (name,calories,protein,carbs,fat) select 'Beyaz peynir',264,14,4,21 where not exists (select 1 from public.foods where name='Beyaz peynir');
insert into public.foods (name,calories,protein,carbs,fat) select 'Muz',89,1.1,23,0.3 where not exists (select 1 from public.foods where name='Muz');
insert into public.foods (name,calories,protein,carbs,fat) select 'Elma',52,0.3,14,0.2 where not exists (select 1 from public.foods where name='Elma');
insert into public.foods (name,calories,protein,carbs,fat) select 'Çilek',32,0.7,7.7,0.3 where not exists (select 1 from public.foods where name='Çilek');
insert into public.foods (name,calories,protein,carbs,fat) select 'Yaban mersini',57,0.7,14.5,0.3 where not exists (select 1 from public.foods where name='Yaban mersini');
insert into public.foods (name,calories,protein,carbs,fat) select 'Kivi',61,1.1,15,0.5 where not exists (select 1 from public.foods where name='Kivi');
insert into public.foods (name,calories,protein,carbs,fat) select 'Portakal',47,0.9,12,0.1 where not exists (select 1 from public.foods where name='Portakal');
insert into public.foods (name,calories,protein,carbs,fat) select 'Armut',57,0.4,15,0.1 where not exists (select 1 from public.foods where name='Armut');
insert into public.foods (name,calories,protein,carbs,fat) select 'Üzüm',69,0.7,18,0.2 where not exists (select 1 from public.foods where name='Üzüm');
insert into public.foods (name,calories,protein,carbs,fat) select 'Ananas',50,0.5,13,0.1 where not exists (select 1 from public.foods where name='Ananas');
insert into public.foods (name,calories,protein,carbs,fat) select 'Karpuz',30,0.6,7.6,0.2 where not exists (select 1 from public.foods where name='Karpuz');
insert into public.foods (name,calories,protein,carbs,fat) select 'Brokoli',34,2.8,6.6,0.4 where not exists (select 1 from public.foods where name='Brokoli');
insert into public.foods (name,calories,protein,carbs,fat) select 'Kabak',17,1.2,3.1,0.3 where not exists (select 1 from public.foods where name='Kabak');
insert into public.foods (name,calories,protein,carbs,fat) select 'Ispanak',23,2.9,3.6,0.4 where not exists (select 1 from public.foods where name='Ispanak');
insert into public.foods (name,calories,protein,carbs,fat) select 'Havuç',41,0.9,9.6,0.2 where not exists (select 1 from public.foods where name='Havuç');
insert into public.foods (name,calories,protein,carbs,fat) select 'Domates',18,0.9,3.9,0.2 where not exists (select 1 from public.foods where name='Domates');
insert into public.foods (name,calories,protein,carbs,fat) select 'Salatalık',15,0.7,3.6,0.1 where not exists (select 1 from public.foods where name='Salatalık');
insert into public.foods (name,calories,protein,carbs,fat) select 'Karnabahar',25,1.9,5,0.3 where not exists (select 1 from public.foods where name='Karnabahar');
insert into public.foods (name,calories,protein,carbs,fat) select 'Mantar',22,3.1,3.3,0.3 where not exists (select 1 from public.foods where name='Mantar');
insert into public.foods (name,calories,protein,carbs,fat) select 'Biber',31,1,6,0.3 where not exists (select 1 from public.foods where name='Biber');
insert into public.foods (name,calories,protein,carbs,fat) select 'Marul',15,1.4,2.9,0.2 where not exists (select 1 from public.foods where name='Marul');
insert into public.foods (name,calories,protein,carbs,fat) select 'Bal',304,0.3,82,0 where not exists (select 1 from public.foods where name='Bal');
insert into public.foods (name,calories,protein,carbs,fat) select 'Bitter çikolata %70',598,8,46,43 where not exists (select 1 from public.foods where name='Bitter çikolata %70');
insert into public.foods (name,calories,protein,carbs,fat) select 'Whey isolate (örnek)',370,85,3,2 where not exists (select 1 from public.foods where name='Whey isolate (örnek)');
insert into public.foods (name,calories,protein,carbs,fat) select 'Kazein (örnek)',360,76,8,2 where not exists (select 1 from public.foods where name='Kazein (örnek)');
insert into public.foods (name,calories,protein,carbs,fat) select 'Tahin',595,17,21,54 where not exists (select 1 from public.foods where name='Tahin');
insert into public.foods (name,calories,protein,carbs,fat) select 'Chia',486,17,42,31 where not exists (select 1 from public.foods where name='Chia');
insert into public.foods (name,calories,protein,carbs,fat) select 'Keten tohumu',534,18,29,42 where not exists (select 1 from public.foods where name='Keten tohumu');
insert into public.foods (name,calories,protein,carbs,fat) select 'Hurma',277,1.8,75,0.2 where not exists (select 1 from public.foods where name='Hurma');
insert into public.foods (name,calories,protein,carbs,fat) select 'Kuru üzüm',299,3,79,0.5 where not exists (select 1 from public.foods where name='Kuru üzüm');
insert into public.foods (name,calories,protein,carbs,fat) select 'Mısır (haşlanmış)',96,3.4,21,1.5 where not exists (select 1 from public.foods where name='Mısır (haşlanmış)');
insert into public.foods (name,calories,protein,carbs,fat) select 'Bezelye (haşlanmış)',84,5.4,15.6,0.2 where not exists (select 1 from public.foods where name='Bezelye (haşlanmış)');
insert into public.foods (name,calories,protein,carbs,fat) select 'Tofu',144,17,3,9 where not exists (select 1 from public.foods where name='Tofu');
insert into public.foods (name,calories,protein,carbs,fat) select 'Edamame',121,12,9,5 where not exists (select 1 from public.foods where name='Edamame');
insert into public.foods (name,calories,protein,carbs,fat) select 'Tavuk göğsü (pişmiş)',165,31,0,3.6 where not exists (select 1 from public.foods where name='Tavuk göğsü (pişmiş)');
insert into public.foods (name,calories,protein,carbs,fat) select 'Tatlı patates (haşlanmış)',76,1.4,17.7,0.1 where not exists (select 1 from public.foods where name='Tatlı patates (haşlanmış)');
insert into public.foods (name,calories,protein,carbs,fat) select 'Patates (haşlanmış)',87,1.9,20,0.1 where not exists (select 1 from public.foods where name='Patates (haşlanmış)');
insert into public.foods (name,calories,protein,carbs,fat) select 'Bulgur (pişmiş)',83,3.1,18.6,0.2 where not exists (select 1 from public.foods where name='Bulgur (pişmiş)');
insert into public.foods (name,calories,protein,carbs,fat) select 'Kinoa (pişmiş)',120,4.4,21.3,1.9 where not exists (select 1 from public.foods where name='Kinoa (pişmiş)');
insert into public.foods (name,calories,protein,carbs,fat) select 'Yulaf (suyla pişmiş)',71,2.5,12,1.5 where not exists (select 1 from public.foods where name='Yulaf (suyla pişmiş)');
do $$ begin
if not exists (select 1 from public.exercises where name='Incline Chest Press Machine') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Incline Chest Press Machine','Göğüs';
 else insert into public.exercises(name) values ('Incline Chest Press Machine'); end if; end if;
if not exists (select 1 from public.exercises where name='Bench Press') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Bench Press','Göğüs';
 else insert into public.exercises(name) values ('Bench Press'); end if; end if;
if not exists (select 1 from public.exercises where name='Incline Barbell Press') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Incline Barbell Press','Göğüs';
 else insert into public.exercises(name) values ('Incline Barbell Press'); end if; end if;
if not exists (select 1 from public.exercises where name='Dumbbell Bench Press') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Dumbbell Bench Press','Göğüs';
 else insert into public.exercises(name) values ('Dumbbell Bench Press'); end if; end if;
if not exists (select 1 from public.exercises where name='Incline Dumbbell Press') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Incline Dumbbell Press','Göğüs';
 else insert into public.exercises(name) values ('Incline Dumbbell Press'); end if; end if;
if not exists (select 1 from public.exercises where name='Pec Deck Fly') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Pec Deck Fly','Göğüs';
 else insert into public.exercises(name) values ('Pec Deck Fly'); end if; end if;
if not exists (select 1 from public.exercises where name='Cable Fly') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Cable Fly','Göğüs';
 else insert into public.exercises(name) values ('Cable Fly'); end if; end if;
if not exists (select 1 from public.exercises where name='Low to High Cable Fly') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Low to High Cable Fly','Göğüs';
 else insert into public.exercises(name) values ('Low to High Cable Fly'); end if; end if;
if not exists (select 1 from public.exercises where name='High to Low Cable Fly') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'High to Low Cable Fly','Göğüs';
 else insert into public.exercises(name) values ('High to Low Cable Fly'); end if; end if;
if not exists (select 1 from public.exercises where name='Push Up') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Push Up','Göğüs';
 else insert into public.exercises(name) values ('Push Up'); end if; end if;
if not exists (select 1 from public.exercises where name='Chest Dip') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Chest Dip','Göğüs';
 else insert into public.exercises(name) values ('Chest Dip'); end if; end if;
if not exists (select 1 from public.exercises where name='Decline Press') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Decline Press','Göğüs';
 else insert into public.exercises(name) values ('Decline Press'); end if; end if;
if not exists (select 1 from public.exercises where name='Smith Incline Press') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Smith Incline Press','Göğüs';
 else insert into public.exercises(name) values ('Smith Incline Press'); end if; end if;
if not exists (select 1 from public.exercises where name='Smith Bench Press') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Smith Bench Press','Göğüs';
 else insert into public.exercises(name) values ('Smith Bench Press'); end if; end if;
if not exists (select 1 from public.exercises where name='Machine Chest Press') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Machine Chest Press','Göğüs';
 else insert into public.exercises(name) values ('Machine Chest Press'); end if; end if;
if not exists (select 1 from public.exercises where name='Lat Pulldown') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Lat Pulldown','Sırt';
 else insert into public.exercises(name) values ('Lat Pulldown'); end if; end if;
if not exists (select 1 from public.exercises where name='Wide Grip Lat Pulldown') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Wide Grip Lat Pulldown','Sırt';
 else insert into public.exercises(name) values ('Wide Grip Lat Pulldown'); end if; end if;
if not exists (select 1 from public.exercises where name='Close Grip Supinated Lat Pulldown') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Close Grip Supinated Lat Pulldown','Sırt';
 else insert into public.exercises(name) values ('Close Grip Supinated Lat Pulldown'); end if; end if;
if not exists (select 1 from public.exercises where name='Neutral Grip Lat Pulldown') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Neutral Grip Lat Pulldown','Sırt';
 else insert into public.exercises(name) values ('Neutral Grip Lat Pulldown'); end if; end if;
if not exists (select 1 from public.exercises where name='Pull Up') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Pull Up','Sırt';
 else insert into public.exercises(name) values ('Pull Up'); end if; end if;
if not exists (select 1 from public.exercises where name='Chin Up') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Chin Up','Sırt';
 else insert into public.exercises(name) values ('Chin Up'); end if; end if;
if not exists (select 1 from public.exercises where name='Seated Cable Row') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Seated Cable Row','Sırt';
 else insert into public.exercises(name) values ('Seated Cable Row'); end if; end if;
if not exists (select 1 from public.exercises where name='Chest Supported Row') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Chest Supported Row','Sırt';
 else insert into public.exercises(name) values ('Chest Supported Row'); end if; end if;
if not exists (select 1 from public.exercises where name='Kelso Shrug') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Kelso Shrug','Sırt';
 else insert into public.exercises(name) values ('Kelso Shrug'); end if; end if;
if not exists (select 1 from public.exercises where name='Wide Grip Chest Supported Kelso Shrug') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Wide Grip Chest Supported Kelso Shrug','Sırt';
 else insert into public.exercises(name) values ('Wide Grip Chest Supported Kelso Shrug'); end if; end if;
if not exists (select 1 from public.exercises where name='T Bar Row') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'T Bar Row','Sırt';
 else insert into public.exercises(name) values ('T Bar Row'); end if; end if;
if not exists (select 1 from public.exercises where name='Barbell Row') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Barbell Row','Sırt';
 else insert into public.exercises(name) values ('Barbell Row'); end if; end if;
if not exists (select 1 from public.exercises where name='Dumbbell Row') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Dumbbell Row','Sırt';
 else insert into public.exercises(name) values ('Dumbbell Row'); end if; end if;
if not exists (select 1 from public.exercises where name='Straight Arm Pulldown') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Straight Arm Pulldown','Sırt';
 else insert into public.exercises(name) values ('Straight Arm Pulldown'); end if; end if;
if not exists (select 1 from public.exercises where name='Single Arm Pulldown') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Single Arm Pulldown','Sırt';
 else insert into public.exercises(name) values ('Single Arm Pulldown'); end if; end if;
if not exists (select 1 from public.exercises where name='Machine Row') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Machine Row','Sırt';
 else insert into public.exercises(name) values ('Machine Row'); end if; end if;
if not exists (select 1 from public.exercises where name='Seal Row') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Seal Row','Sırt';
 else insert into public.exercises(name) values ('Seal Row'); end if; end if;
if not exists (select 1 from public.exercises where name='Meadows Row') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Meadows Row','Sırt';
 else insert into public.exercises(name) values ('Meadows Row'); end if; end if;
if not exists (select 1 from public.exercises where name='Rack Pull') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Rack Pull','Sırt';
 else insert into public.exercises(name) values ('Rack Pull'); end if; end if;
if not exists (select 1 from public.exercises where name='Cable Pullover') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Cable Pullover','Sırt';
 else insert into public.exercises(name) values ('Cable Pullover'); end if; end if;
if not exists (select 1 from public.exercises where name='Cable Lateral Raise') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Cable Lateral Raise','Omuz';
 else insert into public.exercises(name) values ('Cable Lateral Raise'); end if; end if;
if not exists (select 1 from public.exercises where name='Dumbbell Lateral Raise') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Dumbbell Lateral Raise','Omuz';
 else insert into public.exercises(name) values ('Dumbbell Lateral Raise'); end if; end if;
if not exists (select 1 from public.exercises where name='Machine Lateral Raise') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Machine Lateral Raise','Omuz';
 else insert into public.exercises(name) values ('Machine Lateral Raise'); end if; end if;
if not exists (select 1 from public.exercises where name='Reverse Pec Deck') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Reverse Pec Deck','Omuz';
 else insert into public.exercises(name) values ('Reverse Pec Deck'); end if; end if;
if not exists (select 1 from public.exercises where name='Face Pull') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Face Pull','Omuz';
 else insert into public.exercises(name) values ('Face Pull'); end if; end if;
if not exists (select 1 from public.exercises where name='Shoulder Press Machine') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Shoulder Press Machine','Omuz';
 else insert into public.exercises(name) values ('Shoulder Press Machine'); end if; end if;
if not exists (select 1 from public.exercises where name='Overhead Press') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Overhead Press','Omuz';
 else insert into public.exercises(name) values ('Overhead Press'); end if; end if;
if not exists (select 1 from public.exercises where name='Dumbbell Shoulder Press') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Dumbbell Shoulder Press','Omuz';
 else insert into public.exercises(name) values ('Dumbbell Shoulder Press'); end if; end if;
if not exists (select 1 from public.exercises where name='Arnold Press') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Arnold Press','Omuz';
 else insert into public.exercises(name) values ('Arnold Press'); end if; end if;
if not exists (select 1 from public.exercises where name='Rear Delt Cable Fly') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Rear Delt Cable Fly','Omuz';
 else insert into public.exercises(name) values ('Rear Delt Cable Fly'); end if; end if;
if not exists (select 1 from public.exercises where name='Rear Delt Dumbbell Fly') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Rear Delt Dumbbell Fly','Omuz';
 else insert into public.exercises(name) values ('Rear Delt Dumbbell Fly'); end if; end if;
if not exists (select 1 from public.exercises where name='Front Raise') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Front Raise','Omuz';
 else insert into public.exercises(name) values ('Front Raise'); end if; end if;
if not exists (select 1 from public.exercises where name='Y Raise') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Y Raise','Omuz';
 else insert into public.exercises(name) values ('Y Raise'); end if; end if;
if not exists (select 1 from public.exercises where name='Landmine Press') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Landmine Press','Omuz';
 else insert into public.exercises(name) values ('Landmine Press'); end if; end if;
if not exists (select 1 from public.exercises where name='Upright Row') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Upright Row','Omuz';
 else insert into public.exercises(name) values ('Upright Row'); end if; end if;
if not exists (select 1 from public.exercises where name='Incline Dumbbell Curl') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Incline Dumbbell Curl','Biceps';
 else insert into public.exercises(name) values ('Incline Dumbbell Curl'); end if; end if;
if not exists (select 1 from public.exercises where name='Preacher Curl') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Preacher Curl','Biceps';
 else insert into public.exercises(name) values ('Preacher Curl'); end if; end if;
if not exists (select 1 from public.exercises where name='Hammer Curl') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Hammer Curl','Biceps';
 else insert into public.exercises(name) values ('Hammer Curl'); end if; end if;
if not exists (select 1 from public.exercises where name='Cable Curl') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Cable Curl','Biceps';
 else insert into public.exercises(name) values ('Cable Curl'); end if; end if;
if not exists (select 1 from public.exercises where name='Bayesian Curl') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Bayesian Curl','Biceps';
 else insert into public.exercises(name) values ('Bayesian Curl'); end if; end if;
if not exists (select 1 from public.exercises where name='Barbell Curl') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Barbell Curl','Biceps';
 else insert into public.exercises(name) values ('Barbell Curl'); end if; end if;
if not exists (select 1 from public.exercises where name='EZ Bar Curl') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'EZ Bar Curl','Biceps';
 else insert into public.exercises(name) values ('EZ Bar Curl'); end if; end if;
if not exists (select 1 from public.exercises where name='Spider Curl') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Spider Curl','Biceps';
 else insert into public.exercises(name) values ('Spider Curl'); end if; end if;
if not exists (select 1 from public.exercises where name='Concentration Curl') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Concentration Curl','Biceps';
 else insert into public.exercises(name) values ('Concentration Curl'); end if; end if;
if not exists (select 1 from public.exercises where name='Machine Curl') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Machine Curl','Biceps';
 else insert into public.exercises(name) values ('Machine Curl'); end if; end if;
if not exists (select 1 from public.exercises where name='Cross Body Hammer Curl') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Cross Body Hammer Curl','Biceps';
 else insert into public.exercises(name) values ('Cross Body Hammer Curl'); end if; end if;
if not exists (select 1 from public.exercises where name='Reverse Cable Curl') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Reverse Cable Curl','Biceps';
 else insert into public.exercises(name) values ('Reverse Cable Curl'); end if; end if;
if not exists (select 1 from public.exercises where name='Triceps Pushdown') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Triceps Pushdown','Triceps';
 else insert into public.exercises(name) values ('Triceps Pushdown'); end if; end if;
if not exists (select 1 from public.exercises where name='Rope Pushdown') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Rope Pushdown','Triceps';
 else insert into public.exercises(name) values ('Rope Pushdown'); end if; end if;
if not exists (select 1 from public.exercises where name='Overhead Cable Extension') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Overhead Cable Extension','Triceps';
 else insert into public.exercises(name) values ('Overhead Cable Extension'); end if; end if;
if not exists (select 1 from public.exercises where name='Skull Crusher') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Skull Crusher','Triceps';
 else insert into public.exercises(name) values ('Skull Crusher'); end if; end if;
if not exists (select 1 from public.exercises where name='Close Grip Bench Press') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Close Grip Bench Press','Triceps';
 else insert into public.exercises(name) values ('Close Grip Bench Press'); end if; end if;
if not exists (select 1 from public.exercises where name='Triceps Dip') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Triceps Dip','Triceps';
 else insert into public.exercises(name) values ('Triceps Dip'); end if; end if;
if not exists (select 1 from public.exercises where name='Single Arm Pushdown') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Single Arm Pushdown','Triceps';
 else insert into public.exercises(name) values ('Single Arm Pushdown'); end if; end if;
if not exists (select 1 from public.exercises where name='Dumbbell Overhead Extension') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Dumbbell Overhead Extension','Triceps';
 else insert into public.exercises(name) values ('Dumbbell Overhead Extension'); end if; end if;
if not exists (select 1 from public.exercises where name='JM Press') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'JM Press','Triceps';
 else insert into public.exercises(name) values ('JM Press'); end if; end if;
if not exists (select 1 from public.exercises where name='Kickback') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Kickback','Triceps';
 else insert into public.exercises(name) values ('Kickback'); end if; end if;
if not exists (select 1 from public.exercises where name='Machine Triceps Extension') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Machine Triceps Extension','Triceps';
 else insert into public.exercises(name) values ('Machine Triceps Extension'); end if; end if;
if not exists (select 1 from public.exercises where name='Leg Extension') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Leg Extension','Quadriceps';
 else insert into public.exercises(name) values ('Leg Extension'); end if; end if;
if not exists (select 1 from public.exercises where name='Squat') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Squat','Quadriceps';
 else insert into public.exercises(name) values ('Squat'); end if; end if;
if not exists (select 1 from public.exercises where name='Front Squat') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Front Squat','Quadriceps';
 else insert into public.exercises(name) values ('Front Squat'); end if; end if;
if not exists (select 1 from public.exercises where name='Hack Squat') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Hack Squat','Quadriceps';
 else insert into public.exercises(name) values ('Hack Squat'); end if; end if;
if not exists (select 1 from public.exercises where name='Bulgarian Split Squat') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Bulgarian Split Squat','Quadriceps';
 else insert into public.exercises(name) values ('Bulgarian Split Squat'); end if; end if;
if not exists (select 1 from public.exercises where name='Leg Press') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Leg Press','Quadriceps';
 else insert into public.exercises(name) values ('Leg Press'); end if; end if;
if not exists (select 1 from public.exercises where name='Smith Squat') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Smith Squat','Quadriceps';
 else insert into public.exercises(name) values ('Smith Squat'); end if; end if;
if not exists (select 1 from public.exercises where name='Goblet Squat') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Goblet Squat','Quadriceps';
 else insert into public.exercises(name) values ('Goblet Squat'); end if; end if;
if not exists (select 1 from public.exercises where name='Walking Lunge') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Walking Lunge','Quadriceps';
 else insert into public.exercises(name) values ('Walking Lunge'); end if; end if;
if not exists (select 1 from public.exercises where name='Reverse Lunge') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Reverse Lunge','Quadriceps';
 else insert into public.exercises(name) values ('Reverse Lunge'); end if; end if;
if not exists (select 1 from public.exercises where name='Step Up') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Step Up','Quadriceps';
 else insert into public.exercises(name) values ('Step Up'); end if; end if;
if not exists (select 1 from public.exercises where name='Sissy Squat') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Sissy Squat','Quadriceps';
 else insert into public.exercises(name) values ('Sissy Squat'); end if; end if;
if not exists (select 1 from public.exercises where name='Belt Squat') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Belt Squat','Quadriceps';
 else insert into public.exercises(name) values ('Belt Squat'); end if; end if;
if not exists (select 1 from public.exercises where name='Pendulum Squat') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Pendulum Squat','Quadriceps';
 else insert into public.exercises(name) values ('Pendulum Squat'); end if; end if;
if not exists (select 1 from public.exercises where name='Seated Leg Curl') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Seated Leg Curl','Hamstring';
 else insert into public.exercises(name) values ('Seated Leg Curl'); end if; end if;
if not exists (select 1 from public.exercises where name='Lying Leg Curl') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Lying Leg Curl','Hamstring';
 else insert into public.exercises(name) values ('Lying Leg Curl'); end if; end if;
if not exists (select 1 from public.exercises where name='Standing Leg Curl') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Standing Leg Curl','Hamstring';
 else insert into public.exercises(name) values ('Standing Leg Curl'); end if; end if;
if not exists (select 1 from public.exercises where name='Smith Machine Stiff Leg Deadlift') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Smith Machine Stiff Leg Deadlift','Hamstring';
 else insert into public.exercises(name) values ('Smith Machine Stiff Leg Deadlift'); end if; end if;
if not exists (select 1 from public.exercises where name='Romanian Deadlift') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Romanian Deadlift','Hamstring';
 else insert into public.exercises(name) values ('Romanian Deadlift'); end if; end if;
if not exists (select 1 from public.exercises where name='Dumbbell RDL') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Dumbbell RDL','Hamstring';
 else insert into public.exercises(name) values ('Dumbbell RDL'); end if; end if;
if not exists (select 1 from public.exercises where name='Good Morning') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Good Morning','Hamstring';
 else insert into public.exercises(name) values ('Good Morning'); end if; end if;
if not exists (select 1 from public.exercises where name='Nordic Curl') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Nordic Curl','Hamstring';
 else insert into public.exercises(name) values ('Nordic Curl'); end if; end if;
if not exists (select 1 from public.exercises where name='Glute Ham Raise') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Glute Ham Raise','Hamstring';
 else insert into public.exercises(name) values ('Glute Ham Raise'); end if; end if;
if not exists (select 1 from public.exercises where name='Single Leg RDL') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Single Leg RDL','Hamstring';
 else insert into public.exercises(name) values ('Single Leg RDL'); end if; end if;
if not exists (select 1 from public.exercises where name='Hip Thrust') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Hip Thrust','Kalça';
 else insert into public.exercises(name) values ('Hip Thrust'); end if; end if;
if not exists (select 1 from public.exercises where name='Abductor Machine') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Abductor Machine','Kalça';
 else insert into public.exercises(name) values ('Abductor Machine'); end if; end if;
if not exists (select 1 from public.exercises where name='Glute Kickback') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Glute Kickback','Kalça';
 else insert into public.exercises(name) values ('Glute Kickback'); end if; end if;
if not exists (select 1 from public.exercises where name='Glute Bridge') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Glute Bridge','Kalça';
 else insert into public.exercises(name) values ('Glute Bridge'); end if; end if;
if not exists (select 1 from public.exercises where name='Cable Hip Abduction') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Cable Hip Abduction','Kalça';
 else insert into public.exercises(name) values ('Cable Hip Abduction'); end if; end if;
if not exists (select 1 from public.exercises where name='Single Leg Hip Thrust') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Single Leg Hip Thrust','Kalça';
 else insert into public.exercises(name) values ('Single Leg Hip Thrust'); end if; end if;
if not exists (select 1 from public.exercises where name='Frog Pump') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Frog Pump','Kalça';
 else insert into public.exercises(name) values ('Frog Pump'); end if; end if;
if not exists (select 1 from public.exercises where name='Cable Pull Through') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Cable Pull Through','Kalça';
 else insert into public.exercises(name) values ('Cable Pull Through'); end if; end if;
if not exists (select 1 from public.exercises where name='Adductor Machine') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Adductor Machine','İç bacak';
 else insert into public.exercises(name) values ('Adductor Machine'); end if; end if;
if not exists (select 1 from public.exercises where name='Cable Hip Adduction') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Cable Hip Adduction','İç bacak';
 else insert into public.exercises(name) values ('Cable Hip Adduction'); end if; end if;
if not exists (select 1 from public.exercises where name='Copenhagen Plank') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Copenhagen Plank','İç bacak';
 else insert into public.exercises(name) values ('Copenhagen Plank'); end if; end if;
if not exists (select 1 from public.exercises where name='Side Lunge') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Side Lunge','İç bacak';
 else insert into public.exercises(name) values ('Side Lunge'); end if; end if;
if not exists (select 1 from public.exercises where name='Straight Leg Calf Raise') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Straight Leg Calf Raise','Baldır';
 else insert into public.exercises(name) values ('Straight Leg Calf Raise'); end if; end if;
if not exists (select 1 from public.exercises where name='Seated Calf Raise') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Seated Calf Raise','Baldır';
 else insert into public.exercises(name) values ('Seated Calf Raise'); end if; end if;
if not exists (select 1 from public.exercises where name='Standing Calf Raise') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Standing Calf Raise','Baldır';
 else insert into public.exercises(name) values ('Standing Calf Raise'); end if; end if;
if not exists (select 1 from public.exercises where name='Leg Press Calf Raise') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Leg Press Calf Raise','Baldır';
 else insert into public.exercises(name) values ('Leg Press Calf Raise'); end if; end if;
if not exists (select 1 from public.exercises where name='Single Leg Calf Raise') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Single Leg Calf Raise','Baldır';
 else insert into public.exercises(name) values ('Single Leg Calf Raise'); end if; end if;
if not exists (select 1 from public.exercises where name='Donkey Calf Raise') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Donkey Calf Raise','Baldır';
 else insert into public.exercises(name) values ('Donkey Calf Raise'); end if; end if;
if not exists (select 1 from public.exercises where name='Tibialis Raise') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Tibialis Raise','Baldır';
 else insert into public.exercises(name) values ('Tibialis Raise'); end if; end if;
if not exists (select 1 from public.exercises where name='Cable Crunch') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Cable Crunch','Karın';
 else insert into public.exercises(name) values ('Cable Crunch'); end if; end if;
if not exists (select 1 from public.exercises where name='Hanging Leg Raise') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Hanging Leg Raise','Karın';
 else insert into public.exercises(name) values ('Hanging Leg Raise'); end if; end if;
if not exists (select 1 from public.exercises where name='Plank') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Plank','Karın';
 else insert into public.exercises(name) values ('Plank'); end if; end if;
if not exists (select 1 from public.exercises where name='Side Plank') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Side Plank','Karın';
 else insert into public.exercises(name) values ('Side Plank'); end if; end if;
if not exists (select 1 from public.exercises where name='Ab Wheel') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Ab Wheel','Karın';
 else insert into public.exercises(name) values ('Ab Wheel'); end if; end if;
if not exists (select 1 from public.exercises where name='Reverse Crunch') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Reverse Crunch','Karın';
 else insert into public.exercises(name) values ('Reverse Crunch'); end if; end if;
if not exists (select 1 from public.exercises where name='Machine Crunch') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Machine Crunch','Karın';
 else insert into public.exercises(name) values ('Machine Crunch'); end if; end if;
if not exists (select 1 from public.exercises where name='Dead Bug') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Dead Bug','Karın';
 else insert into public.exercises(name) values ('Dead Bug'); end if; end if;
if not exists (select 1 from public.exercises where name='Pallof Press') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Pallof Press','Karın';
 else insert into public.exercises(name) values ('Pallof Press'); end if; end if;
if not exists (select 1 from public.exercises where name='Russian Twist') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Russian Twist','Karın';
 else insert into public.exercises(name) values ('Russian Twist'); end if; end if;
if not exists (select 1 from public.exercises where name='Decline Sit Up') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Decline Sit Up','Karın';
 else insert into public.exercises(name) values ('Decline Sit Up'); end if; end if;
if not exists (select 1 from public.exercises where name='Hanging Knee Raise') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Hanging Knee Raise','Karın';
 else insert into public.exercises(name) values ('Hanging Knee Raise'); end if; end if;
if not exists (select 1 from public.exercises where name='Back Extension') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Back Extension','Bel';
 else insert into public.exercises(name) values ('Back Extension'); end if; end if;
if not exists (select 1 from public.exercises where name='Reverse Hyper') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Reverse Hyper','Bel';
 else insert into public.exercises(name) values ('Reverse Hyper'); end if; end if;
if not exists (select 1 from public.exercises where name='Bird Dog') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Bird Dog','Bel';
 else insert into public.exercises(name) values ('Bird Dog'); end if; end if;
if not exists (select 1 from public.exercises where name='45 Degree Back Extension') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using '45 Degree Back Extension','Bel';
 else insert into public.exercises(name) values ('45 Degree Back Extension'); end if; end if;
if not exists (select 1 from public.exercises where name='Wrist Flexion') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Wrist Flexion','Ön kol';
 else insert into public.exercises(name) values ('Wrist Flexion'); end if; end if;
if not exists (select 1 from public.exercises where name='Wrist Extension') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Wrist Extension','Ön kol';
 else insert into public.exercises(name) values ('Wrist Extension'); end if; end if;
if not exists (select 1 from public.exercises where name='Reverse Curl') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Reverse Curl','Ön kol';
 else insert into public.exercises(name) values ('Reverse Curl'); end if; end if;
if not exists (select 1 from public.exercises where name='Farmer Carry') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Farmer Carry','Ön kol';
 else insert into public.exercises(name) values ('Farmer Carry'); end if; end if;
if not exists (select 1 from public.exercises where name='Wrist Roller') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Wrist Roller','Ön kol';
 else insert into public.exercises(name) values ('Wrist Roller'); end if; end if;
if not exists (select 1 from public.exercises where name='Plate Pinch') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Plate Pinch','Ön kol';
 else insert into public.exercises(name) values ('Plate Pinch'); end if; end if;
if not exists (select 1 from public.exercises where name='Dead Hang') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Dead Hang','Ön kol';
 else insert into public.exercises(name) values ('Dead Hang'); end if; end if;
if not exists (select 1 from public.exercises where name='Yürüyüş') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Yürüyüş','Kardiyo';
 else insert into public.exercises(name) values ('Yürüyüş'); end if; end if;
if not exists (select 1 from public.exercises where name='Koşu') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Koşu','Kardiyo';
 else insert into public.exercises(name) values ('Koşu'); end if; end if;
if not exists (select 1 from public.exercises where name='Bisiklet') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Bisiklet','Kardiyo';
 else insert into public.exercises(name) values ('Bisiklet'); end if; end if;
if not exists (select 1 from public.exercises where name='Eliptik') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Eliptik','Kardiyo';
 else insert into public.exercises(name) values ('Eliptik'); end if; end if;
if not exists (select 1 from public.exercises where name='Merdiven') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Merdiven','Kardiyo';
 else insert into public.exercises(name) values ('Merdiven'); end if; end if;
if not exists (select 1 from public.exercises where name='Kürek') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Kürek','Kardiyo';
 else insert into public.exercises(name) values ('Kürek'); end if; end if;
if not exists (select 1 from public.exercises where name='İp Atlama') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'İp Atlama','Kardiyo';
 else insert into public.exercises(name) values ('İp Atlama'); end if; end if;
if not exists (select 1 from public.exercises where name='Eğimli Yürüyüş') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Eğimli Yürüyüş','Kardiyo';
 else insert into public.exercises(name) values ('Eğimli Yürüyüş'); end if; end if;
if not exists (select 1 from public.exercises where name='Air Bike') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Air Bike','Kardiyo';
 else insert into public.exercises(name) values ('Air Bike'); end if; end if;
if not exists (select 1 from public.exercises where name='Yüzme') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Yüzme','Kardiyo';
 else insert into public.exercises(name) values ('Yüzme'); end if; end if;
if not exists (select 1 from public.exercises where name='Dumbbell Shrug') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Dumbbell Shrug','Trapezius';
 else insert into public.exercises(name) values ('Dumbbell Shrug'); end if; end if;
if not exists (select 1 from public.exercises where name='Barbell Shrug') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Barbell Shrug','Trapezius';
 else insert into public.exercises(name) values ('Barbell Shrug'); end if; end if;
if not exists (select 1 from public.exercises where name='Cable Shrug') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Cable Shrug','Trapezius';
 else insert into public.exercises(name) values ('Cable Shrug'); end if; end if;
if not exists (select 1 from public.exercises where name='Machine Shrug') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Machine Shrug','Trapezius';
 else insert into public.exercises(name) values ('Machine Shrug'); end if; end if;
if not exists (select 1 from public.exercises where name='Overhead Shrug') then
 if exists (select 1 from information_schema.columns where table_schema='public' and table_name='exercises' and column_name='muscle_group') then
 execute 'insert into public.exercises (name,muscle_group) values ($1,$2)' using 'Overhead Shrug','Trapezius';
 else insert into public.exercises(name) values ('Overhead Shrug'); end if; end if;
end $$;
commit;
