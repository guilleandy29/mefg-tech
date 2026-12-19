-- =====================================================================
-- MEFG.TECH · Sacar las ofertas hasta el 21/12 (usar el 22/12)
-- Pegar TODO este archivo en Supabase → SQL Editor → New query → Run.
-- Devuelve cada juego a su precio de siempre y lo saca de la sección Ofertas.
-- Los 81 juegos nuevos quedan en la tienda con su precio base.
-- =====================================================================

update public.products
set price = old_price, old_price = null, sections = array_remove(sections, 'black-friday')
where 'black-friday' = any(sections) and old_price is not null;
