-- =====================================================================
-- MEFG.TECH · Ofertas destacadas hasta el 08/01/27: 128 ofertas de PS4 y PS5
-- Pegar TODO este archivo en Supabase → SQL Editor → New query → Run.
-- 1) Se agregan al catálogo los 6 juegos que no estaban (portada en img/juegos). Quedan en la
--    tienda después de las ofertas, con el precio base de Lion.
-- 2) Si quedara alguna oferta anterior, ese juego vuelve a su precio de siempre.
-- 3) 122 juegos que ya estaban y los 6 nuevos pasan al precio de oferta (primaria) y su
--    precio de siempre queda tachado. La secundaria solo cambia en FC 27 Estándar.
-- 4) Cuenta regresiva de la sección Ofertas hasta el 08/01 a las 23:59.
-- Se puede volver a ejecutar. El 09/01 se sacan con db/ofertas-hasta-08-01-borrar.sql
-- =====================================================================

begin;

drop table if exists ofertas_nuevas;
create temp table ofertas_nuevas (name text, plat text, price integer, old integer, img text);
insert into ofertas_nuevas values
  ('Call of Duty: Modern Warfare 4 PS5', 'PS5', 48200, 61795, 'img/juegos/ps5/call-of-duty-modern-warfare-4.webp'),
  ('ELDEN RING PS4', 'PS4', 39000, 52703, 'img/juegos/ps4/elden-ring.webp'),
  ('ELDEN RING PS5', 'PS5', 39000, 52703, 'img/juegos/ps5/elden-ring.webp'),
  ('God Of War 2018 Deluxe Edition ESPAÑOL LATINO PS4', 'PS4', 16100, 27288, 'img/juegos/ps4/god-of-war-2018-deluxe-edition-espanol-latino.webp'),
  ('SnowRunner PS4', 'PS4', 17000, 36170, 'img/juegos/ps4/snowrunner.webp'),
  ('SnowRunner PS5', 'PS5', 17000, 36170, 'img/juegos/ps5/snowrunner.webp');

-- 1) Juegos nuevos (primero con su precio base)
insert into public.products (name, plat, price, old_price, price_sec, old_price_sec, genre, img, sort, active, in_stock, sections)
select n.name, n.plat, n.old, null, null, null, null, n.img, 5000, true, true, '{}'
from ofertas_nuevas n
where not exists (select 1 from public.products p where p.name = n.name and p.plat = n.plat);

-- 2) Ofertas anteriores: vuelven al precio de siempre
update public.products
set price = old_price, old_price = null, sections = array_remove(sections, 'black-friday')
where 'black-friday' = any(sections) and old_price is not null;

