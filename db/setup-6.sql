-- =====================================================================
-- MEFG.TECH · Parte 6: "Últimos estrenos"
-- Pegar TODO este archivo en Supabase → SQL Editor → New query → Run.
-- No borra nada. Se puede volver a ejecutar.
--
-- Cada juego puede tener su fecha de estreno (se edita en el panel).
-- En el inicio aparecen solos los que salieron en los últimos 2 meses.
-- =====================================================================

alter table public.products add column if not exists release_date date;

-- Estrenos recientes que ya están en el catálogo
update public.products set release_date = '2026-10-02' where name = 'ACE COMBAT 8: WINGS OF THEVE PS5';
update public.products set release_date = '2026-11-19' where name in ('Grand Theft Auto VI PS5', 'Grand Theft Auto VI: Ultimate Edition PS5');
