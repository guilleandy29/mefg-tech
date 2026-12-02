-- =====================================================================
-- MEFG.TECH · Sacar las ofertas de fin de año (usar el 15/12)
-- Pegar TODO este archivo en Supabase → SQL Editor → New query → Run.
-- Devuelve cada juego a su precio de siempre y lo saca de la sección Ofertas.
-- =====================================================================

update public.products p
set price = v.old, old_price = null, sections = array_remove(p.sections, 'black-friday')
from (values
  (1598, 62857),  -- Alien: Isolation - THE COLLECTION PS4
  (1710, 32069),  -- Battlefield 4 Premium Edition PS4
  (2110, 39286),  -- Battlefield V Definitive Edition PS4
  (1903, 32069),  -- Battlefield 1 Revolution PS4
  (1440, 55000),  -- Borderlands 3 Next Level Bundle PS4
  (1637, 47576),  -- Call of Duty: Advanced Warfare Gold Edition PS4
  (1993, 47576),  -- Call of Duty: Black Ops 4 PS4
  (1824, 47576),  -- Call of Duty: Black Ops Cold War PS4
  (2214, 61291),  -- Call of Duty: Black Ops Cold War PS5 ESPAÑOL LATINO
  (1853, 47575),  -- Call of Duty: Ghosts Gold Edition PS4
  (1501, 47576),  -- Call of Duty: Infinite Warfare PS4
  (2090, 19285),  -- Call of Duty: Modern Warfare 2 Campaign Remastered PS4
  (1839, 92353),  -- Call of Duty: Modern Warfare ESPAÑOL LATINO PS4
  (1576, 61111),  -- Call of Duty: Modern Warfare III ESPAÑOL LATINO PS4
  (1673, 31176),  -- Call of Duty: Modern Warfare Remastered PS4
  (1527, 47500),  -- Call of Duty: Vanguard PS4 ESPAÑOL ESPAÑA
  (1961, 47500),  -- Call of Duty: Vanguard PS4 ESPAÑOL LATINO
  (2215, 53125),  -- Call of Duty: Vanguard PS5 ESPAÑOL ESPAÑA
  (2216, 53409),  -- Call of Duty: Vanguard PS5 ESPAÑOL LATINO
  (1419, 170000),  -- Crash Bandicoot - Crashiversary Bundle PS4
  (1684, 125000),  -- Crash Bandicoot - Quadrilogy Bundle PS4
  (1628, 77500),  -- Crash + Spyro Triple Play Bundle PS4
  (2225, 48056),  -- Cronos: The New Dawn PS5
  (1875, 40976),  -- Cuphead & The Delicious Last Course PS4
  (2146, 19655),  -- Dakar 18 PS4
  (1761, 79566),  -- Dead Island - Series Bundle PS4
  (2049, 55625),  -- Dead Island 2 PS4
  (2108, 64706),  -- Devil May Cry 5 + Vergil PS4
  (2237, 32353),  -- Devil May Cry 5 Special Edition PS5
  (1482, 48333),  -- Diablo III: Eternal Collection PS4
  (1683, 49286),  -- Diablo II + III (Prime Evil Collection) PS4
  (1563, 44857),  -- DiRT Rally 2.0 PS4
  (2035, 15946),  -- DOOM (2016) PS4
  (1510, 62963),  -- DOOM Eternal Deluxe Edition PS4
  (2169, 168125),  -- DRAGON BALL FighterZ - Legendary Edition PS4
  (2156, 30455),  -- Dragon Ball Xenoverse PS4
  (1652, 78571),  -- Dragon Ball Xenoverse 1 and 2 Bundle PS4
  (2024, 79464),  -- DRAGON BALL Z: KAKAROT - MASTER EDITION PS4
  (1618, 20303),  -- Dying Light - Essentials Edition PS4
  (1444, 55246),  -- EA SPORTS FC 27 Edición Estándar PS4
  (1585, 31923),  -- Fallout 4: Game of the Year Edition SUBTITULADO PS4
  (1632, 38857),  -- FAR CRY 4 + FAR CRY PRIMAL BUNDLE PS4
  (2001, 132963),  -- FAR CRY ANTHOLOGY BUNDLE PS4
  (2270, 64286),  -- Forza Horizon 5 Deluxe Edition PS5
  (1709, 32203),  -- Grand Theft Auto V PS4
  (2284, 32203),  -- Grand Theft Auto V PS5
  (2178, 30400),  -- HITMAN World of Assassination Part One PS4
  (2047, 24000),  -- Hogwarts Legacy: Digital Deluxe Edition PS4
  (1545, 58462),  -- Injustice 2 - Legendary Edition PS4
  (2045, 15952),  -- Just Cause 3 PS4
  (2164, 48095),  -- Just Cause 4 - Gold Edition PS4
  (1745, 31667),  -- Just Cause 4: Reloaded PS4
  (1579, 47500),  -- LEGO DC Super-Villains PS4
  (2128, 15952),  -- LEGO Marvel Super Heroes 2 PS4
  (1722, 15952),  -- LEGO Marvel Super Heroes PS4
  (2017, 39412),  -- LEGO NINJAGO La Película: Video Game PS4
  (1515, 23750),  -- LEGO Star Wars: The Force Awakens Deluxe Edition PS4
  (1567, 64783),  -- LEGO Star Wars: The Skywalker Saga Deluxe Edition PS4
  (1517, 47500),  -- LEGO The Incredibles PS4
  (1550, 25625),  -- Life is Strange 2 - Temporada completa PS4
  (1785, 46364),  -- Mafia: Trilogy PS4
  (1667, 15952),  -- Middle-earth: Shadow of Mordor-GOTY Edition PS4
  (1532, 47500),  -- Middle-earth: Shadow of War Definitive Edition PS4
  (2016, 78571),  -- Mortal Kombat 11 Ultimate + Injustice 2 Legendary Edition Bundle PS4
  (2053, 47500),  -- Mortal Kombat 11 Ultimate ESPAÑOL LATINO PS4
  (1562, 45556),  -- Mortal Kombat 11 Ultimate SUBTITULADO PS4
  (2133, 74723),  -- Mortal Kombat: Legacy Kollection PS4
  (2342, 56053),  -- Mortal Kombat 1: Definitive Edition PS5
  (1410, 27391),  -- MotoGP 22 PS4
  (1988, 91663),  -- MotoGP 25 PS4
  (2346, 91667),  -- MotoGP 25 PS5
  (2032, 19778),  -- Need for Speed Deluxe Edition PS4
  (1744, 47500),  -- Need for Speed Heat PS4
  (2140, 15833),  -- Need for Speed Payback PS4
  (2354, 62000),  -- Need for Speed Unbound Palace Edition PS5
  (2109, 46875),  -- NieR Replicant PS4
  (1418, 54286),  -- ONE PIECE World Seeker PS4
  (1561, 35484),  -- ONE PIECE: PIRATE WARRIORS 4 PS4
  (2098, 98780),  -- ONE PIECE: PIRATE WARRIORS 4 Legendary Edition PS4
  (2010, 52917),  -- Overcooked! 2 - Gourmet Edition PS4
  (1916, 27662),  -- PAC-MAN WORLD 2 Re-PAC PS4
  (2363, 48158),  -- Persona 5 Royal PS5
  (1884, 36071),  -- Plants vs. Zombies: Battle for Neighborville PS4
  (1593, 19000),  -- Plants vs. Zombies Garden Warfare PS4
  (1556, 24048),  -- Prince of Persia The Lost Crown PS4
  (1959, 80000),  -- Red Dead Redemption & Red Dead Redemption 2 Bundle PS4
  (1621, 79167),  -- Red Dead Redemption 2: Ultimate Edition PS4
  (1708, 44667),  -- Rugby 22 PS4
  (2389, 44667),  -- Rugby 22 PS5
  (1575, 63333),  -- Sniper Elite 4 PS4
  (1446, 80000),  -- Sniper Elite 5 Deluxe Edition PS4
  (1600, 72084),  -- Sonic Racing: CrossWorlds Digital Deluxe Edition PS4
  (1619, 48409),  -- SONIC X SHADOW GENERATIONS Digital Deluxe Edition PS4
  (1686, 47143),  -- South Park: The Video Game Collection PS4
  (1597, 44857),  -- South Park: The Fractured but Whole Gold Edition PS4
  (1471, 44000),  -- STAR WARS Jedi: Fallen Order Deluxe Edition PS4
  (2404, 81034),  -- STAR WARS Jedi: Survivor Deluxe Edition PS5
  (1649, 36364),  -- STAR WARS Battlefront II PS4
  (1505, 19474),  -- STAR WARS Battlefront Ultimate Edition PS4
  (2089, 30556),  -- Stranded Deep PS4
  (2044, 32203),  -- Street Fighter 6 PS4
  (1519, 19143),  -- The Evil Within PS4
  (1407, 39286),  -- Tomb Raider: Definitive Survivor Trilogy PS4
  (1934, 40400),  -- Watch Dogs 2 - Deluxe Edition PS4
  (1962, 27391),  -- WATCH_DOGS COMPLETE EDITION PS4
  (1800, 91667),  -- WRC 10 - Deluxe Edition PS4
  (2451, 80000)   -- WWE 2K26 Standard Edition PS5
) as v(id, old)
where p.id = v.id;

