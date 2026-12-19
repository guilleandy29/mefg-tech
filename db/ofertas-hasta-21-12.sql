-- =====================================================================
-- MEFG.TECH · Ofertas destacadas hasta el 21/12/26: 215 ofertas de PS4 y PS5
-- Pegar TODO este archivo en Supabase → SQL Editor → New query → Run.
-- 1) Se agregan al catálogo los 81 juegos que no estaban (portada en img/juegos). Quedan en la
--    tienda después de las ofertas, con el precio base de Lion.
-- 2) Se sacan las ofertas anteriores (las de hasta el 14/12): cada juego vuelve a su precio de siempre.
-- 3) 141 juegos que ya estaban y los 81 nuevos pasan al precio de oferta (primaria) y su
--    precio de siempre queda tachado. La secundaria no se toca.
-- 4) Cuenta regresiva de la sección Ofertas hasta el 21/12 a las 23:59.
-- Se puede volver a ejecutar. El 22/12 se sacan con db/ofertas-hasta-21-12-borrar.sql
-- =====================================================================

drop table if exists ofertas_nuevas;
create temp table ofertas_nuevas (name text, plat text, price integer, old integer, img text);
insert into ofertas_nuevas values
  ('Assassin''s Creed Chronicles Trilogy PS4', 'PS4', 3600, 24000, 'img/juegos/ps4/assassins-creed-chronicles-trilogy.webp'),
  ('Assassin''s Creed Valhalla + Immortals Fenyx Rising Bundle PS4', 'PS4', 22600, 80714, 'img/juegos/ps4/assassins-creed-valhalla-immortals-fenyx-rising-bundle.webp'),
  ('Assassin''s Creed Valhalla + Watch Dogs: Legion Bundle PS4', 'PS4', 22200, 100909, 'img/juegos/ps4/assassins-creed-valhalla-watch-dogs-legion-bundle.webp'),
  ('ASTRO BOT Digital Deluxe Edition PS5', 'PS5', 46700, 61447, 'img/juegos/ps5/astro-bot-digital-deluxe-edition.webp'),
  ('ASTRO BOT Rescue Mission PS4', 'PS4', 11000, 18966, 'img/juegos/ps4/astro-bot-rescue-mission.webp'),
  ('BioShock 2: Legacy Edition PS4', 'PS4', 5900, 19032, 'img/juegos/ps4/bioshock-2-legacy-edition.webp'),
  ('BioShock Infinite: Legacy Edition PS4', 'PS4', 8400, 19091, 'img/juegos/ps4/bioshock-infinite-legacy-edition.webp'),
  ('BioShock: Legacy Edition PS4', 'PS4', 8400, 19091, 'img/juegos/ps4/bioshock-legacy-edition.webp'),
  ('DEATH STRANDING 2: ON THE BEACH Digital Deluxe Edition PS5', 'PS5', 46700, 70758, 'img/juegos/ps5/death-stranding-2-on-the-beach-digital-deluxe-edition.webp'),
  ('DEATH STRANDING Digital Deluxe Edition PS4', 'PS4', 22600, 44314, 'img/juegos/ps4/death-stranding-digital-deluxe-edition.webp'),
  ('Deus Ex: The Conspiracy PS4', 'PS4', 10900, 14932, 'img/juegos/ps4/deus-ex-the-conspiracy.webp'),
  ('Deus Ex: The Conspiracy PS5', 'PS5', 10900, 14932, 'img/juegos/ps5/deus-ex-the-conspiracy.webp'),
  ('Devil May Cry 5 Deluxe + Vergil PS4', 'PS4', 11000, 35484, 'img/juegos/ps4/devil-may-cry-5-deluxe-vergil.webp'),
  ('DRAGON QUEST BUILDERS 2 Digital Deluxe Edition PS4', 'PS4', 24700, 44107, 'img/juegos/ps4/dragon-quest-builders-2-digital-deluxe-edition.webp'),
  ('DRAGON QUEST III HD-2D Remake PS5', 'PS5', 29000, 52727, 'img/juegos/ps5/dragon-quest-iii-hd-2d-remake.webp'),
  ('Dragon''s Dogma 2: Dark Arisen PS5', 'PS5', 38000, 44706, 'img/juegos/ps5/dragons-dogma-2-dark-arisen.webp'),
  ('Dragon''s Dogma: Dark Arisen PS4', 'PS4', 6800, 27200, 'img/juegos/ps4/dragons-dogma-dark-arisen.webp'),
  ('Far Cry New Dawn Complete Edition PS4', 'PS4', 15700, 92353, 'img/juegos/ps4/far-cry-new-dawn-complete-edition.webp'),
  ('Far Cry New Dawn Ultimate Edition PS4', 'PS4', 19600, 115294, 'img/juegos/ps4/far-cry-new-dawn-ultimate-edition.webp'),
  ('FINAL FANTASY TACTICS - The Ivalice Chronicles PS4', 'PS4', 29000, 44615, 'img/juegos/ps4/final-fantasy-tactics-the-ivalice-chronicles.webp'),
  ('FINAL FANTASY TACTICS - The Ivalice Chronicles PS5', 'PS5', 29000, 44615, 'img/juegos/ps5/final-fantasy-tactics-the-ivalice-chronicles.webp'),
  ('FINAL FANTASY VII PS4', 'PS4', 7900, 15800, 'img/juegos/ps4/final-fantasy-vii.webp'),
  ('FINAL FANTASY VIII Remastered PS4', 'PS4', 9300, 18980, 'img/juegos/ps4/final-fantasy-viii-remastered.webp'),
  ('Final Fantasy XII The Zodiac Age PS4', 'PS4', 15700, 44857, 'img/juegos/ps4/final-fantasy-xii-the-zodiac-age.webp'),
  ('FOR HONOR – Ultimate Edition PS4', 'PS4', 14500, 80556, 'img/juegos/ps4/for-honor-ultimate-edition.webp'),
  ('Forspoken Digital Deluxe Edition PS5', 'PS5', 10800, 83077, 'img/juegos/ps5/forspoken-digital-deluxe-edition.webp'),
  ('HELLDIVERS 2 Super Citizen Edition PS5', 'PS5', 42700, 52716, 'img/juegos/ps5/helldivers-2-super-citizen-edition.webp'),
  ('HELLDIVERS SUPER-EARTH ULTIMATE EDITION PS4', 'PS4', 16600, 36087, 'img/juegos/ps4/helldivers-super-earth-ultimate-edition.webp'),
  ('Hello Neighbor 2 Deluxe Edition PS4', 'PS4', 15700, 52333, 'img/juegos/ps4/hello-neighbor-2-deluxe-edition.webp'),
  ('Hello Neighbor 2 Deluxe Edition PS5', 'PS5', 15700, 52333, 'img/juegos/ps5/hello-neighbor-2-deluxe-edition.webp'),
  ('Hello Neighbor Bundle PS4', 'PS4', 13600, 43871, 'img/juegos/ps4/hello-neighbor-bundle.webp'),
  ('Hello Neighbor Hide and Seek PS4', 'PS4', 8900, 27813, 'img/juegos/ps4/hello-neighbor-hide-and-seek.webp'),
  ('Hello Neighbor: Search and Rescue PS4', 'PS4', 8900, 27813, 'img/juegos/ps4/hello-neighbor-search-and-rescue.webp'),
  ('Hello Neighbor: Search and Rescue PS5', 'PS5', 8900, 27813, 'img/juegos/ps5/hello-neighbor-search-and-rescue.webp'),
  ('Immortals Fenyx Rising PS4', 'PS4', 8000, 53333, 'img/juegos/ps4/immortals-fenyx-rising.webp'),
  ('inFAMOUS First Light PS4', 'PS4', 8900, 15085, 'img/juegos/ps4/infamous-first-light.webp'),
  ('Infinity Strash: DRAGON QUEST The Adventure of Dai PS4', 'PS4', 23900, 53111, 'img/juegos/ps4/infinity-strash-dragon-quest-the-adventure-of-dai.webp'),
  ('LIKE A DRAGON Series Starter Pack PS4', 'PS4', 31200, 70909, 'img/juegos/ps4/like-a-dragon-series-starter-pack.webp'),
  ('Like a Dragon: Infinite Wealth Ultimate Edition PS4', 'PS4', 22200, 100909, 'img/juegos/ps4/like-a-dragon-infinite-wealth-ultimate-edition.webp'),
  ('Like a Dragon: Pirate Yakuza in Hawaii Deluxe Edition PS4', 'PS4', 18900, 67500, 'img/juegos/ps4/like-a-dragon-pirate-yakuza-in-hawaii-deluxe-edition.webp'),
  ('Monster Energy Supercross - The Official Videogame 2 PS4', 'PS4', 4200, 19091, 'img/juegos/ps4/monster-energy-supercross-the-official-videogame-2.webp'),
  ('Monster Energy Supercross 2 - Special Edition PS4', 'PS4', 5900, 36875, 'img/juegos/ps4/monster-energy-supercross-2-special-edition.webp'),
  ('Monster Hunter Stories 3: Twisted Reflection Deluxe Edition PS5', 'PS5', 46600, 80345, 'img/juegos/ps5/monster-hunter-stories-3-twisted-reflection-deluxe-edition.webp'),
  ('Monster Hunter Wilds Gold Edition PS5', 'PS5', 56000, 70886, 'img/juegos/ps5/monster-hunter-wilds-gold-edition.webp'),
  ('MotoGP 20 PS4', 'PS4', 5000, 19231, 'img/juegos/ps4/motogp-20.webp'),
  ('MXGP PRO PS4', 'PS4', 4200, 19091, 'img/juegos/ps4/mxgp-pro.webp'),
  ('MXGP2 - The Official Motocross Videogame PS4', 'PS4', 3800, 15200, 'img/juegos/ps4/mxgp2-the-official-motocross-videogame.webp'),
  ('NARUTO SHIPPUDEN: Ultimate Ninja STORM 2 PS4', 'PS4', 9300, 18980, 'img/juegos/ps4/naruto-shippuden-ultimate-ninja-storm-2.webp'),
  ('NARUTO SHIPPUDEN: Ultimate Ninja STORM 3 Full Burst PS4', 'PS4', 9300, 18980, 'img/juegos/ps4/naruto-shippuden-ultimate-ninja-storm-3-full-burst.webp'),
  ('NASCAR 25 Gold Edition PS5', 'PS5', 24700, 44107, 'img/juegos/ps5/nascar-25-gold-edition.webp'),
  ('Okami + Kunitsu-Gami Bundle PS4', 'PS4', 33700, 44342, 'img/juegos/ps4/okami-kunitsu-gami-bundle.webp'),
  ('Onimusha: Way of the Sword PS5', 'PS5', 52600, 61163, 'img/juegos/ps5/onimusha-way-of-the-sword.webp'),
  ('Onimusha: WotS - Deluxe Edition PS5', 'PS5', 59900, 71310, 'img/juegos/ps5/onimusha-wots-deluxe-edition.webp'),
  ('Onimusha: WotS - Premium Deluxe Edition PS5', 'PS5', 68200, 80235, 'img/juegos/ps5/onimusha-wots-premium-deluxe-edition.webp'),
  ('Overcooked Holiday Bundle PS4', 'PS4', 6700, 19143, 'img/juegos/ps4/overcooked-holiday-bundle.webp'),
  ('Persona 3 Portable & Persona 4 Golden Bundle PS4', 'PS4', 19800, 35357, 'img/juegos/ps4/persona-3-portable-persona-4-golden-bundle.webp'),
  ('Persona 5 Tactica PS4', 'PS4', 18300, 52286, 'img/juegos/ps4/persona-5-tactica.webp'),
  ('RAGE 2: Deluxe Edition PS4', 'PS4', 13200, 52800, 'img/juegos/ps4/rage-2-deluxe-edition.webp'),
  ('Rise of the Ronin Digital Deluxe Edition PS5', 'PS5', 49900, 71286, 'img/juegos/ps5/rise-of-the-ronin-digital-deluxe-edition.webp'),
  ('Saints Row Gold Edition PS4', 'PS4', 7600, 36190, 'img/juegos/ps4/saints-row-gold-edition.webp'),
  ('Saints Row: Gat Out of Hell PS4', 'PS4', 4400, 15172, 'img/juegos/ps4/saints-row-gat-out-of-hell.webp'),
  ('Saints Row: The Third Remastered PS5', 'PS5', 5000, 35714, 'img/juegos/ps5/saints-row-the-third-remastered.webp'),
  ('SAMURAI SHODOWN V SPECIAL PS4', 'PS4', 4400, 15172, 'img/juegos/ps4/samurai-shodown-v-special.webp'),
  ('Scott Pilgrim EX PS4', 'PS4', 23200, 26667, 'img/juegos/ps4/scott-pilgrim-ex.webp'),
  ('Scott Pilgrim EX PS5', 'PS5', 23200, 26667, 'img/juegos/ps5/scott-pilgrim-ex.webp'),
  ('Sniper Ghost Warrior Contracts PS4', 'PS4', 5900, 36875, 'img/juegos/ps4/sniper-ghost-warrior-contracts.webp'),
  ('Star Wars Outlaws Deluxe Edition PS5', 'PS5', 18300, 79565, 'img/juegos/ps5/star-wars-outlaws-deluxe-edition.webp'),
  ('Star Wars Outlaws Gold Edition PS5', 'PS5', 22200, 100909, 'img/juegos/ps5/star-wars-outlaws-gold-edition.webp'),
  ('STRANGER OF PARADISE FINAL FANTASY ORIGIN Digital Deluxe Edition PS4', 'PS4', 18300, 52286, 'img/juegos/ps4/stranger-of-paradise-final-fantasy-origin-digital-deluxe-edition.webp'),
  ('Street Fighter 6 Years 1-2 Fighters Edition PS4', 'PS4', 37100, 53000, 'img/juegos/ps4/street-fighter-6-years-1-2-fighters-edition.webp'),
  ('The Dark Pictures Anthology: Little Hope PS4', 'PS4', 11000, 18966, 'img/juegos/ps4/the-dark-pictures-anthology-little-hope.webp'),
  ('The Last of Us Complete PS5', 'PS5', 56000, 90323, 'img/juegos/ps5/the-last-of-us-complete.webp'),
  ('The Last of Us Part II PS4', 'PS4', 22200, 35806, 'img/juegos/ps4/the-last-of-us-part-ii.webp'),
  ('The Texas Chain Saw Massacre - Content Pass Edition PS4', 'PS4', 14300, 24655, 'img/juegos/ps4/the-texas-chain-saw-massacre-content-pass-edition.webp'),
  ('The Texas Chain Saw Massacre - Family Edition PS4', 'PS4', 15700, 27544, 'img/juegos/ps4/the-texas-chain-saw-massacre-family-edition.webp'),
  ('The Texas Chain Saw Massacre - Friends and Family Edition PS4', 'PS4', 24700, 44107, 'img/juegos/ps4/the-texas-chain-saw-massacre-friends-and-family-edition.webp'),
  ('The Texas Chain Saw Massacre - Friends Edition PS4', 'PS4', 17900, 31964, 'img/juegos/ps4/the-texas-chain-saw-massacre-friends-edition.webp'),
  ('The Texas Chain Saw Massacre - Robbing Graves Edition PS4', 'PS4', 15700, 27544, 'img/juegos/ps4/the-texas-chain-saw-massacre-robbing-graves-edition.webp'),
  ('Tom Clancy''s Ghost Recon Breakpoint Gold Edition PS4', 'PS4', 7600, 95000, 'img/juegos/ps4/tom-clancys-ghost-recon-breakpoint-gold-edition.webp'),
  ('Tomb Raider: Anniversary PS4', 'PS4', 6700, 19143, 'img/juegos/ps4/tomb-raider-anniversary.webp'),
  ('Tomb Raider: Legend PS4', 'PS4', 6700, 19143, 'img/juegos/ps4/tomb-raider-legend.webp');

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
  (1598, 11000, 62857),  -- Alien: Isolation - THE COLLECTION PS4
  (1483, 18300, 55952),  -- Assassin's Creed Mirage Deluxe Edition PS4
  (1919, 31200, 164211),  -- Assassin's Creed Mythology pack PS4
  (1891, 11900, 59502),  -- Assassin's Creed Origins - DELUXE EDITION PS4
  (1434, 20000, 73077),  -- Assassin's Creed Valhalla Deluxe PS4
  (2175, 24700, 80882),  -- Assassin's Creed Valhalla Ragnarök Edition PS4
  (2200, 20000, 31977),  -- Avatar: Frontiers of Pandora - Edición Desde las Cenizas PS5
  (1965, 8900, 23571),  -- Ben 10 PS4
  (1615, 17900, 38085),  -- Bloodborne: Game of the Year Edition PS4
  (2225, 29000, 48056),  -- Cronos: The New Dawn PS5
  (1875, 19100, 40976),  -- Cuphead & The Delicious Last Course PS4
  (2146, 5700, 19655),  -- Dakar 18 PS4
  (1761, 10100, 79566),  -- Dead Island - Series Bundle PS4
  (2049, 6700, 55625),  -- Dead Island 2 PS4
  (1986, 6700, 15952),  -- Dead Rising 2 Off The Record PS4
  (1892, 6700, 15952),  -- DEAD RISING 2 PS4
  (2229, 20000, 39831),  -- Dead Rising Deluxe Remaster PS5
  (2463, 37100, 57353),  -- Demon Slayer -Kimetsu no Yaiba - The Hinokami Chronicles 2 Ultimate Edition PS4
  (1971, 31600, 71053),  -- Demon Slayer: Kimetsu no Yaiba – The Hinokami Chronicles Ultimate Edition PS4
  (2148, 11000, 30556),  -- Detroit: Become Human PS4
  (1406, 8200, 35652),  -- Deus Ex: Mankind Divided - Edición digital de lujo PS4
  (2108, 8900, 64706),  -- Devil May Cry 5 + Vergil PS4
  (2237, 11000, 32353),  -- Devil May Cry 5 Special Edition PS5
  (1954, 16600, 63847),  -- DIRT 5 Year One Edition PS4
  (1563, 15700, 44857),  -- DiRT Rally 2.0 PS4
  (2035, 5900, 15946),  -- DOOM (2016) PS4
  (1911, 6700, 15952),  -- Dragon Age: Inquisition Deluxe Edition PS4
  (2169, 26900, 168125),  -- DRAGON BALL FighterZ - Legendary Edition PS4
  (2457, 37100, 52703),  -- DRAGON QUEST VII Reimagined PS5
  (1639, 20000, 32203),  -- DRAGON QUEST XI S: Ecos de un pasado perdido - Edición definitiva PS4
  (2247, 29000, 61112),  -- Dragon's Dogma 2 PS5
  (1494, 47000, 80000),  -- EA SPORTS FC 27 Ultimate Edition PS4
  (2253, 47000, 80000),  -- EA SPORTS FC 27 Ultimate Edition PS5
  (1632, 13600, 38857),  -- FAR CRY 4 + FAR CRY PRIMAL BUNDLE PS4
  (2001, 35900, 132963),  -- FAR CRY ANTHOLOGY BUNDLE PS4
  (2262, 29000, 40000),  -- FATAL FRAME II: Crimson Butterfly REMAKE PS5
  (2096, 23900, 31977),  -- FATAL FRAME: Maiden of Black Water PS4
  (1503, 29000, 39855),  -- FATAL FRAME: Mask of the Lunar Eclipse PS4
  (1715, 7600, 15833),  -- FINAL FANTASY TYPE-0 HD PS4
  (2264, 8900, 56071),  -- FINAL FANTASY VII REBIRTH PS5
  (1513, 11900, 28113),  -- FINAL FANTASY XV ROYAL EDITION PS4
  (1497, 10100, 88337),  -- Ghost of Tsushima VERSIÓN DEL DIRECTOR PS4 ESPAÑOL ESPAÑA
  (1571, 10100, 90478),  -- Ghost of Tsushima VERSIÓN DEL DIRECTOR PS4 ESPAÑOL LATINO
  (2274, 12900, 110833),  -- Ghost of Tsushima VERSIÓN DEL DIRECTOR PS5 ESPAÑOL ESPAÑA
  (2275, 12900, 105769),  -- Ghost of Tsushima VERSIÓN DEL DIRECTOR PS5 ESPAÑOL LATINO
  (1541, 20800, 47500),  -- Gran Turismo 7 PS4
  (2283, 28500, 56122),  -- Gran Turismo 7 PS5
  (1672, 7800, 20000),  -- Green Hell PS4
  (1827, 11000, 32353),  -- Hello Neighbor 2 PS4
  (2127, 8900, 24054),  -- Hello Neighbor PS4
  (2455, 13200, 54000),  -- Hitman HD Enhanced Collection PS4
  (2045, 6700, 15952),  -- Just Cause 3 PS4
  (2164, 10100, 48095),  -- Just Cause 4 - Gold Edition PS4
  (1745, 7600, 31667),  -- Just Cause 4: Reloaded PS4
  (1517, 7600, 47500),  -- LEGO The Incredibles PS4
  (1550, 7900, 25625),  -- Life is Strange 2 - Temporada completa PS4
  (2081, 12300, 43235),  -- Like a Dragon Gaiden: The Man Who Erased His Name Deluxe Edition PS4
  (1675, 13200, 47143),  -- Like a Dragon: Ishin! PS4
  (1463, 6700, 27812),  -- Little Nightmares Enhanced Edition Complete Edition PS4
  (2318, 11000, 32353),  -- Lords of the Fallen Deluxe Edition PS5
  (1469, 6900, 56667),  -- Lost Judgment Digital Deluxe Edition PS4
  (2454, 11000, 45000),  -- Maneater Apex Edition PS4
  (2328, 38000, 64286),  -- Marvel’s Spider-Man 2 Digital Deluxe Edition PS5 ESPAÑOL LATINO
  (2465, 9300, 36538),  -- Mass Effect: Andromeda – Deluxe Recruit Edition PS4
  (2471, 20000, 44565),  -- MLB The Show 26 PS5
  (1968, 5900, 36875),  -- Monster Energy Supercross - The Official Videogame 5 PS4
  (1979, 6700, 74450),  -- Monster Energy Supercross - The Official Videogame 6 PS4
  (1486, 7600, 54285),  -- Monster Energy Supercross 5 - Special Edition PS4
  (1877, 10700, 47826),  -- Monster Hunter Rise + Sunbreak PS4
  (1580, 9300, 32069),  -- Monster Hunter Rise PS4
  (2099, 36700, 60959),  -- Monster Hunter Stories 3: Twisted Reflection PS4
  (2340, 29000, 56122),  -- Monster Hunter Wilds PS5
  (2012, 11000, 32353),  -- Monster Hunter World: Iceborne Master Edition PS4
  (2085, 9300, 16034),  -- MONSTER HUNTER: WORLD PS4
  (2133, 20000, 74723),  -- Mortal Kombat: Legacy Kollection PS4
  (1410, 6300, 27391),  -- MotoGP 22 PS4
  (1692, 9300, 47576),  -- NARUTO SHIPPUDEN: Ultimate Ninja STORM 4 PS4
  (2352, 20000, 39855),  -- NASCAR 25 PS5
  (2032, 8900, 19778),  -- Need for Speed Deluxe Edition PS4
  (1744, 7600, 47500),  -- Need for Speed Heat PS4
  (2140, 7600, 15833),  -- Need for Speed Payback PS4
  (1902, 7600, 24103),  -- Need for Speed Rivals: Complete Edition PS4
  (2109, 7500, 46875),  -- NieR Replicant PS4
  (1844, 22600, 76000),  -- Nioh - The Complete Edition PS4
  (1992, 11000, 15942),  -- OKAMI HD PS4
  (2041, 13100, 28286),  -- Overcooked! + Overcooked! 2 PS4
  (2010, 16100, 52917),  -- Overcooked! 2 - Gourmet Edition PS4
  (2363, 18300, 48158),  -- Persona 5 Royal PS5
  (1593, 7600, 19000),  -- Plants vs. Zombies Garden Warfare PS4
  (1884, 9300, 36071),  -- Plants vs. Zombies: Battle for Neighborville PS4
  (2371, 37700, 52976),  -- PRAGMATA PS5
  (1556, 13200, 24048),  -- Prince of Persia The Lost Crown PS4
  (2374, 13900, 119167),  -- Ratchet & Clank: Rift Apart Digital Deluxe Edition PS5
  (1666, 9300, 32069),  -- Resident Evil 2 Remake PS4
  (1950, 9300, 32069),  -- Resident Evil 3 Remake PS4
  (1560, 11000, 32353),  -- Resident Evil 4 Remake PS4
  (1412, 9300, 16034),  -- Resident Evil 7 biohazard PS4
  (1752, 19800, 63462),  -- Resident Evil 7 Gold Edition & Village Gold Edition PS4
  (1734, 28500, 72368),  -- Resident Evil Remake Trilogy PS4
  (2379, 37900, 55625),  -- Resident Evil Requiem PS5
  (2052, 11000, 32353),  -- Resident Evil Village PS4
  (2380, 13900, 65000),  -- Returnal Digital Deluxe Edition PS5
  (2462, 16600, 70833),  -- RIDE 5 - Special Edition PS5
  (2384, 11000, 91667),  -- RIDE 5 PS5
  (1808, 28500, 61111),  -- Sackboy: A Big Adventure Digital Deluxe Edition PS4
  (1928, 5000, 19231),  -- Saints Row IV Re-Elected PS4
  (1883, 5000, 35000),  -- Saints Row: The Third Remastered PS4
  (1441, 10100, 53158),  -- SAMURAI SHODOWN PS4
  (1638, 6700, 14889),  -- Scott Pilgrim vs. The World: The Game – Complete Edition PS4
  (1789, 11000, 30556),  -- SHADOW OF THE COLOSSUS PS4
  (1575, 7600, 63333),  -- Sniper Elite 4 PS4
  (2461, 6700, 43125),  -- Sniper Ghost Warrior Contracts 2 - Deluxe Arsenal Edition PS4
  (2468, 7600, 51333),  -- Sniper Ghost Warrior Contracts 2 Complete Edition PS4
  (2458, 6700, 43125),  -- Sniper Ghost Warrior Contracts Full Arsenal Edition PS4
  (1600, 29000, 72084),  -- Sonic Racing: CrossWorlds Digital Deluxe Edition PS4
  (1512, 21300, 60857),  -- SONIC SUPERSTARS - Deluxe LEGO PS4
  (1619, 15700, 48409),  -- SONIC X SHADOW GENERATIONS Digital Deluxe Edition PS4
  (1597, 15700, 44857),  -- South Park: The Fractured but Whole Gold Edition PS4
  (1686, 13200, 47143),  -- South Park: The Video Game Collection PS4
  (2089, 9300, 30556),  -- Stranded Deep PS4
  (2044, 20000, 32203),  -- Street Fighter 6 PS4
  (1519, 6700, 19143),  -- The Evil Within PS4
  (2138, 4400, 15172),  -- THE KING OF FIGHTERS '98 ULTIMATE MATCH PS4
  (1973, 11000, 35484),  -- THE KING OF FIGHTERS XV Deluxe Edition PS4
  (1724, 11000, 30556),  -- The Last Guardian PS4
  (1736, 5700, 63333),  -- The Texas Chain Saw Massacre PS4
  (2129, 6700, 19143),  -- Titanfall 2: Standard Edition PS4
  (1810, 6100, 60000),  -- Tom Clancy's Ghost Recon Breakpoint Deluxe Edition ESPAÑOL PS4
  (1391, 7600, 23029),  -- Tom Clancy's The Division PS4
  (1407, 4200, 39286),  -- Tomb Raider: Definitive Survivor Trilogy PS4
  (1416, 7600, 35833),  -- UNCHARTED The Nathan Drake Collection PS4
  (2467, 23900, 70556),  -- Undisputed - Championship Edition PS5
  (1635, 3900, 24118),  -- Unravel Yarny Bundle PS4
  (2439, 29000, 52885),  -- Until Dawn PS5
  (2453, 14500, 77895),  -- Watch Dogs 1 + Watch Dogs 2 Gold Editions Bundle PS4
  (2459, 13200, 54000),  -- Watch Dogs 1 + Watch Dogs 2 Standard Editions Bundle PS4
  (1934, 10100, 40400),  -- Watch Dogs 2 - Deluxe Edition PS4
  (1962, 7600, 27391),  -- WATCH_DOGS COMPLETE EDITION PS4
  (1841, 16800, 38086),  -- Wobbly Life PS4
  (1594, 15700, 76250),  -- Yakuza Kiwami & Yakuza Kiwami 2 Bundle PS4
  (1802, 23900, 52885)  -- Yakuza Kiwami 3 & Dark Ties PS4
) as v(id, price, old)
where p.id = v.id;

-- 3b) Juegos nuevos: precio de oferta y el base de Lion tachado
update public.products p
set old_price = n.old, price = n.price, sections = array_append(p.sections, 'black-friday')
from ofertas_nuevas n
where p.name = n.name and p.plat = n.plat;

-- Mismo nombre que en la lista de ofertas
update public.products set name = 'Bloodborne Complete Edition Bundle PS4' where id = 1615;

-- 4) Cuenta regresiva de la sección Ofertas
update public.settings
set data = coalesce(data, '{}'::jsonb) || jsonb_build_object('bf_end', '2026-12-21T23:59')
where id = 1;

drop table if exists ofertas_nuevas;