-- 3a) Juegos que ya estaban: precio de oferta y el de siempre tachado
update public.products p
set old_price = v.old, price = v.price, sections = array_append(p.sections, 'black-friday')
from (values
  (2162, 7200, 23939),  -- A Way Out PS4
  (1698, 5100, 6493),  -- Among Us PS4
  (1822, 9100, 23636),  -- AO Tennis 2 PS4
  (2118, 4500, 90000),  -- Assassin's Creed Origins - GOLD EDITION PS4
  (2196, 29700, 56038),  -- Assassin's Creed Shadows PS5
  (1868, 25400, 79375),  -- Assassin's Creed Triple Pack: Black Flag, Unity, Syndicate PS4
  (1611, 10400, 91667),  -- Assassin's Creed Valhalla ESPAÑOL LATINO PS4
  (1867, 7700, 23000),  -- Batman: Arkham Knight PS4
  (2078, 6900, 30435),  -- Battlefield 1 PS4
  (2205, 18300, 56512),  -- Battlefield 6 Standard Edition PS5
  (1603, 7700, 46667),  -- Battlefield V PS4
  (1706, 9100, 39286),  -- BioShock: The Collection PS4
  (2209, 41200, 52895),  -- Black Myth: Wukong PS5
  (1924, 4300, 86000),  -- Borderlands 3 PS4
  (2210, 25400, 93514),  -- Borderlands 4 PS5
  (1912, 10400, 15000),  -- Bully (Canis Canem Edit) PS4
  (1809, 6000, 15849),  -- Bus Simulator PS4
  (1859, 28000, 56038),  -- Call of Duty: Black Ops 6 PS4
  (2159, 34600, 56140),  -- Call of Duty: Black Ops 7 PS4
  (2030, 29700, 61875),  -- Call of Duty: Black Ops II ESPAÑOL LATINO + Pase de temporada PS4
  (1685, 16100, 71739),  -- Call of Duty: Black Ops III - Zombies Chronicles Edition ESPAÑOL LATINO PS4
  (2076, 7500, 27500),  -- Car Mechanic Simulator 2021 PS4
  (2220, 34600, 55714),  -- Clair Obscur: Expedition 33 PS5
  (2086, 7300, 60833),  -- Crash Bandicoot Bundle - N. Sane Trilogy + CTR Nitro-Fueled PS4
  (1997, 20500, 55882),  -- Cyberpunk 2077 PS4
  (2097, 20500, 47674),  -- Demon Slayer -Kimetsu no Yaiba- The Hinokami Chronicles PS4
  (1780, 20500, 47925),  -- Demon Slayer Hinokami Chronicles 2 Standard Edition PS4
  (1913, 8000, 23333),  -- Descenders PS4
  (2108, 9100, 64706),  -- Devil May Cry 5 + Vergil PS4
  (1543, 11700, 45833),  -- Devil May Cry HD Collection PS4
  (1813, 29700, 44762),  -- Diablo IV - Standard Edition PS4
  (1477, 20500, 39583),  -- DIRT Rally 2.0 - Game of the Year Edition PS4
  (1662, 11700, 27317),  -- DOOM Eternal Standard Edition PS4
  (1599, 7700, 47826),  -- DRAGON BALL FIGHTERZ PS4
  (2244, 29700, 56038),  -- DRAGON BALL: Sparking! ZERO PS5
  (2247, 29700, 61112),  -- Dragon's Dogma 2 PS5
  (1454, 7700, 53077),  -- Dying Light 2 Stay Human Reloaded Edition PS4
  (1439, 11700, 40000),  -- Dying Light Definitive Edition PS4
  (1444, 25900, 61500),  -- EA SPORTS FC 27 Edición Estándar PS4
  (2252, 25900, 61500),  -- EA SPORTS FC 27 Edición Estándar PS5
  (1432, 7300, 73000),  -- EA STAR WARS TRIPLE BUNDLE PS4
  (1657, 10500, 116667),  -- Far Cry 6 Game of the Year Edition PS4
  (1650, 7700, 24054),  -- FINAL FANTASY VII REMAKE PS4
  (2266, 9500, 31429),  -- FINAL FANTASY VII REMAKE PS5
  (1485, 6400, 24231),  -- FOR HONOR STANDARD EDITION PS4
  (2271, 39000, 72222),  -- Forza Horizon 5 Premium Edition PS5
  (2272, 25400, 47925),  -- Forza Horizon 5 Standard Edition PS5
  (1901, 9500, 19000),  -- Gang Beast PS4
  (1701, 25400, 61795),  -- God of War Ragnarök PS4 ESPAÑOL LATINO
  (2278, 28000, 61304),  -- God of War Ragnarök PS5 ESPAÑOL LATINO
  (1929, 37200, 139286),  -- Gran Turismo 7 25th Anniversary Digital Deluxe Edition PS4
  (1777, 20500, 47674),  -- Grand Theft Auto: The Trilogy – The Definitive Edition PS4
  (2134, 29700, 61304),  -- HITMAN World of Assassination PS4
  (1945, 7700, 49375),  -- Hogwarts Legacy PS4 ESPAÑOL LATINO
  (2292, 8600, 55000),  -- Hogwarts Legacy PS5 ESPAÑOL LATINO
  (1845, 16100, 61290),  -- Horizon Forbidden West ESPAÑOL LATINO PS4
  (2080, 6900, 15909),  -- Injustice 2 - Standard Edition PS4
  (1932, 9500, 32333),  -- It Takes Two PS4
  (2025, 13500, 47143),  -- Jurassic World Evolution 2 PS4
  (1779, 17000, 71212),  -- Jurassic World Evolution 2: Dominion Bundle PS4
  (2303, 29700, 48000),  -- Jurassic World Evolution 3 PS5
  (2154, 3800, 27143),  -- Just Cause 3: XXL Edition PS4
  (1980, 7700, 32069),  -- Kingdom Come: Deliverance Royal Edition PS4
  (2312, 53100, 71724),  -- LEGO Batman: Legacy of the Dark Knight Deluxe Edition PS5
  (2313, 41200, 56047),  -- LEGO Batman: Legacy of the Dark Knight PS5
  (1607, 6900, 15909),  -- LEGO Jurassic World PS4
  (1453, 10400, 48182),  -- LEGO Marvel Collection PS4
  (1688, 6000, 15909),  -- LEGO Worlds PS4
  (1554, 13700, 60858),  -- MADiSON PS4
  (2321, 13700, 60857),  -- MADiSON PS5
  (1876, 7700, 35909),  -- Mafia: Definitive Edition PS4
  (2131, 18700, 32203),  -- Marvel's Spider-Man: Game of the Year Edition PS4
  (1941, 13500, 19014),  -- METAL GEAR SOLID V: THE DEFINITIVE EXPERIENCE PS4
  (1887, 4200, 19231),  -- Metro 2033 Redux PS4
  (1797, 6000, 31667),  -- Metro Exodus: Gold Edition PS4
  (1467, 16100, 18992),  -- Minecraft PS4
  (2012, 11700, 32353),  -- Monster Hunter World: Iceborne Master Edition PS4
  (2341, 9100, 40000),  -- Mortal Kombat 1 PS5 ESPAÑOL LATINO
  (1495, 6900, 19167),  -- Mortal Kombat X ESPAÑOL LATINO PS4
  (2173, 20500, 44630),  -- Mount & Blade II: Bannerlord PS4
  (1889, 29700, 61304),  -- NARUTO SHIPPUDEN: Ultimate Ninja STORM Legacy PS4
  (2353, 28000, 60943),  -- NBA 2K27 PS5
  (1830, 8600, 55000),  -- Need for Speed Heat Deluxe Edition PS4
  (2087, 4600, 32857),  -- Need for Speed Hot Pursuit Remastered PS4
  (2002, 9600, 23902),  -- Need for Speed Payback - Deluxe Edition PS4
  (2355, 8600, 55000),  -- Need for Speed Unbound PS5
  (1622, 17000, 31923),  -- NieR: Automata Game of the YoRHa Edition PS4
  (1488, 4000, 16757),  -- Overcooked! PS4
  (2139, 6000, 19032),  -- PAYDAY 2: CRIMEWAVE EDITION PS4
  (1572, 7700, 15800),  -- Plants vs. Zombies Garden Warfare 2 PS4
  (2371, 39000, 52976),  -- PRAGMATA PS5
  (1578, 16100, 47143),  -- Red Dead Redemption 2 PS4
  (1666, 9500, 32069),  -- Resident Evil 2 Remake PS4
  (1950, 9500, 32069),  -- Resident Evil 3 Remake PS4
  (1972, 6900, 15952),  -- Resident Evil 4 (2005) PS4
  (1560, 11700, 32353),  -- Resident Evil 4 Remake PS4
  (2057, 6900, 15952),  -- Resident Evil 5 PS4
  (1394, 6900, 15952),  -- Resident Evil 6 PS4
  (1412, 9500, 16034),  -- Resident Evil 7 biohazard PS4
  (1752, 20500, 63462),  -- Resident Evil 7 Gold Edition & Village Gold Edition PS4
  (2379, 39000, 55625),  -- Resident Evil Requiem PS5
  (2052, 11700, 32353),  -- Resident Evil Village PS4
  (2079, 7700, 34783),  -- Riders Republic PS4
  (1414, 29700, 47903),  -- Sekiro: Shadows Die Twice - GOTY Edition PS4
  (2398, 20500, 60938),  -- SILENT HILL 2 PS5
  (1946, 6900, 30455),  -- Slime Rancher PS4
  (1694, 6900, 27059),  -- South Park: The Stick of Truth PS4
  (2037, 9500, 32333),  -- STAR WARS Jedi: Fallen Order PS4
  (2409, 25400, 56250),  -- Stellar Blade PS5
  (1647, 16100, 27288),  -- Stray PS4
  (2418, 25400, 90714),  -- TEKKEN 8 PS5
  (1847, 16100, 39286),  -- The Crew 2 Gold Edition PS4
  (1728, 10400, 23556),  -- The Crew 2 PS4
  (1438, 9500, 36538),  -- The Elder Scrolls V: Skyrim Special Edition PS4
  (2042, 7700, 18780),  -- THE FOREST PS4
  (1397, 11700, 18983),  -- The Last Of Us Remastered PS4 ESPAÑOL LATINO
  (1629, 13500, 47586),  -- Tom Clancy's Ghost Recon Breakpoint PS4
  (1524, 4200, 16129),  -- Tomb Raider: Definitive Edition PS4
  (2055, 6200, 62000),  -- Tony Hawk's Pro Skater 1 + 2 PS4
  (2436, 34600, 61304),  -- UFC 6 PS5
  (1799, 9100, 76667),  -- Watch Dogs 2 PS4
  (1401, 9500, 36538)   -- WRC 10 FIA World Rally Championship PS4
) as v(id, price, old)
where p.id = v.id;

-- FC 27 Estándar PS4 y PS5: la secundaria también va en oferta
update public.products set price_sec = 14400, old_price_sec = 43100 where id in (1444, 2252);

-- 3b) Juegos nuevos: precio de oferta y el base de Lion tachado
update public.products p
set old_price = n.old, price = n.price, sections = array_append(p.sections, 'black-friday')
from ofertas_nuevas n
where p.name = n.name and p.plat = n.plat;

-- Mismo nombre que en la lista de ofertas (la versión de PS5 es la Intergrade)
update public.products set name = 'FINAL FANTASY VII REMAKE INTERGRADE PS5' where id = 2266;

-- 4) Cuenta regresiva de la sección Ofertas
update public.settings
set data = coalesce(data, '{}'::jsonb) || jsonb_build_object('bf_end', '2027-01-08T23:59')
where id = 1;

drop table if exists ofertas_nuevas;

commit;
