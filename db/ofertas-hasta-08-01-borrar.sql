-- =====================================================================
-- MEFG.TECH · Sacar las ofertas hasta el 08/01 (usar el 09/01)
-- Pegar TODO este archivo en Supabase → SQL Editor → New query → Run.
-- Devuelve cada juego a su precio de siempre y lo saca de la sección Ofertas.
-- Los 6 juegos nuevos quedan en la tienda con su precio base.
-- =====================================================================

-- FC 27 Estándar PS4 y PS5: vuelve a lo que valía antes de la oferta (primaria 55.246, secundaria 30.000)
update public.products
set price = 55246, old_price = null, price_sec = 30000, old_price_sec = null, sections = array_remove(sections, 'black-friday')
where id in (1444, 2252) and 'black-friday' = any(sections);

-- El resto
update public.products
set price = old_price, old_price = null, sections = array_remove(sections, 'black-friday')
where 'black-friday' = any(sections) and old_price is not null;
