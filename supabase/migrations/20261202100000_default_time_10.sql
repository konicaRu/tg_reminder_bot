-- Время по умолчанию (когда в фразе нет часов): 10:00 вместо 09:00.
-- 1) новое значение по умолчанию для будущих строк settings;
-- 2) у тех, кто сидел на старом умолчании 09:00, тоже ставим 10:00.
--    Если кто-то специально выбрал другое время, его не трогаем.
alter table public.settings alter column default_time set default '10:00';

update public.settings set default_time = '10:00' where default_time = '09:00';