-- Los 19 que se agregaron con la oferta quedan en la tienda a su precio base
update public.products p
set price = v.old, old_price = null, sections = array_remove(p.sections, 'black-friday')
from (values
  ('Demon Slayer -Kimetsu no Yaiba - The Hinokami Chronicles 2 Ultimate Edition PS4', 'PS4', 57353),
  ('DRAGON QUEST VII Reimagined PS5', 'PS5', 52703),
  ('Maneater Apex Edition PS4', 'PS4', 45000),
  ('Mass Effect: Andromeda – Deluxe Recruit Edition PS4', 'PS4', 36538),
  ('MXGP 2020 - The Official Motocross Videogame PS4', 'PS4', 26842),
  ('MXGP 2020 - The Official Motocross Videogame PS5', 'PS5', 26842),
  ('MXGP 26 - The Official Game PS5', 'PS5', 52821),
  ('RIDE 5 - Special Edition PS5', 'PS5', 70833),
  ('Sniper Ghost Warrior Contracts 2 - Deluxe Arsenal Edition PS4', 'PS4', 43125),
  ('Sniper Ghost Warrior Contracts 2 Complete Edition PS4', 'PS4', 51333),
  ('Sniper Ghost Warrior Contracts Full Arsenal Edition PS4', 'PS4', 43125),
  ('Tennis World Tour 2 - Complete Edition PS5', 'PS5', 36538),
  ('Undisputed - Championship Edition PS5', 'PS5', 70556),
  ('DRAGON BALL: Sparking! ZERO - Edición Super Limit-Breaking NEO PS5', 'PS5', 71053),
  ('Hitman HD Enhanced Collection PS4', 'PS4', 54000),
  ('MLB The Show 26 PS5', 'PS5', 44565),
  ('Watch Dogs 1 + Watch Dogs 2 Gold Editions Bundle PS4', 'PS4', 77895),
  ('Watch Dogs 1 + Watch Dogs 2 Standard Editions Bundle PS4', 'PS4', 54000),
  ('WWE 2K26 Monday Night War Edition PS5', 'PS5', 130682)
) as v(name, plat, old)
where p.name = v.name and p.plat = v.plat;

-- El título de las ofertas del inicio vuelve a "OFERTAS ACTIVAS"
update public.settings set data = data - 'bf_end' - 'bf_eyebrow' where id = 1;
