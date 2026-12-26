-- =====================================================================
-- MEFG.TECH · Segunda lista de ofertas hasta el 08/01/27: 339 ofertas de PS4 y PS5
-- Pegar TODO este archivo en Supabase → SQL Editor → New query → Run.
-- Se SUMAN a las que ya están (db/ofertas-hasta-08-01.sql): los juegos que ya están en oferta no se tocan.
-- Cada juego pasa al precio de oferta (primaria) y su precio de siempre queda tachado.
-- Se puede volver a ejecutar. El 09/01 se sacan todas juntas con db/ofertas-hasta-08-01-borrar.sql
-- OJO: si se vuelve a correr ofertas-hasta-08-01.sql, hay que volver a correr este después.
-- =====================================================================

update public.products p
set old_price = v.old, price = v.price, sections = array_append(p.sections, 'black-friday')
from (values
  (2180, 34600, 60702),  -- 007 First Light PS5
  (1646, 9500, 32069),  -- A Plague Tale: Innocence PS4
  (2183, 18700, 48158),  -- A Plague Tale: Requiem PS5
  (1737, 16100, 23333),  -- Absolum PS4
  (2185, 48200, 61556),  -- ACE COMBAT 8: WINGS OF THEVE PS5
  (2186, 26900, 32093),  -- Age of Empires II: Definitive Edition - Standard Edition PS5
  (1613, 7700, 27143),  -- Amnesia: Collection PS4
  (2191, 13500, 27500),  -- Another Crab's Treasure PS5
  (2192, 20500, 60294),  -- ARC Raiders PS5
  (2193, 12800, 66316),  -- ARK: Survival Ascended PS5
  (2194, 29700, 36154),  -- Arma Reforger PS5
  (1413, 29700, 48246),  -- ARMORED CORE VI FIRES OF RUBICON PS4
  (2195, 43900, 52892),  -- Assassin's Creed Black Flag Resynced PS5
  (1958, 11700, 45000),  -- Assassin's Creed III Remastered PS4
  (1529, 27100, 139000),  -- Assassin's Creed Mirage - Master Assassin Edition PS4
  (1855, 16100, 44595),  -- Assassin's Creed Mirage ESPAÑOL PS4
  (1703, 25400, 169333),  -- Assassin's Creed Odyssey - ULTIMATE EDITION ESPAÑOL PS4
  (1472, 13500, 94285),  -- Assassin's Creed Odyssey ESPAÑOL PS4
  (1516, 16100, 44595),  -- Assassin's Creed Syndicate Gold Edition PS4
  (1949, 13500, 216250),  -- Assassin's Creed Valhalla - Complete Edition PS4
  (1552, 9100, 24054),  -- Assetto Corsa PS4
  (1415, 29700, 81034),  -- Atomic Heart - Gold Edition PS4
  (2199, 29700, 47903),  -- Avatar: Frontiers of Pandora - Complete Edition PS5
  (2201, 16100, 23913),  -- Avatar: Frontiers of Pandora PS5
  (1850, 5800, 82857),  -- Back 4 Blood: Ultimate Edition PS4
  (2202, 44300, 56329),  -- Baldur's Gate 3 PS5
  (1601, 9100, 11957),  -- BALL x PIT PS4
  (1732, 7700, 98750),  -- Battlefield 2042 PS4
  (2204, 8600, 97778),  -- Battlefield 2042 PS5
  (1854, 6900, 30435),  -- Battlefield 4 PS4
  (1551, 8000, 23529),  -- Bayonetta PS4
  (2206, 41200, 52658),  -- Beast of Reincarnation PS5
  (2062, 7700, 19000),  -- Bendy and the Dark Revival PS4
  (2207, 7700, 19000),  -- Bendy and the Dark Revival PS5
  (1421, 7700, 19000),  -- Bendy and the Ink Machine PS4
  (1940, 7700, 23750),  -- Blair Witch PS4
  (1595, 11700, 34286),  -- Blasphemous 2 - Mea Culpa Edition PS4
  (2142, 18700, 56122),  -- BLEACH Rebirth of Souls PS4
  (2112, 14800, 24079),  -- Bluey: El Videojuego PS4
  (1754, 13500, 69000),  -- Borderlands 3 Super Deluxe Edition PS4
  (1733, 11700, 39286),  -- Borderlands Legendary Collection PS4
  (1858, 14800, 24167),  -- Bratz: Flaunt Your Fashion PS4
  (1640, 13500, 36170),  -- Bus Simulator 21 Next Stop - Gold Edition PS4
  (2212, 25400, 32045),  -- Bus Simulator 27 PS5
  (1727, 29700, 61875),  -- Call of Duty: Black Ops ESPAÑOL + Pase de temporada PS4
  (1930, 20500, 35965),  -- Call of Duty: Black Ops ESPAÑOL PS4
  (1769, 20500, 35965),  -- Call of Duty: Black Ops II ESPAÑOL LATINO PS4
  (1956, 34600, 91026),  -- Call of Duty: Black Ops III - Zombies Chronicles Deluxe ESPAÑOL PS4
  (2217, 66700, 80000),  -- CAPTAIN TSUBASA 2: WORLD FIGHTERS - Ultimate Edition PS5
  (2218, 39000, 53140),  -- CAPTAIN TSUBASA 2: WORLD FIGHTERS PS5
  (1814, 6700, 18857),  -- CarX Drift Racing Online PS4
  (2038, 9500, 32069),  -- Chivalry 2 PS4
  (2222, 48200, 52967),  -- CONTROL Resonant PS5
  (1663, 6000, 36667),  -- Control Ultimate Edition PS4
  (2224, 54000, 60879),  -- Crimson Desert Enhanced PS5
  (1498, 11700, 20000),  -- Cult of the Lamb PS4
  (1458, 11700, 40740),  -- Dakar Desert Rally - Deluxe Edition PS4
  (1948, 7700, 23750),  -- Dakar Desert Rally PS4
  (1787, 12200, 27727),  -- Darksiders II Deathinitive Edition PS4
  (1470, 9500, 46498),  -- Darksiders III PS4
  (2227, 11700, 23333),  -- Darwin's Paradox! PS5
  (2228, 20500, 39584),  -- Days Gone Remastered PS5
  (1880, 27600, 49286),  -- DayZ PS4
  (2075, 5100, 46429),  -- Dead Island Definitive Collection PS4
  (1986, 6900, 15952),  -- Dead Rising 2 Off The Record PS4
  (1892, 6900, 15952),  -- DEAD RISING 2 PS4
  (1489, 11700, 32353),  -- Dead Rising 4: Frank's Big Package PS4
  (2229, 20500, 39831),  -- Dead Rising Deluxe Remaster PS5
  (2231, 8600, 55000),  -- Dead Space PS5
  (1525, 9100, 37084),  -- Devil May Cry 4 Special Edition PS4
  (2238, 34600, 56250),  -- Digimon Story Time Stranger PS5
  (1843, 13500, 47143),  -- DIRT 5 PS4
  (1704, 7700, 23750),  -- Dishonored: Death of the Outsider PS4
  (1500, 25400, 36154),  -- Disney Epic Mickey: Rebrushed PS4
  (1933, 16100, 47576),  -- Divinity: Original Sin 2 - Definitive Edition PS4
  (1939, 11700, 45833),  -- DmC Devil May Cry: Definitive Edition PS4
  (2168, 11700, 36129),  -- Dragon Age: Inquisition - Game of the Year Edition PS4
  (1538, 25400, 44630),  -- DRAGON BALL Z: KAKAROT DAIMA EDITION PS4
  (2243, 70000, 108451),  -- DRAGON BALL: Sparking! ZERO Edición Legendaria PS5
  (2246, 39000, 48000),  -- DRAGON QUEST I & II HD-2D Remake PS5
  (2487, 39000, 44706),  -- Dragon's Dogma 2: Dark Arisen PS5
  (2249, 29700, 47903),  -- Dying Light: The Beast PS5
  (1947, 9500, 36538),  -- EA Family Bundle PS4
  (2254, 28000, 61786),  -- EA SPORTS Madden NFL 27 PS5
  (2256, 8600, 55000),  -- EA SPORTS PGA TOUR PS5
  (2257, 16100, 40244),  -- EA SPORTS WRC 24 PS5
  (2026, 29700, 31977),  -- ELDEN RING NIGHTREIGN PS4
  (2258, 11700, 36129),  -- Empire of the Ants PS5
  (1460, 15000, 19865),  -- ENDER MAGNOLIA: Bloom in the Mist PS4
  (2259, 15000, 19865),  -- ENDER MAGNOLIA: Bloom in the Mist PS5
  (1431, 13500, 92353),  -- Evil West PS4
  (2261, 29700, 44444),  -- F1 25: 2026 Season Edition PS5
  (1699, 8600, 28108),  -- F1 Manager 2024 PS4
  (1818, 29700, 48056),  -- Fallout 4: Anniversary Edition PS4
  (2157, 7700, 30667),  -- Far Cry 3 Classic Edition PS4
  (1923, 7700, 23810),  -- Far Cry 4 PS4
  (1462, 14800, 79474),  -- Far Cry 5 Gold Edition PS4
  (2054, 11700, 61579),  -- Far Cry New Dawn Deluxe Edition PS4
  (1713, 10100, 28108),  -- Far Cry Primal - Apex Edition PS4
  (1608, 11700, 45000),  -- FINAL FANTASY VII REMAKE Digital Deluxe Edition PS4
  (2265, 13500, 52334),  -- FINAL FANTASY VII REMAKE INTERGRADE Digital Deluxe Edition PS5
  (2268, 20500, 39423),  -- FINAL FANTASY XVI PS5
  (1721, 6000, 8939),  -- Five Nights at Freddy's 2 PS4
  (1642, 6000, 8892),  -- Five Nights at Freddy's 4 PS4
  (1702, 6000, 8939),  -- Five Nights at Freddy's PS4
  (2273, 11700, 61579),  -- Gears of War: Reloaded PS5
  (2280, 8600, 55000),  -- Gotham Knights PS5
  (1726, 8600, 60000),  -- GreedFall - Standard Edition PS4
  (1548, 6900, 49286),  -- GRID Legends PS4
  (1938, 17000, 36170),  -- Grounded PS4
  (2287, 41200, 61304),  -- Halo: Campaign Evolved - Premium Edition PS5
  (2288, 29700, 44328),  -- Halo: Campaign Evolved PS5
  (2289, 13500, 47500),  -- Hell is Us PS5
  (2291, 13500, 24154),  -- Hi-Fi RUSH PS5
  (1821, 11700, 36129),  -- High On Life PS4
  (1781, 5100, 15000),  -- How to Survive 2 PS4
  (2174, 7700, 15833),  -- Human: Fall Flat PS4
  (2298, 41200, 55658),  -- Indiana Jones and the Great Circle PS5
  (2299, 9100, 23488),  -- INDIKA PS5
  (2301, 21100, 40000),  -- Invincible VS PS5
  (1676, 20500, 55405),  -- JoJo's Bizarre Adventure: All-Star Battle R Deluxe Edition PS4
  (2023, 11700, 48750),  -- JoJo's Bizarre Adventure: Eyes of Heaven PS4
  (1496, 9100, 36400),  -- Judgment PS4
  (2302, 11700, 36129),  -- Judgment PS5
  (1661, 9100, 40000),  -- Jurassic World Evolution PS4
  (2115, 11700, 53182),  -- Jurassic World Evolution: Jurassic Park Edition PS4
  (2311, 27100, 72083),  -- Kingdom Come: Deliverance II Royal Edition PS5
  (1645, 43900, 79818),  -- KINGDOM HEARTS All-In-One Package PS4
  (2003, 25400, 35970),  -- KINGDOM HEARTS HD 1.5 +2.5 ReMIX PS4
  (1731, 25400, 47925),  -- KINGDOM HEARTS III PS4
  (1596, 5400, 31765),  -- L.A. Noire PS4
  (1714, 6900, 19167),  -- LEGO Batman 3: Más Allá de Gotham PS4
  (1587, 7000, 28000),  -- LEGO CITY Undercover PS4
  (1420, 9100, 57500),  -- LEGO DC Super-Villains Deluxe Edition PS4
  (2029, 6900, 15909),  -- LEGO Harry Potter Collection PS4
  (2314, 7700, 31600),  -- LEGO Harry Potter Collection PS5
  (2100, 8600, 31852),  -- LEGO Marvel Super Heroes 2 Deluxe Edition PS4
  (1456, 7700, 27500),  -- LEGO Marvel's Avengers Deluxe Edition PS4
  (1474, 6900, 19167),  -- LEGO Star Wars: The Force Awakens Standard Edition PS4
  (2056, 7700, 46471),  -- LEGO Star Wars: The Skywalker Saga PS4
  (2031, 6900, 19167),  -- LEGO The Hobbit PS4
  (1749, 29700, 47903),  -- Lies of P PS4
  (1849, 11700, 44800),  -- Like a Dragon Gaiden: The Man Who Erased His Name PS4
  (2059, 15200, 55714),  -- Like a Dragon: Infinite Wealth PS4
  (1786, 16100, 44722),  -- Little Nightmares I & II Bundle PS4
  (1531, 13500, 35526),  -- Little Nightmares II Deluxe Edition PS4
  (1651, 20500, 39583),  -- Little Nightmares III PS4
  (2319, 11700, 27317),  -- Lords of the Fallen PS5
  (2141, 7800, 78000),  -- Lost Judgment Digital Ultimate Edition PS4
  (2036, 6900, 19167),  -- Mad Max PS4
  (2324, 29700, 39600),  -- Mafia: The Old Country PS5
  (2325, 39000, 89608),  -- Mafia: The Omertà Collection PS5
  (1557, 7700, 32778),  -- Maneater PS4
  (1899, 10400, 15072),  -- Manhunt PS4
  (1644, 18700, 27386),  -- MARVEL Cosmic Invasion PS4
  (1479, 20500, 39583),  -- MARVEL vs. CAPCOM Fighting Collection: Arcade Classics PS4
  (1718, 13500, 47826),  -- Marvel vs. Capcom: Infinite - Deluxe Edition PS4
  (1873, 9500, 31429),  -- Marvel vs. Capcom: Infinite - Standard Edition PS4
  (2137, 10400, 53000),  -- Marvel's Guardians of the Galaxy PS4
  (2331, 28000, 61304),  -- Marvel's Spider-Man: Miles Morales Ultimate Edition PS5
  (1735, 7700, 48182),  -- Mass Effect Legendary Edition PS4
  (1473, 6900, 15800),  -- Mass Effect: Andromeda - Standard Recruit Edition PS4
  (1566, 10400, 15072),  -- Max Payne PS4
  (2120, 6400, 24230),  -- Mega Man 11 PS4
  (1894, 9500, 18980),  -- Mega Man X Legacy Collection 2 PS4
  (1872, 9500, 18980),  -- Mega Man X Legacy Collection PS4
  (2334, 29700, 61111),  -- METAL GEAR SOLID Δ: SNAKE EATER PS5
  (1717, 13600, 52308),  -- METAL GEAR SOLID: MASTER COLLECTION Vol.1 PS4
  (1882, 26200, 56122),  -- Metaphor: ReFantazio PS4
  (1815, 6900, 38889),  -- Middle-earth: Shadow of War PS4
  (1776, 8600, 61429),  -- Middle-earth: The Shadow Bundle PS4
  (1877, 11700, 47826),  -- Monster Hunter Rise + Sunbreak PS4
  (1580, 9500, 32069),  -- Monster Hunter Rise PS4
  (2099, 39000, 60959),  -- Monster Hunter Stories 3: Twisted Reflection PS4
  (2515, 57500, 70886),  -- Monster Hunter Wilds Gold Edition PS5
  (2340, 29700, 56122),  -- Monster Hunter Wilds PS5
  (2085, 9500, 16034),  -- MONSTER HUNTER: WORLD PS4
  (2343, 25400, 63500),  -- Mortal Kombat: Elder God Bundle PS5
  (2344, 36800, 44337),  -- Mortal Shell II PS5
  (2347, 25400, 53036),  -- MotoGP 26 PS5
  (1775, 10400, 40000),  -- Moving Out + Moving Out 2 Bundle PS4
  (1588, 15200, 46666),  -- MudRunner - American Wilds Edition PS4
  (1643, 7700, 27500),  -- MX vs ATV All Out PS4
  (2073, 11700, 36129),  -- MX vs ATV Legends PS4
  (1985, 6000, 73756),  -- MXGP 2021 - The Official Motocross Videogame PS4
  (2348, 6000, 59000),  -- MXGP 2021 - The Official Motocross Videogame PS5
  (2350, 39000, 71406),  -- MY HERO ACADEMIA: All's Justice - Deluxe Edition PS5
  (1542, 11700, 36129),  -- MY HERO ONE'S JUSTICE 2 PS4
  (2028, 20500, 72222),  -- MY HERO ONE'S JUSTICE 2 Ultimate Edition PS4
  (1838, 6900, 15909),  -- NARUTO TO BORUTO: SHINOBI STRIKER PS4
  (2015, 25800, 75882),  -- NARUTO X BORUTO Ultimate Ninja STORM CONNECTIONS Deluxe Edition ESPAÑOL LATINO PS4
  (2067, 16100, 47674),  -- NARUTO X BORUTO Ultimate Ninja STORM CONNECTIONS ESPAÑOL LATINO PS4
  (2072, 7700, 15800),  -- Need for Speed PS4
  (1654, 7700, 15800),  -- Need for Speed Rivals PS4
  (1669, 18700, 53429),  -- Need for Speed Ultimate Bundle PS4
  (1427, 11700, 27543),  -- Nickelodeon All-Star Brawl 2 PS4
  (2356, 20500, 44565),  -- NINJA GAIDEN 2 Black PS5
  (2358, 34600, 61786),  -- NINJA GAIDEN 4 PS5
  (1770, 20500, 35965),  -- NINJA GAIDEN: Master Collection PS4
  (2359, 29700, 55806),  -- Nioh 3 PS5
  (2152, 18000, 47368),  -- No Man's Sky PS4
  (2360, 6900, 23793),  -- Nobody Wants to Die PS5
  (1396, 11700, 32500),  -- ONE PIECE ODYSSEY PS4
  (1995, 18700, 81304),  -- ONE PIECE: PIRATE WARRIORS 4 Ultimate Edition PS4
  (2523, 54000, 61163),  -- Onimusha: Way of the Sword PS5
  (1908, 13900, 19873),  -- Outer Wilds PS4
  (2019, 5800, 14872),  -- Outlast 1 PS4
  (1964, 6900, 19167),  -- Outlast: Bundle of Terror PS4
  (2006, 8000, 23571),  -- Overcooked! 2 PS4
  (1774, 7700, 27500),  -- PAC-MAN WORLD Re-PAC PS4
  (1944, 18700, 53429),  -- Paquete Ultimate Sonic PS4
  (2147, 12200, 23800),  -- Paw Patrol: On a Roll! PS4
  (2362, 16100, 27544),  -- PAYDAY 3 PS5
  (1535, 11700, 16027),  -- Persona 4 Golden PS4
  (2155, 7800, 52000),  -- Persona 5 Strikers PS4
  (2364, 11700, 31837),  -- PGA TOUR 2K25 PS5
  (2365, 15200, 19000),  -- Phasmophobia PS5
  (1395, 9100, 45833),  -- Phoenix Wright: Ace Attorney Trilogy PS4
  (1487, 11700, 15926),  -- Plants vs. Zombies: Replanted PS4
  (1677, 10400, 45834),  -- Police Simulator: Patrol Officers PS4
  (1626, 7700, 10548),  -- Poppy Playtime: Chapter 2 PS4
  (2367, 7700, 10548),  -- Poppy Playtime: Chapter 2 PS5
  (1425, 10400, 15072),  -- Poppy Playtime: Chapter 3 PS4
  (2368, 10400, 15072),  -- Poppy Playtime: Chapter 3 PS5
  (1967, 13500, 19014),  -- Poppy Playtime: Chapter 4 PS4
  (2369, 13500, 19014),  -- Poppy Playtime: Chapter 4 PS5
  (1504, 17900, 19043),  -- Poppy Playtime: Chapter 5 PS4
  (2370, 17900, 19043),  -- Poppy Playtime: Chapter 5 PS5
  (1730, 7700, 23939),  -- Prey PS4
  (1842, 9500, 35676),  -- Prince of Persia: The Lost Crown - Complete Edition PS4
  (1423, 16100, 65417),  -- Psychonauts 2 PS4
  (1484, 20500, 40196),  -- Red Dead Redemption PS4
  (2377, 16100, 27551),  -- REMATCH PS5
  (1837, 6900, 15952),  -- Resident Evil 0 PS4
  (1536, 7700, 12063),  -- Resident Evil Code: Veronica X PS4
  (2040, 6900, 15952),  -- Resident Evil PS4
  (1734, 29700, 72368),  -- Resident Evil Remake Trilogy PS4
  (1411, 6900, 15952),  -- Resident Evil Revelations PS4
  (2385, 29700, 52754),  -- RIDE 6 PS5
  (1763, 5100, 21724),  -- Rise of the Tomb Raider: 20º aniversario PS4
  (2388, 9500, 32105),  -- RoboCop: Rogue City PS5
  (1696, 20500, 53125),  -- Sackboy: A Big Adventure PS4
  (2393, 29700, 36154),  -- Satisfactory PS5
  (2395, 13900, 44340),  -- Senua's Saga: Hellblade II PS5
  (1678, 6000, 31667),  -- Shadow of the Tomb Raider Definitive Edition PS4
  (1459, 13500, 27600),  -- SHINOBI: Art of Vengeance PS4
  (1690, 7700, 61786),  -- Sid Meier's Civilization VII PS4
  (2399, 20500, 60938),  -- SILENT HILL f PS5
  (2400, 34600, 44578),  -- SILENT HILL: Townfall PS5
  (1936, 7700, 27500),  -- Sleeping Dogs Definitive Edition PS4
  (2401, 18700, 27500),  -- Slime Rancher 2 PS5
  (1791, 10400, 27298),  -- Slime Rancher: Deluxe Edition PS4
  (1966, 27600, 89474),  -- Sniper Elite 5 Complete Edition PS4
  (1920, 16100, 53226),  -- Sniper Elite 5 PS4
  (2130, 7700, 51333),  -- Sniper Ghost Warrior Contracts & SGW3 Unlimited Edition PS4
  (1927, 7700, 51333),  -- Sniper Ghost Warrior Contracts 1 & 2 Double Pack PS4
  (1926, 6000, 35294),  -- Sniper Ghost Warrior Contracts 2 PS4
  (1935, 6900, 51538),  -- Sniper Ghost Warrior Contracts 2 Ultimate Edition PS4
  (1893, 6900, 40588),  -- Sonic Colours: Ultimate - Digital Deluxe PS4
  (2068, 10400, 27368),  -- Sonic Origins PS4
  (1834, 20500, 61951),  -- Sonic Racing: CrossWorlds PS4
  (1863, 18700, 53429),  -- SONIC SUPERSTARS PS4
  (1428, 13900, 39444),  -- SONIC X SHADOW GENERATIONS PS4
  (1976, 11700, 48750),  -- SOULCALIBUR VI PS4
  (2402, 10400, 45517),  -- SOUTH PARK: SNOW DAY! PS5
  (2151, 10400, 23556),  -- South Park: The Fractured but Whole PS4
  (2403, 29700, 40135),  -- Split Fiction PS5
  (2125, 14800, 45314),  -- SpongeBob SquarePants: Battle for Bikini Bottom - Rehydrated PS4
  (1656, 17000, 64444),  -- STAR WARS Jedi Bundle Edition (Cross-Gen) PS4
  (1546, 13900, 39444),  -- STAR WARS Jedi: Survivor PS4
  (2405, 12200, 56364),  -- STAR WARS Jedi: Survivor PS5
  (2406, 34600, 117037),  -- Star Wars Outlaws Edición definitiva PS5
  (2407, 15200, 55714),  -- Star Wars Outlaws PS5
  (1840, 3900, 32500),  -- STAR WARS: Squadrons PS4
  (2408, 25400, 44500),  -- Starfield PS5 (Standard Edition)
  (2411, 10100, 31563),  -- Still Wakes the Deep PS5
  (2084, 11700, 45833),  -- Street Fighter 30th Anniversary Collection PS4
  (1905, 6900, 23636),  -- Streets Of Rage 4 PS4
  (1570, 9100, 27576),  -- Subnautica PS4
  (2413, 7700, 57692),  -- Suicide Squad: Kill the Justice League PS5
  (1904, 11700, 18983),  -- T.A.B.S. (Totally Accurate Battle Simulator) PS4
  (1716, 10400, 24091),  -- Team Sonic Racing PS4
  (1568, 11700, 23333),  -- Teenage Mutant Ninja Turtles: Shredder's Revenge PS4
  (2416, 11700, 20000),  -- Teenage Mutant Ninja Turtles: Shredder's Revenge PS5
  (2009, 16100, 89444),  -- TEKKEN 7 - Originals Edition PS4
  (2420, 60600, 183529),  -- TEKKEN 8 Season 2 Ultimate Edition PS5
  (1826, 4700, 19583),  -- Tennis World Tour - Legends Edition PS4
  (1592, 9100, 26842),  -- Tennis World Tour - Roland-Garros Edition PS4
  (2422, 17000, 31698),  -- The Alters PS5
  (2423, 6900, 23793),  -- The Chant PS5
  (2167, 11700, 53182),  -- The Crew Motorfest PS4 SUBTITULADO
  (2424, 13500, 62727),  -- The Crew Motorfest PS5 SUBTITULADO
  (1712, 8600, 31852),  -- The Escapists + The Escapists 2 PS4
  (2011, 9500, 36538),  -- The Evil Within 2 ESPAÑOL LATINO PS4
  (2425, 35500, 47895),  -- The First Berserker: Khazan PS5
  (2426, 10400, 27368),  -- The Invincible PS5
  (1627, 4500, 15172),  -- THE KING OF FIGHTERS 2002 UNLIMITED MATCH PS4
  (1581, 10400, 15821),  -- THE KING OF FIGHTERS XIII GLOBAL MATCH PS4
  (2091, 7700, 27500),  -- The King of Fighters XIV PS4
  (1443, 16100, 52333),  -- THE KING OF FIGHTERS XV Ultimate Edition PS4
  (1766, 14000, 46000),  -- The Last Faith PS4
  (1978, 11700, 78000),  -- The LEGO Games Bundle PS4
  (2430, 13500, 24154),  -- The Midnight Walk PS5
  (2431, 29700, 61846),  -- The Outer Worlds 2 PS5
  (1549, 7700, 46471),  -- The Quarry PS4
  (2433, 8600, 55000),  -- The Quarry PS5
  (2177, 13500, 24154),  -- The Telltale Batman Shadows Edition PS4
  (1700, 11700, 39286),  -- The Walking Dead: Destinies PS4
  (2153, 11700, 40000),  -- The Walking Dead: The Telltale Definitive Series PS4
  (1921, 10400, 15072),  -- The Warriors PS4
  (1530, 6400, 27826),  -- theHunter: Call Of The Wild PS4
  (2060, 7700, 23939),  -- Titanfall 2: Ultimate Edition PS4
  (1860, 9100, 46000),  -- Tom Clancy's The Division 2 PS4
  (1765, 16100, 44857),  -- Truck Driver PS4
  (1492, 9100, 15952),  -- Ultimate Marvel vs. Capcom 3 PS4
  (2467, 25400, 70556),  -- Undisputed - Championship Edition PS5
  (1757, 6900, 15909),  -- Unravel PS4
  (1687, 3700, 16087),  -- Unravel Two PS4
  (1760, 9500, 36538),  -- Vampyr PS4
  (1871, 25400, 158750),  -- Watch Dogs: Legion - Ultimate Edition SUBTITULADO PS4
  (2077, 10400, 91818),  -- Watch Dogs: Legion SUBTITULADO PS4
  (2443, 10400, 27368),  -- Way of the Hunter PS5
  (2444, 17900, 19043),  -- Well Dweller PS5
  (1528, 17000, 47027),  -- Wo Long: Fallen Dynasty PS4
  (1448, 13500, 54000),  -- Wolfenstein: Alt History Collection PS4
  (1468, 9100, 23913),  -- World War Z PS4
  (2447, 9500, 36538),  -- WRC 10 FIA World Rally Championship PS5
  (1491, 5100, 24688),  -- WRC 8 Deluxe Edition FIA World Rally Championship PS4
  (2136, 6000, 31290),  -- WRC 9 Deluxe Edition FIA World Rally Championship PS4
  (2104, 12600, 45556),  -- WRC Collection PS4
  (2069, 11700, 39444),  -- WRC Generations - Fully Loaded Edition PS4
  (1558, 10400, 27551),  -- Wreckfest PS4
  (1478, 11700, 32500),  -- XCOM 2 Collection PS4
  (2018, 9100, 27576),  -- XCOM 2 Digital Deluxe Edition PS4
  (1864, 5100, 18889),  -- XCOM 2 PS4
  (2452, 20500, 40196),  -- Yakuza 0 Director's Cut PS5
  (1910, 11700, 18983),  -- Yakuza Kiwami 2 PS4
  (1991, 11700, 18983),  -- Yakuza Kiwami PS4
  (1625, 6900, 44667)   -- Zombie Army Trilogy PS4
) as v(id, price, old)
where p.id = v.id and p.old_price is null;
