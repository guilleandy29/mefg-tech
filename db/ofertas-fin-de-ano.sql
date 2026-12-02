-- =====================================================================
-- MEFG.TECH · Descuentos de fin de año: 126 ofertas de PS4 y PS5 (hasta el 14/12/26)
-- Pegar TODO este archivo en Supabase → SQL Editor → New query → Run.
-- Los juegos que ya están en el catálogo pasan al precio de oferta (primaria) y su precio
-- de siempre queda tachado. La secundaria no se toca. Los 19 que no estaban se agregan
-- al catálogo (precio base de Lion tachado) y quedan en la tienda después de las ofertas.
-- Se puede volver a ejecutar. El 15/12 se sacan con db/ofertas-fin-de-ano-borrar.sql
-- =====================================================================

update public.products p
set old_price = v.old, price = v.price,
    sections = case when 'black-friday' = any(p.sections) then p.sections else array_append(p.sections, 'black-friday') end
from (values
  (1598, 11700, 62857),  -- Alien: Isolation - THE COLLECTION PS4
  (1710, 9500, 32069),  -- Battlefield 4 Premium Edition PS4
  (2110, 11700, 39286),  -- Battlefield V Definitive Edition PS4
  (1903, 9500, 32069),  -- Battlefield 1 Revolution PS4
  (1440, 4400, 55000),  -- Borderlands 3 Next Level Bundle PS4
  (1637, 17000, 47576),  -- Call of Duty: Advanced Warfare Gold Edition PS4
  (1993, 16100, 47576),  -- Call of Duty: Black Ops 4 PS4
  (1824, 16100, 47576),  -- Call of Duty: Black Ops Cold War PS4
  (2214, 21900, 61291),  -- Call of Duty: Black Ops Cold War PS5 ESPAÑOL LATINO
  (1853, 17000, 47575),  -- Call of Duty: Ghosts Gold Edition PS4
  (1501, 16100, 47576),  -- Call of Duty: Infinite Warfare PS4
  (2090, 4900, 19285),  -- Call of Duty: Modern Warfare 2 Campaign Remastered PS4
  (1839, 16100, 92353),  -- Call of Duty: Modern Warfare ESPAÑOL LATINO PS4
  (1576, 28000, 61111),  -- Call of Duty: Modern Warfare III ESPAÑOL LATINO PS4
  (1673, 4800, 31176),  -- Call of Duty: Modern Warfare Remastered PS4
  (1527, 7900, 47500),  -- Call of Duty: Vanguard PS4 ESPAÑOL ESPAÑA
  (1961, 21900, 47500),  -- Call of Duty: Vanguard PS4 ESPAÑOL LATINO
  (2215, 8500, 53125),  -- Call of Duty: Vanguard PS5 ESPAÑOL ESPAÑA
  (2216, 23700, 53409),  -- Call of Duty: Vanguard PS5 ESPAÑOL LATINO
  (1419, 14700, 170000),  -- Crash Bandicoot - Crashiversary Bundle PS4
  (1684, 12100, 125000),  -- Crash Bandicoot - Quadrilogy Bundle PS4
  (1628, 9300, 77500),  -- Crash + Spyro Triple Play Bundle PS4
  (2225, 29700, 48056),  -- Cronos: The New Dawn PS5
  (1875, 19500, 40976),  -- Cuphead & The Delicious Last Course PS4
  (2146, 5800, 19655),  -- Dakar 18 PS4
  (1761, 10400, 79566),  -- Dead Island - Series Bundle PS4
  (2049, 6900, 55625),  -- Dead Island 2 PS4
  (2108, 11700, 64706),  -- Devil May Cry 5 + Vergil PS4
  (2237, 11700, 32353),  -- Devil May Cry 5 Special Edition PS5
  (1482, 5800, 48333),  -- Diablo III: Eternal Collection PS4
  (1683, 6900, 49286),  -- Diablo II + III (Prime Evil Collection) PS4
  (1563, 16100, 44857),  -- DiRT Rally 2.0 PS4
  (2035, 6000, 15946),  -- DOOM (2016) PS4
  (1510, 17400, 62963),  -- DOOM Eternal Deluxe Edition PS4
  (2169, 27600, 168125),  -- DRAGON BALL FighterZ - Legendary Edition PS4
  (2156, 6900, 30455),  -- Dragon Ball Xenoverse PS4
  (1652, 11700, 78571),  -- Dragon Ball Xenoverse 1 and 2 Bundle PS4
  (2024, 48200, 79464),  -- DRAGON BALL Z: KAKAROT - MASTER EDITION PS4
  (1618, 4700, 20303),  -- Dying Light - Essentials Edition PS4
  (1444, 47000, 55246),  -- EA SPORTS FC 27 Edición Estándar PS4
  (1585, 11700, 31923),  -- Fallout 4: Game of the Year Edition SUBTITULADO PS4
  (1632, 13900, 38857),  -- FAR CRY 4 + FAR CRY PRIMAL BUNDLE PS4
  (2001, 36800, 132963),  -- FAR CRY ANTHOLOGY BUNDLE PS4
  (2270, 32000, 64286),  -- Forza Horizon 5 Deluxe Edition PS5
  (1709, 20500, 32203),  -- Grand Theft Auto V PS4
  (2284, 20500, 32203),  -- Grand Theft Auto V PS5
  (2178, 5100, 30400),  -- HITMAN World of Assassination Part One PS4
  (2047, 9500, 24000),  -- Hogwarts Legacy: Digital Deluxe Edition PS4
  (1545, 8800, 58462),  -- Injustice 2 - Legendary Edition PS4
  (2045, 6900, 15952),  -- Just Cause 3 PS4
  (2164, 10400, 48095),  -- Just Cause 4 - Gold Edition PS4
  (1745, 7700, 31667),  -- Just Cause 4: Reloaded PS4
  (1579, 7700, 47500),  -- LEGO DC Super-Villains PS4
  (2128, 6900, 15952),  -- LEGO Marvel Super Heroes 2 PS4
  (1722, 6900, 15952),  -- LEGO Marvel Super Heroes PS4
  (2017, 6900, 39412),  -- LEGO NINJAGO La Película: Video Game PS4
  (1515, 7700, 23750),  -- LEGO Star Wars: The Force Awakens Deluxe Edition PS4
  (1567, 8600, 64783),  -- LEGO Star Wars: The Skywalker Saga Deluxe Edition PS4
  (1517, 7700, 47500),  -- LEGO The Incredibles PS4
  (1550, 4100, 25625),  -- Life is Strange 2 - Temporada completa PS4
  (1785, 13500, 46364),  -- Mafia: Trilogy PS4
  (1667, 6900, 15952),  -- Middle-earth: Shadow of Mordor-GOTY Edition PS4
  (1532, 7700, 47500),  -- Middle-earth: Shadow of War Definitive Edition PS4
  (2016, 11700, 78571),  -- Mortal Kombat 11 Ultimate + Injustice 2 Legendary Edition Bundle PS4
  (2053, 7700, 47500),  -- Mortal Kombat 11 Ultimate ESPAÑOL LATINO PS4
  (1562, 4100, 45556),  -- Mortal Kombat 11 Ultimate SUBTITULADO PS4
  (2133, 20500, 74723),  -- Mortal Kombat: Legacy Kollection PS4
  (2342, 18300, 56053),  -- Mortal Kombat 1: Definitive Edition PS5
  (1410, 6400, 27391),  -- MotoGP 22 PS4
  (1988, 11700, 91663),  -- MotoGP 25 PS4
  (2346, 11700, 91667),  -- MotoGP 25 PS5
  (2032, 9100, 19778),  -- Need for Speed Deluxe Edition PS4
  (1744, 7700, 47500),  -- Need for Speed Heat PS4
  (2140, 7700, 15833),  -- Need for Speed Payback PS4
  (2354, 9500, 62000),  -- Need for Speed Unbound Palace Edition PS5
  (2109, 7500, 46875),  -- NieR Replicant PS4
  (1418, 7700, 54286),  -- ONE PIECE World Seeker PS4
  (1561, 11700, 35484),  -- ONE PIECE: PIRATE WARRIORS 4 PS4
  (2098, 43900, 98780),  -- ONE PIECE: PIRATE WARRIORS 4 Legendary Edition PS4
  (2010, 16500, 52917),  -- Overcooked! 2 - Gourmet Edition PS4
  (1916, 16100, 27662),  -- PAC-MAN WORLD 2 Re-PAC PS4
  (2363, 18700, 48158),  -- Persona 5 Royal PS5
  (1884, 9500, 36071),  -- Plants vs. Zombies: Battle for Neighborville PS4
  (1593, 7700, 19000),  -- Plants vs. Zombies Garden Warfare PS4
  (1556, 13500, 24048),  -- Prince of Persia The Lost Crown PS4
  (1959, 34600, 80000),  -- Red Dead Redemption & Red Dead Redemption 2 Bundle PS4
  (1621, 20500, 79167),  -- Red Dead Redemption 2: Ultimate Edition PS4
  (1708, 6900, 44667),  -- Rugby 22 PS4
  (2389, 6900, 44667),  -- Rugby 22 PS5
  (1575, 7700, 63333),  -- Sniper Elite 4 PS4
  (1446, 27100, 80000),  -- Sniper Elite 5 Deluxe Edition PS4
  (1600, 29700, 72084),  -- Sonic Racing: CrossWorlds Digital Deluxe Edition PS4
  (1619, 16100, 48409),  -- SONIC X SHADOW GENERATIONS Digital Deluxe Edition PS4
  (1686, 13500, 47143),  -- South Park: The Video Game Collection PS4
  (1597, 16100, 44857),  -- South Park: The Fractured but Whole Gold Edition PS4
  (1471, 11700, 44000),  -- STAR WARS Jedi: Fallen Order Deluxe Edition PS4
  (2404, 25400, 81034),  -- STAR WARS Jedi: Survivor Deluxe Edition PS5
  (1649, 4000, 36364),  -- STAR WARS Battlefront II PS4
  (1505, 3700, 19474),  -- STAR WARS Battlefront Ultimate Edition PS4
  (2089, 9500, 30556),  -- Stranded Deep PS4
  (2044, 20500, 32203),  -- Street Fighter 6 PS4
  (1519, 6900, 19143),  -- The Evil Within PS4
  (1407, 4200, 39286),  -- Tomb Raider: Definitive Survivor Trilogy PS4
  (1934, 10400, 40400),  -- Watch Dogs 2 - Deluxe Edition PS4
  (1962, 7700, 27391),  -- WATCH_DOGS COMPLETE EDITION PS4
  (1800, 11700, 91667),  -- WRC 10 - Deluxe Edition PS4
  (2451, 23700, 80000)   -- WWE 2K26 Standard Edition PS5
) as v(id, price, old)
where p.id = v.id and p.price = v.old;

