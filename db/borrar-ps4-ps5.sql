-- =====================================================================
-- MEFG.TECH · Borrar TODOS los juegos de PS4 y PS5 (catálogo y ofertas)
-- Pegar TODO este archivo en Supabase → SQL Editor → New query → Run.
-- Los juegos de PS3 no se tocan. No se puede deshacer.
-- =====================================================================

delete from public.products where plat in ('PS4', 'PS5');

-- Para comprobar: tiene que dar 0
select count(*) as quedan_ps4_ps5 from public.products where plat in ('PS4', 'PS5');
