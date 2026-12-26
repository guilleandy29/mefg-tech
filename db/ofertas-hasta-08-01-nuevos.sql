-- =====================================================================
-- MEFG.TECH · 33 juegos nuevos de la segunda lista, ya en oferta hasta el 08/01/27
-- Pegar TODO este archivo en Supabase → SQL Editor → New query → Run.
-- Se agregan al catálogo con su portada (img/juegos), el precio de oferta y el de siempre tachado.
-- Precio de siempre: precio de lista de PS Store Argentina, con lo que ya cobra la tienda por juegos de ese valor.
-- Se puede volver a ejecutar: los que ya están no se repiten.
-- El 09/01 salen de oferta con db/ofertas-hasta-08-01-borrar.sql y quedan en la tienda.
-- =====================================================================

insert into public.products (name, plat, price, old_price, price_sec, old_price_sec, genre, img, sort, active, in_stock, sections)
select n.name, n.plat, n.price, n.old, null, null, null, n.img, 5000, true, true, array['black-friday']
from (values
  ('Bendy and the Ink Machine PS5', 'PS5', 7700, 19000, 'img/juegos/ps5/bendy-and-the-ink-machine.webp'),
  ('Big Walk PS5', 'PS5', 16100, 19000, 'img/juegos/ps5/big-walk.webp'),
  ('Company of Heroes 3 PS5', 'PS5', 25400, 53000, 'img/juegos/ps5/company-of-heroes-3.webp'),
  ('Ghost of Yōtei Complete Edition PS5', 'PS5', 48200, 61300, 'img/juegos/ps5/ghost-of-yotei-complete-edition.webp'),
  ('MIO: Memories in Orbit PS5', 'PS5', 14400, 19000, 'img/juegos/ps5/mio-memories-in-orbit.webp'),
  ('PEAK PS5', 'PS5', 9500, 10500, 'img/juegos/ps5/peak.webp'),
  ('Resonance: A Plague Tale Legacy PS5', 'PS5', 43900, 53000, 'img/juegos/ps5/resonance-a-plague-tale-legacy.webp'),
  ('Teardown PS5', 'PS5', 16100, 27500, 'img/juegos/ps5/teardown.webp'),
  ('The Blood of Dawnwalker PS5', 'PS5', 54000, 61300, 'img/juegos/ps5/the-blood-of-dawnwalker.webp'),
  ('The Sinking City 2 PS5', 'PS5', 34600, 44600, 'img/juegos/ps5/the-sinking-city-2.webp'),
  ('TopSpin 2K25 PS5', 'PS5', 16100, 19000, 'img/juegos/ps5/topspin-2k25.webp'),
  ('Trails in the Sky 1st Chapter PS5', 'PS5', 29700, 53000, 'img/juegos/ps5/trails-in-the-sky-1st-chapter.webp'),
  ('Trails in the Sky 2nd Chapter PS5', 'PS5', 48200, 53000, 'img/juegos/ps5/trails-in-the-sky-2nd-chapter.webp'),
  ('Wreckfest PS5', 'PS5', 13500, 36100, 'img/juegos/ps5/wreckfest.webp'),
  ('Truck Driver - Gold Edition PS5', 'PS5', 20500, 36100, 'img/juegos/ps5/truck-driver-gold-edition.webp'),
  ('MOUSE: P.I. For Hire PS5', 'PS5', 23200, 27500, 'img/juegos/ps5/mouse-p-i-for-hire.webp'),
  ('Berserk and the Band of the Hawk PS4', 'PS4', 25400, 53000, 'img/juegos/ps4/berserk-and-the-band-of-the-hawk.webp'),
  ('Creed Rise to Glory PS4', 'PS4', 16100, 27500, 'img/juegos/ps4/creed-rise-to-glory.webp'),
  ('DYNASTY WARRIORS 9 PS4', 'PS4', 13500, 19000, 'img/juegos/ps4/dynasty-warriors-9.webp'),
  ('Five Nights at Freddy''s 3 PS4', 'PS4', 6000, 8900, 'img/juegos/ps4/five-nights-at-freddys-3.webp'),
  ('Ice Age: Una Aventura de Bellotas PS4', 'PS4', 10400, 27500, 'img/juegos/ps4/ice-age-una-aventura-de-bellotas.webp'),
  ('Inscryption PS4', 'PS4', 8600, 19000, 'img/juegos/ps4/inscryption.webp'),
  ('Jagged Alliance 3 PS4', 'PS4', 21900, 53000, 'img/juegos/ps4/jagged-alliance-3.webp'),
  ('KINGDOM HEARTS HD 2.8 FINAL CHAPTER PROLOGUE PS4', 'PS4', 25400, 36100, 'img/juegos/ps4/kingdom-hearts-hd-2-8-final-chapter-prologue.webp'),
  ('LEGO 2: El videojuego La gran aventura PS4', 'PS4', 7700, 36100, 'img/juegos/ps4/lego-2-el-videojuego-la-gran-aventura.webp'),
  ('Los Pitufos - Village Party PS4', 'PS4', 9500, 36100, 'img/juegos/ps4/los-pitufos-village-party.webp'),
  ('Mega Man Legacy Collection 2 PS4', 'PS4', 6900, 19000, 'img/juegos/ps4/mega-man-legacy-collection-2.webp'),
  ('Nickelodeon All-Star Brawl PS4', 'PS4', 11700, 44600, 'img/juegos/ps4/nickelodeon-all-star-brawl.webp'),
  ('Prince of Persia - New Era Bundle PS4', 'PS4', 20500, 47800, 'img/juegos/ps4/prince-of-persia-new-era-bundle.webp'),
  ('Pure Farming 2018 PS4', 'PS4', 5100, 27500, 'img/juegos/ps4/pure-farming-2018.webp'),
  ('S.T.A.L.K.E.R.: Shadow of Chornobyl - Enhanced Edition PS4', 'PS4', 13500, 19000, 'img/juegos/ps4/s-t-a-l-k-e-r-shadow-of-chornobyl-enhanced-edition.webp'),
  ('Toy Story 3 Complete Edition PS4', 'PS4', 20500, 23900, 'img/juegos/ps4/toy-story-3-complete-edition.webp'),
  ('Yakuza: Like a Dragon PS4', 'PS4', 8600, 19000, 'img/juegos/ps4/yakuza-like-a-dragon.webp')
) as n(name, plat, price, old, img)
where not exists (select 1 from public.products p where p.name = n.name and p.plat = n.plat);