insert into public.products (name, plat, price, old_price, price_sec, old_price_sec, genre, img, sort, active, in_stock, sections)
select v.name, v.plat, v.price, v.old, null, null, null, v.img, 5000, true, true, array['black-friday']
from (values
  ('Demon Slayer -Kimetsu no Yaiba - The Hinokami Chronicles 2 Ultimate Edition PS4', 'PS4', 39000, 57353, 'img/juegos/ps4/demon-slayer-kimetsu-no-yaiba-the-hinokami-chronicles-2-ultimate-edition.webp'),
  ('DRAGON QUEST VII Reimagined PS5', 'PS5', 39000, 52703, 'img/juegos/ps5/dragon-quest-vii-reimagined.webp'),
  ('Maneater Apex Edition PS4', 'PS4', 11700, 45000, 'img/juegos/ps4/maneater-apex-edition.webp'),
  ('Mass Effect: Andromeda – Deluxe Recruit Edition PS4', 'PS4', 9500, 36538, 'img/juegos/ps4/mass-effect-andromeda-deluxe-recruit-edition.webp'),
  ('MXGP 2020 - The Official Motocross Videogame PS4', 'PS4', 5100, 26842, 'img/juegos/ps4/mxgp-2020-the-official-motocross-videogame.webp'),
  ('MXGP 2020 - The Official Motocross Videogame PS5', 'PS5', 5100, 26842, 'img/juegos/ps5/mxgp-2020-the-official-motocross-videogame.webp'),
  ('MXGP 26 - The Official Game PS5', 'PS5', 41200, 52821, 'img/juegos/ps5/mxgp-26-the-official-game.webp'),
  ('RIDE 5 - Special Edition PS5', 'PS5', 17000, 70833, 'img/juegos/ps5/ride-5-special-edition.webp'),
  ('Sniper Ghost Warrior Contracts 2 - Deluxe Arsenal Edition PS4', 'PS4', 6900, 43125, 'img/juegos/ps4/sniper-ghost-warrior-contracts-2-deluxe-arsenal-edition.webp'),
  ('Sniper Ghost Warrior Contracts 2 Complete Edition PS4', 'PS4', 7700, 51333, 'img/juegos/ps4/sniper-ghost-warrior-contracts-2-complete-edition.webp'),
  ('Sniper Ghost Warrior Contracts Full Arsenal Edition PS4', 'PS4', 6900, 43125, 'img/juegos/ps4/sniper-ghost-warrior-contracts-full-arsenal-edition.webp'),
  ('Tennis World Tour 2 - Complete Edition PS5', 'PS5', 9500, 36538, 'img/juegos/ps5/tennis-world-tour-2-complete-edition.webp'),
  ('Undisputed - Championship Edition PS5', 'PS5', 25400, 70556, 'img/juegos/ps5/undisputed-championship-edition.webp'),
  ('DRAGON BALL: Sparking! ZERO - Edición Super Limit-Breaking NEO PS5', 'PS5', 54000, 71053, 'img/juegos/ps5/dragon-ball-sparking-zero-edicion-super-limit-breaking-neo.webp'),
  ('Hitman HD Enhanced Collection PS4', 'PS4', 13500, 54000, 'img/juegos/ps4/hitman-hd-enhanced-collection.webp'),
  ('MLB The Show 26 PS5', 'PS5', 20500, 44565, 'img/juegos/ps5/mlb-the-show-26.webp'),
  ('Watch Dogs 1 + Watch Dogs 2 Gold Editions Bundle PS4', 'PS4', 14800, 77895, 'img/juegos/ps4/watch-dogs-1-watch-dogs-2-gold-editions-bundle.webp'),
  ('Watch Dogs 1 + Watch Dogs 2 Standard Editions Bundle PS4', 'PS4', 13500, 54000, 'img/juegos/ps4/watch-dogs-1-watch-dogs-2-standard-editions-bundle.webp'),
  ('WWE 2K26 Monday Night War Edition PS5', 'PS5', 57500, 130682, 'img/juegos/ps5/wwe-2k26-monday-night-war-edition.webp')
) as v(name, plat, price, old, img)
where not exists (select 1 from public.products p where p.name = v.name and p.plat = v.plat);

-- Título y cuenta regresiva de la sección Ofertas
update public.settings
set data = coalesce(data, '{}'::jsonb) || jsonb_build_object(
  'bf_eyebrow', 'DESCUENTOS DE FIN DE AÑO 💴',
  'bf_title', '¡Antes que termine! 🕰️',
  'bf_end', '2026-12-14T23:59')
where id = 1;
