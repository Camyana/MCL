MCL_GUIDE_DATA = MCL_GUIDE_DATA or {}

MCL_GUIDE_DATA.mounts = {
	-- Patch 12.0.7 mounts
	[1284973] = {
		name = "Luminous Sporeglider",
		method = "BOSS",
		itemId = 269240,
		lockBossName = "Rotmire",
		coords = {
			{ m = 2413, x = 73.48, y = 66.35, i = true },
		},
	},
	[1294663] = {
		name = "Netherforged Nullframe",
		method = "VENDOR",
		itemId = 274650,
		coords = {
			{ m = 2600, x = 47.88, y = 81.13 },
		},
	},
	[1294648] = {
		name = "Voidmancer's Starcarver",
		method = "VENDOR",
		itemId = 274649,
		coords = {
			{ m = 2599, x = 59.17, y = 19.38 },
		},
	},
	[1297427] = {
		name = "Tortured Gorger",
		method = "VENDOR",
		itemId = 275664,
		coords = {
			{ m = 2600, x = 47.88, y = 81.13 },
			{ m = 2599, x = 59.17, y = 19.38 },
		},
	},
	[1298439] = {
		name = "Sun Festival's Painted Roc",
		method = "BOSS",
		itemId = 275464,
		lockBossName = "Ahune",
	},
	[1264184] = {
		name = "Spawn of Vyranoth",
		method = "VENDOR",
		itemId = 258884,
	},
	[1323203] = {
		name = "Markeet of the Infinite",
		method = "SPECIAL",
		itemId = 287513,
	},
	[17481] = {
		name = "Rivendare's Deathcharger",
		method = "NPC",
		itemId = 13335,
		chance = 100,
		lockBossName = "Lord Aurius Rivendare",
		blackMarket = true,
		coords = {
			{ m = 23, x = 26.8, y = 11.6 },
		},
	},
	[23509] = {
		name = "Horn of the Frostwolf Howler",
		method = "",
		itemId = 19029,
	},
	[23510] = {
		name = "Stormpike Battle Charger",
		method = "",
		itemId = 19030,
	},
	[24242] = {
		name = "Swift Razzashi Raptor",
		method = "NPC",
		itemId = 19872,
		coords = {
			{ m = 50, x = 69.7, y = 42.4 },
		},
	},
	[25953] = {
		name = "Blue Qiraji Battle Tank",
		method = "USE",
		itemId = 21218,
	},
	[26054] = {
		name = "Red Qiraji Battle Tank",
		method = "NPC",
		itemId = 21321,
		chance = 100,
		coords = {
			{ m = 81, x = 22.0, y = 93.8 },
		},
	},
	[26055] = {
		name = "Yellow Qiraji Battle Tank",
		method = "USE",
		itemId = 21324,
	},
	[26056] = {
		name = "Green Qiraji Battle Tank",
		method = "USE",
		itemId = 21323,
	},
	[26656] = {
		name = "Black Qiraji Battle Tank",
		method = "USE",
		itemId = 21176,
	},
	[36702] = {
		name = "Fiery Warhorse",
		method = "NPC",
		itemId = 30480,
		chance = 100,
		lockBossName = "Attumen the Huntsman",
		blackMarket = true,
		coords = {
			{ m = 42, x = 46.9, y = 74.7 },
		},
	},
	[40192] = {
		name = "Ashes of Al'ar",
		method = "BOSS",
		itemId = 32458,
		chance = 100,
		lockBossName = "Kael'thas Sunstrider",
		blackMarket = true,
		coords = {
			{ m = 109, x = 67, y = 64 },
		},
	},
	[41252] = {
		name = "Raven Lord",
		method = "NPC",
		itemId = 32768,
		chance = 67,
		lockBossName = "Anzu",
		blackMarket = true,
		coords = {
			{ m = 108, x = 44.9, y = 65.6 },
		},
		instanceDifficulties = { 2, 24 },
	},
	[41513] = {
		name = "Reins of the Onyx Netherwing Drake",
		method = "",
		itemId = 32857,
	},
	[41514] = {
		name = "Reins of the Azure Netherwing Drake",
		method = "",
		itemId = 32858,
	},
	[41515] = {
		name = "Reins of the Cobalt Netherwing Drake",
		method = "",
		itemId = 32859,
	},
	[43900] = {
		name = "Swift Brewfest Ram",
		method = "USE",
		itemId = 33977,
		chance = 25,
		groupSize = 5,
		coords = {
			{ m = 242, x = 46.6, y = 60, i = true },
		},
	},
	[46628] = {
		name = "Swift White Hawkstrider",
		method = "NPC",
		itemId = 35513,
		chance = 33,
		lockBossName = "Kael'thas Sunstrider",
		blackMarket = true,
		instanceDifficulties = { 2, 24 },
	},
	[48025] = {
		name = "Headless Horseman's Mount",
		method = "USE",
		itemId = 37012,
		chance = 200,
		groupSize = 5,
		coords = {
			{ m = 435, i = true },
		},
	},
	[49379] = {
		name = "Great Brewfest Kodo",
		method = "USE",
		itemId = 37828,
		chance = 25,
		groupSize = 5,
		coords = {
			{ m = 243, x = 46.6, y = 60, i = true },
		},
	},
	[54753] = {
		name = "White Polar Bear",
		method = "USE",
		itemId = 43962,
		chance = 33,
		blackMarket = true,
		coords = {
			{ m = 120, x = 50.8, y = 65.6 },
		},
	},
	[59567] = {
		name = "Azure Drake",
		method = "BOSS",
		itemId = 43952,
		chance = 100,
		lockBossName = "Malygos",
		blackMarket = true,
		coords = {
			{ m = 114, x = 27.5, y = 26.0 },
		},
	},
	[59568] = {
		name = "Blue Drake",
		method = "BOSS",
		itemId = 43953,
		chance = 100,
		lockBossName = "Malygos",
		blackMarket = true,
		coords = {
			{ m = 114, x = 27.5, y = 26.0 },
		},
	},
	[59569] = {
		name = "Bronze Drake",
		method = "NPC",
		itemId = 43951,
		lockBossName = "Infinite Corruptor",
	},
	[59571] = {
		name = "Twilight Drake",
		method = "NPC",
		itemId = 43954,
		lockBossName = "Sartharion",
	},
	[59650] = {
		name = "Black Drake",
		method = "NPC",
		itemId = 43986,
		lockBossName = "Sartharion",
		coords = {
			{ m = 115, x = 60.1, y = 56.7 },
		},
	},
	[59996] = {
		name = "Blue Proto-Drake",
		method = "NPC",
		itemId = 44151,
		chance = 77,
		lockBossName = "Skadi the Ruthless",
		blackMarket = true,
		instanceDifficulties = { 0, 2, 24 },
	},
	[60002] = {
		name = "Time-Lost Proto-Drake",
		method = "NPC",
		itemId = 44168,
		coords = {
			{ m = 120, x = 28, y = 65.4 },
		},
	},
	[61294] = {
		name = "Green Proto-Drake",
		method = "USE",
		itemId = 44707,
		chance = 20,
		blackMarket = true,
		coords = {
			{ m = 119, x = 54.6, y = 56.2 },
		},
	},
	[61465] = {
		name = "Grand Black War Mammoth",
		method = "BOSS",
		itemId = 43959,
		chance = 100,
		lockBossName = "Toravon the Ice Watcher",
		blackMarket = true,
	},
	[61467] = {
		name = "Grand Black War Mammoth",
		method = "BOSS",
		itemId = 44083,
		chance = 100,
		lockBossName = "Toravon the Ice Watcher",
		blackMarket = true,
	},
	[62048] = {
		name = "Illidari Doomhawk",
		method = "NPC",
		itemId = 186469,
		coords = {
			{ m = 104, x = 70.8, y = 42 },
		},
	},
	[63796] = {
		name = "Mimiron's Head",
		method = "BOSS",
		itemId = 45693,
		chance = 100,
		lockBossName = "Yogg-Saron",
		blackMarket = true,
		coords = {
			{ m = 120, x = 41.6, y = 17.8 },
		},
		instanceDifficulties = { 14 },
	},
	[69395] = {
		name = "Onyxian Drake",
		method = "BOSS",
		itemId = 49636,
		chance = 100,
		lockBossName = "Onyxia",
		blackMarket = true,
		coords = {
			{ m = 70, x = 52.0, y = 76.8 },
		},
	},
	[71342] = {
		name = "X-45 Heartbreaker",
		method = "USE",
		itemId = 50250,
		chance = 3333,
		groupSize = 5,
		coords = {
			{ m = 310, x = 40.8, y = 52.6, i = true },
		},
	},
	[72286] = {
		name = "Invincible",
		method = "BOSS",
		itemId = 50818,
		chance = 100,
		lockBossName = "The Lich King",
		blackMarket = true,
		coords = {
			{ m = 118, x = 53.2, y = 86.4 },
		},
		instanceDifficulties = { 6 },
	},
	[215159] = {
		name = "Long-Forgotten Hippogryph",
		method = "NPC",
		itemId = 138258,
		coords = {
			{ m = 630 },
		},
	},
	[88718] = {
		name = "Phosphorescent Stone Drake",
		method = "NPC",
		itemId = 63042,
		coords = {
			{ m = 207, x = 31.2, y = 42.6 },
		},
	},
	[88742] = {
		name = "Drake of the North Wind",
		method = "NPC",
		itemId = 63040,
		chance = 100,
		lockBossName = "Altairus",
		blackMarket = true,
		coords = {
			{ m = 249, x = 76.6, y = 84.3 },
		},
		instanceDifficulties = { 1, 2, 24 },
	},
	[88744] = {
		name = "Drake of the South Wind",
		method = "BOSS",
		itemId = 63041,
		chance = 100,
		lockBossName = "Al'Akir",
		blackMarket = true,
		coords = {
			{ m = 249, x = 38.3, y = 80.6 },
		},
		instanceDifficulties = { 3, 4, 5, 6 },
	},
	[88746] = {
		name = "Vitreous Stone Drake",
		method = "NPC",
		itemId = 63043,
		chance = 143,
		lockBossName = "Slabhide",
		blackMarket = true,
		coords = {
			{ m = 207, x = 47.7, y = 52.0 },
		},
	},
	[88750] = {
		name = "Grey Riding Camel",
		method = "SPECIAL",
		itemId = 63046,
		chance = 20,
		coords = {
			{ m = 69, x = 69.4, y = 73.2 },
		},
	},
	[96491] = {
		name = "Armored Razzashi Raptor",
		method = "BOSS",
		itemId = 68823,
		chance = 100,
		lockBossName = "Bloodlord Mandokir",
		blackMarket = true,
		coords = {
			{ m = 50, x = 69.7, y = 42.4 },
		},
		instanceDifficulties = { 1, 2 },
	},
	[96499] = {
		name = "Swift Zulian Panther",
		method = "BOSS",
		itemId = 68824,
		chance = 100,
		lockBossName = "High Priestess Kilnara",
		blackMarket = true,
		coords = {
			{ m = 50, x = 69.7, y = 42.4 },
		},
	},
	[97493] = {
		name = "Pureblood Fire Hawk",
		method = "BOSS",
		itemId = 69224,
		chance = 100,
		lockBossName = "Ragnaros",
		blackMarket = true,
		coords = {
			{ m = 198, x = 47.3, y = 78.0 },
		},
		instanceDifficulties = { 3, 4, 5, 6 },
	},
	[98204] = {
		name = "Amani Battle Bear",
		method = "USE",
		itemId = 69747,
	},
	[98718] = {
		name = "Subdued Seahorse",
		method = "NPC",
		itemId = 67151,
		coords = {
			{ m = 205, x = 37.8, y = 66.8 },
			{ m = 205, x = 67, y = 44 },
			{ m = 205, x = 46, y = 50 },
			{ m = 205, x = 59, y = 86 },
		},
	},
	[101542] = {
		name = "Flametalon of Alysrazor",
		method = "BOSS",
		itemId = 71665,
		chance = 100,
		lockBossName = "Alysrazor",
		blackMarket = true,
		coords = {
			{ m = 198, x = 47.3, y = 78.0 },
		},
	},
	[107842] = {
		name = "Blazing Drake",
		method = "BOSS",
		itemId = 77067,
		chance = 100,
		lockBossName = "Madness of Deathwing",
		blackMarket = true,
		coords = {
			{ m = 71, x = 66.7, y = 49.7 },
		},
		instanceDifficulties = { 3, 4, 5, 6 },
	},
	[107845] = {
		name = "Life-Binder's Handmaiden",
		method = "BOSS",
		itemId = 77069,
		chance = 100,
		lockBossName = "Madness of Deathwing",
		blackMarket = true,
		coords = {
			{ m = 71, x = 66.7, y = 49.7 },
		},
		instanceDifficulties = { 5, 6 },
	},
	[110039] = {
		name = "Experiment 12-B",
		method = "BOSS",
		itemId = 78919,
		chance = 100,
		lockBossName = "Ultraxion",
		blackMarket = true,
		coords = {
			{ m = 71, x = 66.7, y = 49.7 },
		},
		instanceDifficulties = { 3, 4, 5, 6 },
	},
	[113199] = {
		name = "Jade Cloud Serpent",
		method = "",
		itemId = 79802,
	},
	[118089] = {
		name = "Azure Water Strider",
		method = "",
		itemId = 81354,
	},
	[118737] = {
		name = "Pandaren Kite",
		method = "",
		itemId = 81559,
	},
	[122708] = {
		name = "Grand Expedition Yak",
		method = "",
		itemId = 84101,
	},
	[123886] = {
		name = "Amber Scorpion",
		method = "",
		itemId = 85262,
	},
	[123992] = {
		name = "Azure Cloud Serpent",
		method = "",
		itemId = 85430,
	},
	[123993] = {
		name = "Golden Cloud Serpent",
		method = "",
		itemId = 85429,
	},
	[239013] = {
		name = "Lightforged Warframe",
		method = "",
		itemId = 152788,
	},
	[127154] = {
		name = "Onyx Cloud Serpent",
		method = "",
		itemId = 87768,
	},
	[127156] = {
		name = "Crimson Cloud Serpent",
		method = "",
		itemId = 87769,
	},
	[127158] = {
		name = "Heavenly Onyx Cloud Serpent",
		method = "BOSS",
		itemId = 87771,
		chance = 100,
		lockBossName = "Sha of Anger",
		blackMarket = true,
		coords = {
			{ m = 379, x = 54.4, y = 63.2 },
		},
	},
	[127161] = {
		name = "Heavenly Crimson Cloud Serpent",
		method = "",
		itemId = 87773,
	},
	[127164] = {
		name = "Heavenly Golden Cloud Serpent",
		method = "",
		itemId = 87774,
	},
	[127170] = {
		name = "Astral Cloud Serpent",
		method = "BOSS",
		itemId = 87777,
		chance = 100,
		lockBossName = "Elegon",
		blackMarket = true,
		coords = {
			{ m = 379, x = 59.6, y = 39.2 },
		},
		instanceDifficulties = { 3, 4, 5, 6 },
	},
	[127174] = {
		name = "Azure Riding Crane",
		method = "",
		itemId = 87781,
	},
	[127176] = {
		name = "Golden Riding Crane",
		method = "",
		itemId = 87782,
	},
	[127177] = {
		name = "Regal Riding Crane",
		method = "",
		itemId = 87783,
	},
	[127216] = {
		name = "Grey Riding Yak",
		method = "",
		itemId = 87788,
	},
	[127220] = {
		name = "Blonde Riding Yak",
		method = "",
		itemId = 87789,
	},
	[127271] = {
		name = "Reins of the Crimson Water Strider",
		method = "",
		itemId = 87791,
	},
	[129918] = {
		name = "Thundering August Cloud Serpent",
		method = "",
		itemId = 89304,
	},
	[129932] = {
		name = "Green Shado-Pan Riding Tiger",
		method = "",
		itemId = 89305,
	},
	[129934] = {
		name = "Blue Shado-Pan Riding Tiger",
		method = "",
		itemId = 89307,
	},
	[129935] = {
		name = "Red Shado-Pan Riding Tiger",
		method = "",
		itemId = 89306,
	},
	[130086] = {
		name = "Brown Riding Goat",
		method = "",
		itemId = 89362,
	},
	[130092] = {
		name = "Disc of the Red Flying Cloud",
		method = "",
		itemId = 89363,
	},
	[130137] = {
		name = "White Riding Goat",
		method = "",
		itemId = 89390,
	},
	[130138] = {
		name = "Black Riding Goat",
		method = "",
		itemId = 89391,
	},
	[130965] = {
		name = "Son of Galleon",
		method = "BOSS",
		itemId = 89783,
		chance = 100,
		lockBossName = "Salyis's Warband",
		blackMarket = true,
		coords = {
			{ m = 376, x = 71.6, y = 64.4 },
		},
	},
	[130985] = {
		name = "Pandaren Kite",
		method = "",
		itemId = 89785,
	},
	[132036] = {
		name = "Thundering Ruby Cloud Serpent",
		method = "SPECIAL",
		itemId = 90655,
	},
	[135416] = {
		name = "Grand Armored Gryphon",
		method = "",
		itemId = 93168,
	},
	[135418] = {
		name = "Grand Armored Wyvern",
		method = "",
		itemId = 93169,
	},
	[136163] = {
		name = "Grand Gryphon",
		method = "",
		itemId = 93385,
	},
	[136164] = {
		name = "Grand Wyvern",
		method = "",
		itemId = 93386,
	},
	[136400] = {
		name = "Armored Skyscreamer",
		method = "",
		itemId = 93662,
	},
	[136471] = {
		name = "Spawn of Horridon",
		method = "BOSS",
		itemId = 93666,
		chance = 66,
		lockBossName = "Horridon",
		blackMarket = true,
		coords = {
			{ m = 504, x = 63.6, y = 32.2 },
		},
		instanceDifficulties = { 3, 4, 5, 6 },
	},
	[138423] = {
		name = "Cobalt Primordial Direhorn",
		method = "BOSS",
		itemId = 94228,
		chance = 100,
		lockBossName = "Oondasta",
		blackMarket = true,
		coords = {
			{ m = 507, x = 49.9, y = 54 },
		},
	},
	[138424] = {
		name = "Amber Primordial Direhorn",
		method = "NPC",
		itemId = 94230,
		chance = 20,
		blackMarket = true,
		coords = {
			{ m = 418, x = 38.4, y = 67 },
		},
	},
	[138425] = {
		name = "Slate Primordial Direhorn",
		method = "NPC",
		itemId = 94229,
		chance = 20,
		blackMarket = true,
		coords = {
			{ m = 418, x = 38.4, y = 67 },
		},
	},
	[138426] = {
		name = "Jade Primordial Direhorn",
		method = "NPC",
		itemId = 94231,
		chance = 20,
		blackMarket = true,
		coords = {
			{ m = 418, x = 38.4, y = 67 },
			{ m = 388, x = 41, y = 88 },
			{ m = 422, x = 48, y = 61 },
			{ m = 379, x = 76, y = 71 },
			{ m = 371, x = 54, y = 19 },
		},
	},
	[138640] = {
		name = "Bone-White Primal Raptor",
		method = "",
		itemId = 94290,
	},
	[138641] = {
		name = "Red Primal Raptor",
		method = "USE",
		itemId = 94291,
	},
	[138642] = {
		name = "Black Primal Raptor",
		method = "USE",
		itemId = 94292,
	},
	[138643] = {
		name = "Green Primal Raptor",
		method = "USE",
		itemId = 94293,
	},
	[139442] = {
		name = "Thundering Cobalt Cloud Serpent",
		method = "BOSS",
		itemId = 95057,
		chance = 100,
		lockBossName = "Nalak, The Storm Lord",
		blackMarket = true,
		coords = {
			{ m = 504, x = 60.5, y = 37.3 },
		},
	},
	[139448] = {
		name = "Clutch of Ji-Kun",
		method = "BOSS",
		itemId = 95059,
		chance = 50,
		lockBossName = "Ji-Kun",
		blackMarket = true,
		coords = {
			{ m = 504, x = 63.6, y = 32.2 },
		},
		instanceDifficulties = { 3, 4, 5, 6 },
	},
	[140249] = {
		name = "Golden Primal Direhorn",
		method = "",
		itemId = 95564,
	},
	[140250] = {
		name = "Crimson Primal Direhorn",
		method = "",
		itemId = 95565,
	},
	[148392] = {
		name = "Galakras",
		method = "",
		itemId = 104208,
	},
	[148417] = {
		name = "Kor'kron Juggernaut",
		method = "BOSS",
		itemId = 104253,
		chance = 100,
		lockBossName = "Garrosh Hellscream",
		blackMarket = true,
		coords = {
			{ m = 390, x = 74.0, y = 42.2 },
		},
		instanceDifficulties = { 16 },
	},
	[148476] = {
		name = "Thundering Onyx Cloud Serpent",
		method = "NPC",
		itemId = 104269,
		chance = 100,
		blackMarket = true,
		coords = {
			{ m = 554, x = 57.4, y = 57.8 },
		},
	},
	[214791] = {
		name = "Brinedeep Bottom-Feeder",
		method = "",
		itemId = 138811,
	},
	[171436] = {
		name = "Gorestrider Gronnling",
		method = "",
		itemId = 116383,
	},
	[171616] = {
		name = "Witherhide Cliffstomper",
		method = "",
		itemId = 116655,
	},
	[171617] = {
		name = "Trained Icehoof",
		method = "",
		itemId = 116656,
	},
	[171619] = {
		name = "Tundra Icehoof",
		method = "NPC",
		itemId = 116658,
		chance = 20,
		coords = {
			{ m = 534 },
		},
	},
	[171620] = {
		name = "Bloodhoof Bull",
		method = "NPC",
		itemId = 116659,
		coords = {
			{ m = 550, x = 50, y = 34.2 },
		},
	},
	[171621] = {
		name = "Ironhoof Destroyer",
		method = "BOSS",
		itemId = 116660,
		chance = 100,
		lockBossName = "Blackhand",
		blackMarket = true,
		groupSize = 10,
		coords = {
			{ m = 543, x = 51.4, y = 27.4 },
		},
		instanceDifficulties = { 16 },
	},
	[171622] = {
		name = "Mottled Meadowstomper",
		method = "NPC",
		itemId = 116661,
		coords = {
			{ m = 550, x = 66.2, y = 44 },
		},
	},
	[171623] = {
		name = "Trained Meadowstomper",
		method = "",
		itemId = 116662,
	},
	[171624] = {
		name = "Shadowhide Pearltusk",
		method = "USE",
		itemId = 116663,
		chance = 100,
	},
	[171625] = {
		name = "Dusty Rockhide",
		method = "",
		itemId = 116664,
	},
	[171626] = {
		name = "Armored Irontusk",
		method = "",
		itemId = 116665,
	},
	[171628] = {
		name = "Rocktusk Battleboar",
		method = "",
		itemId = 116667,
	},
	[171629] = {
		name = "Armored Frostboar",
		method = "",
		itemId = 116668,
	},
	[171630] = {
		name = "Armored Razorback",
		method = "NPC",
		itemId = 116669,
		chance = 20,
		coords = {
			{ m = 534 },
		},
	},
	[171632] = {
		name = "Frostplains Battleboar",
		method = "",
		itemId = 116670,
	},
	[171633] = {
		name = "Wild Goretusk",
		method = "",
		itemId = 116671,
	},
	[171634] = {
		name = "Domesticated Razorback",
		method = "",
		itemId = 116672,
	},
	[171635] = {
		name = "Giant Coldsnout",
		method = "USE",
		itemId = 116673,
		chance = 100,
	},
	[171636] = {
		name = "Great Greytusk",
		method = "NPC",
		itemId = 116674,
		coords = {
			{ m = 525, x = 22.4, y = 66 },
		},
	},
	[171637] = {
		name = "Trained Rocktusk",
		method = "",
		itemId = 116675,
	},
	[171638] = {
		name = "Trained Riverwallow",
		method = "",
		itemId = 116676,
	},
	[171824] = {
		name = "Sapphire Riverbeast",
		method = "NPC",
		itemId = 116767,
		coords = {
			{ m = 535, x = 55, y = 81.2 },
		},
	},
	[171825] = {
		name = "Mosshide Riverwallow",
		method = "",
		itemId = 116768,
	},
	[171826] = {
		name = "Mudback Riverbeast",
		method = "",
		itemId = 116769,
	},
	[171827] = {
		name = "Hellfire Infernal",
		method = "BOSS",
		itemId = 137575,
		chance = 100,
		lockBossName = "Gul'dan",
		coords = {
			{ m = 680, x = 44.8, y = 60.2 },
		},
		instanceDifficulties = { 16 },
	},
	[171828] = {
		name = "Solar Spirehawk",
		method = "BOSS",
		itemId = 116771,
		chance = 3000,
		lockBossName = "Rukhmar",
		coords = {
			{ m = 542, x = 37.4, y = 38.6 },   -- Rukhmar, Skyreach (Spires of Arak)
		},
	},
	[171829] = {
		name = "Shadowmane Charger",
		method = "",
		itemId = 116772,
	},
	[171830] = {
		name = "Swift Breezestrider",
		method = "NPC",
		itemId = 116773,
		coords = {
			{ m = 539, x = 38.6, y = 37 },
		},
	},
	[171831] = {
		name = "Trained Silverpelt",
		method = "",
		itemId = 116774,
	},
	[171836] = {
		name = "Garn Steelmaw",
		method = "USE",
		itemId = 116779,
		chance = 100,
	},
	[171837] = {
		name = "Warsong Direfang",
		method = "NPC",
		itemId = 116780,
		chance = 20,
		coords = {
			{ m = 534 },
		},
	},
	[171838] = {
		name = "Armored Frostwolf",
		method = "",
		itemId = 116781,
	},
	[171839] = {
		name = "Ironside Warwolf",
		method = "",
		itemId = 116782,
	},
	[171841] = {
		name = "Trained Snarler",
		method = "",
		itemId = 116784,
	},
	[171842] = {
		name = "Swift Frostwolf",
		method = "",
		itemId = 116785,
	},
	[171843] = {
		name = "Smoky Direwolf",
		method = "USE",
		itemId = 116786,
		chance = 100,
	},
	[171849] = {
		name = "Sunhide Gronnling",
		method = "NPC",
		itemId = 116792,
		coords = {
			{ m = 543, x = 42, y = 25 },
		},
	},
	[171850] = {
		name = "Llothien Prowler",
		method = "SPECIAL",
		itemId = 137573,
		coords = {
			{ m = 680 },
		},
	},
	[171851] = {
		name = "Garn Nighthowl",
		method = "NPC",
		itemId = 116794,
		coords = {
			{ m = 525, x = 13, y = 50.4 },
		},
	},
	[179478] = {
		name = "Voidtalon of the Dark Star",
		method = "USE",
		itemId = 121815,
	},
	[182912] = {
		name = "Felsteel Annihilator",
		method = "BOSS",
		itemId = 123890,
		chance = 100,
		lockBossName = "Archimonde",
		blackMarket = true,
		groupSize = 10,
		coords = {
			{ m = 534, x = 45.5, y = 53.4 },
		},
		instanceDifficulties = { 16 },
	},
	[183117] = {
		name = "Reins of the Corrupted Dreadwing",
		method = "",
		itemId = 123974,
	},
	[186305] = {
		name = "Infernal Direwolf",
		method = "",
		itemId = 127140,
	},
	[189364] = {
		name = "Coalfist Gronnling",
		method = "",
		itemId = 128311,
	},
	[190690] = {
		name = "Bristling Hellboar",
		method = "",
		itemId = 128480,
	},
	[190977] = {
		name = "Deathtusk Felboar",
		method = "",
		itemId = 128526,
	},
	[191633] = {
		name = "Soaring Skyterror",
		method = "",
		itemId = 128706,
	},
	[215558] = {
		name = "Ratstallion",
		method = "SPECIAL",
		itemId = 138387,
	},
	[193007] = {
		name = "Defiled Reins",
		method = "SPECIAL",
		itemId = 141216,
	},
	[193695] = {
		name = "Prestigious War Steed",
		method = "SPECIAL",
		itemId = 129280,
	},
	[254260] = {
		name = "Bleakhoof Ruinstrider",
		method = "SPECIAL",
		itemId = 153041,
	},
	[204166] = {
		name = "Prestigious War Wolf",
		method = "SPECIAL",
		itemId = 143864,
	},
	[230987] = {
		name = "Arcanist's Manasaber",
		method = "SPECIAL",
		itemId = 142436,
		coords = {
			{ m = 680 },
		},
	},
	[213115] = {
		name = "Bloodfang Spider",
		method = "",
		itemId = 137570,
	},
	[213134] = {
		name = "Felblaze Infernal",
		method = "BOSS",
		itemId = 137574,
		chance = 100,
		lockBossName = "Gul'dan",
		blackMarket = true,
		coords = {
			{ m = 680, x = 44.8, y = 60.2 },
		},
		instanceDifficulties = { 14 },
	},
	[213158] = {
		name = "Predatory Bloodgazer",
		method = "SPECIAL",
		itemId = 137577,
	},
	[213163] = {
		name = "Snowfeather Hunter",
		method = "SPECIAL",
		itemId = 137578,
	},
	[213164] = {
		name = "Brilliant Direbeak",
		method = "SPECIAL",
		itemId = 137579,
	},
	[213165] = {
		name = "Viridian Sharptalon",
		method = "SPECIAL",
		itemId = 137580,
	},
	[215545] = {
		name = "Mastercraft Gravewing",
		method = "NPC",
		itemId = 186479,
		coords = {
			{ m = 1961, x = 45.4, y = 78.2 },
		},
	},
	[223018] = {
		name = "Fathom Dweller",
		method = "NPC",
		itemId = 138201,
		coords = {
			{ m = 790, x = 45.2, y = 50.6 },
		},
	},
	[225765] = {
		name = "Leyfeather Hippogryph",
		method = "SPECIAL",
		itemId = 141217,
	},
	[227956] = {
		name = "Arcadian War Turtle",
		method = "",
		itemId = 141713,
	},
	[229376] = {
		name = "Archmage's Prismatic Disc",
		method = "SPECIAL",
	},
	[229377] = {
		name = "High Priest's Lightsworn Seeker",
		method = "SPECIAL",
	},
	[229385] = {
		name = "Ban-lu, Grandmaster's Companion",
		method = "SPECIAL",
		itemId = 142225,
	},
	[229386] = {
		name = "Huntmaster's Loyal Wolfhawk",
		method = "SPECIAL",
		itemId = 142227,
	},
	[229387] = {
		name = "Deathlord's Vilebrood Vanquisher",
		method = "SPECIAL",
		itemId = 142231,
	},
	[229388] = {
		name = "Battlelord's Bloodthirsty War Wyrm",
		method = "SPECIAL",
		itemId = 142232,
	},
	[229417] = {
		name = "Slayer's Felbroken Shrieker",
		method = "SPECIAL",
	},
	[229438] = {
		name = "Huntmaster's Fierce Wolfhawk",
		method = "",
		itemId = 142226,
	},
	[229439] = {
		name = "Huntmaster's Dire Wolfhawk",
		method = "",
		itemId = 142228,
	},
	[229499] = {
		name = "Midnight",
		method = "BOSS",
		itemId = 142236,
		chance = 100,
		lockBossName = "Attumen the Huntsman",
		coords = {
			{ m = 42, x = 46.9, y = 74.7 },
		},
		instanceDifficulties = { 23 },
	},
	[231428] = {
		name = "Smoldering Ember Wyrm",
		method = "BOSS",
		itemId = 142552,
		chance = 20,
		lockBossName = "Nightbane",
		coords = {
			{ m = 42, x = 46.9, y = 74.7 },
		},
		instanceDifficulties = { 23 },
	},
	[231434] = {
		name = "Shadowblade's Murderous Omen",
		method = "SPECIAL",
		itemId = 143493,
	},
	[231435] = {
		name = "Highlord's Golden Charger",
		method = "SPECIAL",
		itemId = 143502,
	},
	[231442] = {
		name = "Farseer's Raging Tempest",
		method = "SPECIAL",
		itemId = 143489,
	},
	[231523] = {
		name = "Shadowblade's Lethal Omen",
		method = "",
		itemId = 143492,
	},
	[231524] = {
		name = "Shadowblade's Baneful Omen",
		method = "",
		itemId = 143491,
	},
	[231525] = {
		name = "Shadowblade's Crimson Omen",
		method = "",
		itemId = 143490,
	},
	[231587] = {
		name = "Highlord's Vengeful Charger",
		method = "",
		itemId = 143503,
	},
	[231588] = {
		name = "Highlord's Vigilant Charger",
		method = "",
		itemId = 143504,
	},
	[231589] = {
		name = "Highlord's Valorous Charger",
		method = "",
		itemId = 143505,
	},
	[232412] = {
		name = "Netherlord's Chaotic Wrathsteed",
		method = "SPECIAL",
	},
	[232519] = {
		name = "Abyss Worm",
		method = "BOSS",
		itemId = 143643,
		chance = 100,
		lockBossName = "Mistress Sassz'ine",
		blackMarket = true,
		coords = {
			{ m = 646, x = 63.8, y = 22.4 },
		},
	},
	[233364] = {
		name = "Leywoven Flying Carpet",
		method = "USE",
		itemId = 143764,
		chance = 20,
		blackMarket = true,
		coords = {
			{ m = 680 },
		},
	},
	[235764] = {
		name = "Darkspore Mana Ray",
		method = "USE",
		itemId = 152843,
		chance = 16,
	},
	[237286] = {
		name = "Dune Scavenger",
		method = "NPC",
		itemId = 163576,
		coords = {
			{ m = 864 },
		},
	},
	[237287] = {
		name = "Alabaster Hyena",
		method = "",
		itemId = 161773,
	},
	[238452] = {
		name = "Netherlord's Brimstone Wrathsteed",
		method = "",
		itemId = 143637,
	},
	[238454] = {
		name = "Netherlord's Accursed Wrathsteed",
		method = "NPC",
		itemId = 142233,
		coords = {
			{ m = 646, x = 44.4, y = 52.4 },
		},
	},
	[239049] = {
		name = "Obsidian Krolusk",
		method = "SPECIAL",
		itemId = 161215,
	},
	[242305] = {
		name = "Sable Ruinstrider",
		method = "",
		itemId = 152791,
	},
	[242874] = {
		name = "Highmountain Elderhorn",
		method = "USE",
		itemId = 147807,
		chance = 20,
		coords = {
			{ m = 650 },
		},
	},
	[242875] = {
		name = "Wild Dreamrunner",
		method = "USE",
		itemId = 147804,
		chance = 20,
		coords = {
			{ m = 641 },
		},
	},
	[242881] = {
		name = "Cloudwing Hippogryph",
		method = "USE",
		itemId = 147806,
		chance = 20,
		coords = {
			{ m = 630 },
		},
	},
	[242882] = {
		name = "Valarjar Stormwing",
		method = "USE",
		itemId = 147805,
		chance = 20,
		blackMarket = true,
		coords = {
			{ m = 634 },
		},
	},
	[243025] = {
		name = "Riddler's Mind-Worm",
		method = "USE",
		itemId = 147835,
	},
	[243651] = {
		name = "Shackled Ur'zul",
		method = "BOSS",
		itemId = 152789,
		chance = 100,
		lockBossName = "Argus the Unmaker",
		blackMarket = true,
		coords = {
			{ m = 885, x = 54.8, y = 62.2 },
		},
		instanceDifficulties = { 16 },
	},
	[243652] = {
		name = "Vile Fiend",
		method = "NPC",
		itemId = 152790,
		chance = 30,
		blackMarket = true,
		coords = {
			{ m = 885, x = 63.2, y = 23.6 },
		},
	},
	[243795] = {
		name = "Leaping Veinseeker",
		method = "NPC",
		itemId = 163575,
		coords = {
			{ m = 863 },
		},
	},
	[244712] = {
		name = "Spectral Pterrorwing",
		method = "",
		itemId = 161664,
	},
	[247402] = {
		name = "Lucid Nightmare",
		method = "USE",
		itemId = 151623,
	},
	[250735] = {
		name = "Bloodgorged Crawg",
		method = "SPECIAL",
		itemId = 163216,
	},
	[253004] = {
		name = "Amethyst Ruinstrider",
		method = "",
		itemId = 152794,
	},
	[253005] = {
		name = "Beryl Ruinstrider",
		method = "",
		itemId = 152795,
	},
	[253006] = {
		name = "Russet Ruinstrider",
		method = "",
		itemId = 152793,
	},
	[253007] = {
		name = "Cerulean Ruinstrider",
		method = "",
		itemId = 152797,
	},
	[253008] = {
		name = "Umber Ruinstrider",
		method = "",
		itemId = 152796,
	},
	[253058] = {
		name = "Maddened Chaosrunner",
		method = "NPC",
		itemId = 152814,
		chance = 30,
		coords = {
			{ m = 2215, x = 23, y = 59 },
		},
	},
	[253087] = {
		name = "Antoran Gloomhound",
		method = "SPECIAL",
		itemId = 152815,
	},
	[253088] = {
		name = "Antoran Charhound",
		method = "BOSS",
		itemId = 152816,
		chance = 100,
		lockBossName = "Felhounds of Sargeras",
		coords = {
			{ m = 885, x = 54.8, y = 62.2 },
		},
	},
	[253106] = {
		name = "Vibrant Mana Ray",
		method = "USE",
		itemId = 152842,
		chance = 16,
	},
	[253107] = {
		name = "Lambent Mana Ray",
		method = "NPC",
		itemId = 152844,
		chance = 30,
		coords = {
			{ m = 882, x = 33.2, y = 47.4 },
		},
	},
	[253108] = {
		name = "Felglow Mana Ray",
		method = "USE",
		itemId = 152841,
		chance = 16,
	},
	[253109] = {
		name = "Scintillating Mana Ray",
		method = "USE",
		itemId = 152840,
		chance = 16,
	},
	[253660] = {
		name = "Biletooth Gnasher",
		method = "NPC",
		itemId = 152903,
		chance = 30,
	},
	[253661] = {
		name = "Crimson Slavermaw",
		method = "NPC",
		itemId = 152905,
		chance = 30,
		coords = {
			{ m = 885, x = 61.4, y = 36.8 },
		},
	},
	[253662] = {
		name = "Acid Belcher",
		method = "NPC",
		itemId = 152904,
		chance = 30,
		coords = {
			{ m = 882, x = 47.4, y = 9 },
		},
	},
	[254069] = {
		name = "Glorious Felcrusher",
		method = "USE",
		itemId = 153042,
		chance = 20,
	},
	[254258] = {
		name = "Blessed Felcrusher",
		method = "USE",
		itemId = 153043,
		chance = 20,
	},
	[254259] = {
		name = "Avenging Felcrusher",
		method = "USE",
		itemId = 153044,
		chance = 20,
	},
	[254811] = {
		name = "Squawks",
		method = "USE",
		itemId = 163586,
		chance = 100,
	},
	[254813] = {
		name = "Sharkbait",
		method = "NPC",
		itemId = 159842,
		chance = 200,
		lockBossName = "Harlan Sweete",
		coords = {
			{ m = 895, x = 84.6, y = 78.9 },
		},
		instanceDifficulties = { 23 },
	},
	[258022] = {
		name = "Lightforged Felcrusher",
		method = "SPECIAL",
		itemId = 155656,
	},
	[258060] = {
		name = "Highmountain Thunderhoof",
		method = "SPECIAL",
		itemId = 155662,
	},
	[258845] = {
		name = "Nightborne Manasaber",
		method = "SPECIAL",
		itemId = 156487,
	},
	[259202] = {
		name = "Starcursed Voidstrider",
		method = "SPECIAL",
		itemId = 156486,
	},
	[259213] = {
		name = "Admiralty Stallion",
		method = "",
		itemId = 161911,
	},
	[259740] = {
		name = "Green Marsh Hopper",
		method = "",
		itemId = 163183,
	},
	[259741] = {
		name = "Honeyback Harvester",
		method = "SPECIAL",
		itemId = 170069,
	},
	[260172] = {
		name = "Dapple Gray",
		method = "",
		itemId = 161912,
	},
	[260173] = {
		name = "Smoky Charger",
		method = "",
		itemId = 161910,
	},
	[260174] = {
		name = "Terrified Pack Mule",
		method = "NPC",
		itemId = 163574,
		coords = {
			{ m = 896 },
		},
	},
	[260175] = {
		name = "Goldenmane",
		method = "NPC",
		itemId = 163573,
		coords = {
			{ m = 942 },
		},
	},
	[261395] = {
		name = "The Hivemind",
		method = "NPC",
		itemId = 156798,
	},
	[263707] = {
		name = "Zandalari Direhorn",
		method = "SPECIAL",
		itemId = 157870,
	},
	[266058] = {
		name = "Tomb Stalker",
		method = "BOSS",
		itemId = 159921,
		chance = 200,
		lockBossName = "Dazar, The First King",
		coords = {
			{ m = 862, x = 37.8, y = 39.0 },
		},
		instanceDifficulties = { 23 },
	},
	[266925] = {
		name = "Siltwing Albatross",
		method = "",
		itemId = 166745,
	},
	[267270] = {
		name = "Kua'fon",
		method = "SPECIAL",
		itemId = 159146,
	},
	[267274] = {
		name = "Mag'har Direwolf",
		method = "SPECIAL",
		itemId = 161330,
	},
	[271646] = {
		name = "Dark Iron Core Hound",
		method = "SPECIAL",
		itemId = 161331,
	},
	[273541] = {
		name = "Underrot Crawg",
		method = "BOSS",
		itemId = 160829,
		chance = 200,
		lockBossName = "Unbound Abomination",
		coords = {
			{ m = 863, x = 51.9, y = 65.8 },
		},
		instanceDifficulties = { 23 },
	},
	[275623] = {
		name = "Nazjatar Blood Serpent",
		method = "NPC",
		itemId = 161479,
		coords = {
			{ m = 1355, x = 51.8, y = 53.4 },
		},
	},
	[275837] = {
		name = "Cobalt Pterrordax",
		method = "",
		itemId = 161665,
	},
	[275838] = {
		name = "Captured Swampstalker",
		method = "",
		itemId = 161666,
	},
	[275840] = {
		name = "Voldunai Dunescraper",
		method = "",
		itemId = 161667,
	},
	[275841] = {
		name = "Expedition Bloodswarmer",
		method = "",
		itemId = 161774,
	},
	[275859] = {
		name = "Dusky Waycrest Gryphon",
		method = "",
		itemId = 161908,
	},
	[275866] = {
		name = "Stormsong Coastwatcher",
		method = "",
		itemId = 161909,
	},
	[275868] = {
		name = "Proudmoore Sea Scout",
		method = "",
		itemId = 161879,
	},
	[278979] = {
		name = "Surf Jelly",
		method = "USE",
		itemId = 163585,
		chance = 100,
	},
	[279454] = {
		name = "Conqueror's Scythemaw",
		method = "SPECIAL",
		itemId = 163577,
	},
	[279456] = {
		name = "Highland Mustang",
		method = "NPC",
		itemId = 163579,
		chance = 33,
		coords = {
			{ m = 14, x = 52.4, y = 57.6 },
		},
	},
	[279457] = {
		name = "Broken Highland Mustang",
		method = "NPC",
		itemId = 163578,
		chance = 33,
		coords = {
			{ m = 14, x = 47.4, y = 41.2 },
		},
	},
	[279466] = {
		name = "Twilight Avenger",
		method = "USE",
		itemId = 163584,
		chance = 100,
	},
	[279467] = {
		name = "Craghorn Chasm-Leaper",
		method = "USE",
		itemId = 163583,
		chance = 100,
	},
	[279469] = {
		name = "Qinsho's Eternal Hound",
		method = "USE",
		itemId = 163582,
		chance = 100,
	},
	[279474] = {
		name = "Palehide Direhorn",
		method = "",
		itemId = 163589,
	},
	[279569] = {
		name = "Swift Albino Raptor",
		method = "NPC",
		itemId = 163644,
		chance = 33,
		coords = {
			{ m = 14, x = 64.8, y = 71.6 },
		},
	},
	[279608] = {
		name = "Lil' Donkey",
		method = "NPC",
		itemId = 163646,
		chance = 33,
		coords = {
			{ m = 14, x = 27, y = 56.4 },
		},
	},
	[279611] = {
		name = "Skullripper",
		method = "NPC",
		itemId = 163645,
		chance = 33,
		coords = {
			{ m = 14, x = 56.2, y = 46.6 },
		},
	},
	[279868] = {
		name = "Witherbark Direwing",
		method = "NPC",
		itemId = 163706,
		chance = 33,
		coords = {
			{ m = 14, x = 67, y = 61.6 },
		},
	},
	[282682] = {
		name = "Kul Tiran Charger",
		method = "SPECIAL",
		itemId = 164762,
	},
	[288438] = {
		name = "Blackpaw",
		method = "NPC",
		itemId = 166438,
		chance = 20,
		coords = {
			{ m = 62, x = 49.4, y = 24.8 },
		},
	},
	[288495] = {
		name = "Ashenvale Chimaera",
		method = "NPC",
		itemId = 166432,
		chance = 20,
		coords = {
			{ m = 62, x = 56.4, y = 30.8 },
		},
	},
	[288499] = {
		name = "Frightened Kodo",
		method = "NPC",
		itemId = 166433,
		coords = {
			{ m = 62, x = 38, y = 65.6 },
		},
	},
	[288503] = {
		name = "Umber Nightsaber",
		method = "NPC",
		itemId = 166803,
		chance = 20,
		coords = {
			{ m = 62, x = 63.2, y = 20 },
		},
	},
	[288505] = {
		name = "Kaldorei Nightsaber",
		method = "NPC",
		itemId = 166437,
		chance = 20,
		coords = {
			{ m = 62, x = 39.8, y = 32.8 },
		},
	},
	[288506] = {
		name = "Sandy Nightsaber",
		method = "",
		itemId = 166436,
	},
	[288587] = {
		name = "Blue Marsh Hopper",
		method = "",
		itemId = 166442,
	},
	[288589] = {
		name = "Yellow Marsh Hopper",
		method = "",
		itemId = 166443,
	},
	[288711] = {
		name = "Saltwater Seahorse",
		method = "",
		itemId = 166471,
	},
	[288712] = {
		name = "Stonehide Elderhorn",
		method = "USE",
		itemId = 166470,
		chance = 100,
	},
	[288714] = {
		name = "Bloodthirsty Dreadwing",
		method = "",
		itemId = 166469,
	},
	[288720] = {
		name = "Bloodgorged Hunter",
		method = "USE",
		itemId = 166468,
		chance = 100,
	},
	[288721] = {
		name = "Island Thunderscale",
		method = "USE",
		itemId = 166467,
		chance = 100,
	},
	[288722] = {
		name = "Risen Mare",
		method = "USE",
		itemId = 166466,
		chance = 100,
	},
	[288735] = {
		name = "Rubyshell Krolusk",
		method = "",
		itemId = 166464,
	},
	[288736] = {
		name = "Azureshell Krolusk",
		method = "",
		itemId = 166465,
	},
	[288740] = {
		name = "Priestess' Moonsaber",
		method = "",
		itemId = 166463,
	},
	[289083] = {
		name = "G.M.O.D.",
		method = "BOSS",
		itemId = 166518,
		chance = 100,
		lockBossName = "Lady Jaina Proudmoore",
		coords = {
			{ m = 862, x = 54.3, y = 29.5 },
		},
		instanceDifficulties = { 14 },
	},
	[289101] = {
		name = "Dazar'alor Windreaver",
		method = "SPECIAL",
		itemId = 166539,
	},
	[289555] = {
		name = "Glacial Tidestorm",
		method = "BOSS",
		itemId = 166705,
		chance = 100,
		lockBossName = "Lady Jaina Proudmoore",
		coords = {
			{ m = 862, x = 54.3, y = 29.5 },
		},
		instanceDifficulties = { 16 },
	},
	[290328] = {
		name = "Wonderwing 2.0",
		method = "SPECIAL",
		itemId = 169162,
	},
	[290718] = {
		name = "Aerial Unit R-21/X",
		method = "NPC",
		itemId = 168830,
	},
	[291492] = {
		name = "Rusty Mechanocrawler",
		method = "NPC",
		itemId = 168823,
		chance = 333,
		coords = {
			{ m = 1462, x = 52, y = 41.4, n = "Arachnoid Harvester", v = 3570 },
		},
	},
	[291538] = {
		name = "Unshackled Waveray",
		method = "",
		itemId = 167170,
	},
	[292407] = {
		name = "Ankoan Waveray",
		method = "",
		itemId = 167167,
	},
	[292419] = {
		name = "Azshari Bloatray",
		method = "SPECIAL",
		itemId = 167171,
	},
	[294038] = {
		name = "Royal Snapdragon",
		method = "USE",
		itemId = 169198,
		chance = 19,
		coords = {
			{ m = 1355 },
		},
	},
	[294039] = {
		name = "Snapback Scuttler",
		method = "SPECIAL",
		itemId = 169194,
	},
	[294143] = {
		name = "X-995 Mechanocat",
		method = "SPECIAL",
		itemId = 167751,
	},
	[295386] = {
		name = "Ironclad Frostclaw",
		method = "SPECIAL",
		itemId = 168056,
	},
	[295387] = {
		name = "Bloodflank Charger",
		method = "SPECIAL",
		itemId = 168055,
	},
	[296788] = {
		name = "Mechacycle Model W",
		method = "SPECIAL",
		itemId = 168329,
	},
	[297157] = {
		name = "Junkheap Drifter",
		method = "NPC",
		itemId = 168370,
		chance = 200,
		coords = {
			{ m = 1462, x = 65, y = 77.4 },
		},
	},
	[297560] = {
		name = "Child of Torcali",
		method = "SPECIAL",
		itemId = 168408,
	},
	[298367] = {
		name = "Mollie",
		method = "SPECIAL",
		itemId = 174842,
		chance = 100,
		lockBossName = "Dunegorger Kraulok",
		groupSize = 3,
		coords = {
			{ m = 864, x = 44, y = 55.4 },
		},
	},
	[299158] = {
		name = "Mechagon Peacekeeper",
		method = "NPC",
		itemId = 168826,
		chance = 200,
		lockBossName = "HK-8 Aerial Oppression Unit",
		coords = {
			{ m = 1462, x = 72.0, y = 36.9 },
		},
		instanceDifficulties = { 23 },
	},
	[299159] = {
		name = "Scrapforged Mechaspider",
		method = "SPECIAL",
		itemId = 168827,
	},
	[299170] = {
		name = "Rustbolt Resistor",
		method = "",
		itemId = 168829,
	},
	[300146] = {
		name = "Snapdragon Kelpstalker",
		method = "SPECIAL",
		itemId = 169199,
	},
	[300147] = {
		name = "Deepcoral Snapdragon",
		method = "SPECIAL",
		itemId = 169200,
	},
	[300149] = {
		name = "Silent Glider",
		method = "NPC",
		itemId = 169163,
		chance = 200,
		coords = {
			{ m = 1355, x = 53.8, y = 42.2, n = "Soundless" },
			{ m = 1355, x = 54.7, y = 50.4, n = "Soundless" },
			{ m = 1355, x = 57.6, y = 51.7, n = "Soundless" },
			{ m = 1355, x = 58.1, y = 42.0, n = "Soundless" },
			{ m = 1355, x = 60.1, y = 47.8, n = "Soundless" },
			{ m = 1355, x = 62.4, y = 59.5, n = "Soundless" },
			{ m = 1355, x = 64.7, y = 51.6, n = "Soundless" },
		},
	},
	[300150] = {
		name = "Fabious",
		method = "SPECIAL",
		itemId = 169201,
		coords = {
			{ m = 1355, x = 27.0, y = 30.8, n = "Fabious (west)" },
			{ m = 1355, x = 38.4, y = 11.2, n = "Fabious (north)" },
			{ m = 1355, x = 48.3, y = 85.4, n = "Fabious (south)" },
			{ m = 1355, x = 75.8, y = 52.4, n = "Fabious (south-east)" },
		},
	},
	[300151] = {
		name = "Inkscale Deepseeker",
		method = "",
		itemId = 169203,
	},
	[300153] = {
		name = "Crimson Tidestallion",
		method = "SPECIAL",
		itemId = 169202,
	},
	[305182] = {
		name = "Black Serpent of N'Zoth",
		method = "SPECIAL",
		itemId = 174654,
	},
	[305592] = {
		name = "Mechagon Mechanostrider",
		method = "SPECIAL",
		itemId = 174067,
	},
	[306423] = {
		name = "Caravan Hyena",
		method = "SPECIAL",
		itemId = 174066,
	},
	[308814] = {
		name = "Ny'alotha Allseer",
		method = "BOSS",
		itemId = 174872,
		chance = 100,
		lockBossName = "N'Zoth the Corruptor",
		coords = {
			{ m = 1530, x = 15.0, y = 55.0 },
		},
		instanceDifficulties = { 16 },
	},
	[312751] = {
		name = "Clutch of Ha-Li",
		method = "NPC",
		itemId = 173887,
		chance = 33,
		coords = {
			{ m = 390, x = 49.1, y = 53.5 },
			{ m = 1530, x = 29.5, y = 38.0 },
		},
	},
	[312753] = {
		name = "Hopecrusher Gargon",
		method = "NPC",
		itemId = 180581,
		chance = 100,
		coords = {
			{ m = 1525, x = 52, y = 52 },
		},
	},
	[312754] = {
		name = "Battle Gargon Vrednic",
		method = "SPECIAL",
		itemId = 180948,
	},
	[312759] = {
		name = "Dreamlight Runestag",
		method = "SPECIAL",
		itemId = 180263,
	},
	[312761] = {
		name = "Enchanted Dreamlight Runestag",
		method = "SPECIAL",
		itemId = 180721,
	},
	[312762] = {
		name = "Mawsworn Soulhunter",
		method = "NPC",
		itemId = 184167,
		chance = 50,
		coords = {
			{ m = 1543, x = 53.4, y = 79.2 },
		},
	},
	[312763] = {
		name = "Darkwarren Hardshell",
		method = "SPECIAL",
		itemId = 183052,
	},
	[312765] = {
		name = "Sundancer",
		method = "NPC",
		itemId = 180773,
		coords = {
			{ m = 1533, x = 60, y = 93.4 },
		},
	},
	[312767] = {
		name = "Swift Gloomhoof",
		method = "NPC",
		itemId = 180728,
		coords = {
			{ m = 1565, x = 57.4, y = 50.2 },
		},
	},
	[312776] = {
		name = "Chittering Animite",
		method = "SPECIAL",
		itemId = 183617,
	},
	[312777] = {
		name = "Silvertip Dredwing",
		method = "SPECIAL",
		itemId = 181316,
	},
	[315014] = {
		name = "Ivory Cloud Serpent",
		method = "NPC",
		itemId = 174752,
		coords = {
			{ m = 1530, x = 12.0, y = 34.0 },
			{ m = 390, x = 3.6, y = 61.8 },
		},
	},
	[315427] = {
		name = "Rajani Warserpent",
		method = "VENDOR",
		itemId = 174649,
		coords = {
			{ m = 390 },
			{ m = 1530, x = 44.4, y = 75.2 },
		},
	},
	[315847] = {
		name = "Drake of the Four Winds",
		method = "NPC",
		itemId = 174641,
		chance = 33,
		coords = {
			-- Amathet assault, present-day (N'Zoth) Uldum = UiMapID 1527, not Cata Uldum (249)
			{ m = 1527, x = 73.8, y = 83.4 },
		},
	},
	[315987] = {
		name = "Mail Muncher",
		method = "SPECIAL",
		itemId = 174653,
		chance = 100,
		coords = {
			{ m = 2404, x = 49.4, y = 86.4 },
		},
	},
	[316275] = {
		name = "Waste Marauder",
		method = "NPC",
		itemId = 174753,
		chance = 33,
		coords = {
			-- Rotfeaster, up only during the Amathet assault.  Present-day
			-- (N'Zoth) Uldum = UiMapID 1527, not Cata Uldum (249)
			{ m = 1527, x = 68.2, y = 32.0 },
		},
	},
	[316276] = {
		name = "Wastewander Skyterror",
		method = "",
		itemId = 174754,
	},
	[316337] = {
		name = "Malevolent Drone",
		method = "NPC",
		itemId = 174769,
		chance = 100,
		coords = {
			-- Aqir assault, present-day (N'Zoth) Uldum = UiMapID 1527, not Cata Uldum (249)
			{ m = 1527, x = 30.4, y = 49.4 },
		},
	},
	[316339] = {
		name = "Shadowbarb Drone",
		method = "SPECIAL",
		itemId = 174771,
	},
	[316340] = {
		name = "Wicked Swarmer",
		method = "",
		itemId = 174770,
	},
	[316343] = {
		name = "Wriggling Parasite",
		method = "SPECIAL",
		itemId = 174861,
	},
	[316493] = {
		name = "Elusive Quickhoof",
		method = "NPC",
		itemId = 174860,
		coords = {
			{ m = 864 },
		},
	},
	[316722] = {
		name = "Ren's Stalwart Hound",
		method = "NPC",
		itemId = 174841,
		chance = 33,
		coords = {
			{ m = 390, x = 8.8, y = 35.6 },
			{ m = 1530, x = 12.1, y = 30.9 },
		},
	},
	[316723] = {
		name = "Xinlao",
		method = "NPC",
		itemId = 174840,
		chance = 33,
		coords = {
			{ m = 390, x = 33.4, y = 67.4 },
			{ m = 1530, x = 34.1, y = 68.0 },
		},
	},
	[316802] = {
		name = "Springfur Alpaca",
		method = "SPECIAL",
		itemId = 174859,
	},
	[327405] = {
		name = "Colossal Slaughterclaw",
		method = "USE",
		itemId = 182081,
		chance = 20,
		coords = {
			{ m = 1536 },
		},
	},
	[332244] = {
		name = "Wakener's Runestag",
		method = "SPECIAL",
		itemId = 180414,
	},
	[332245] = {
		name = "Winterborn Runestag",
		method = "SPECIAL",
		itemId = 180415,
	},
	[332247] = {
		name = "Enchanted Wakener's Runestag",
		method = "SPECIAL",
		itemId = 180723,
	},
	[332248] = {
		name = "Enchanted Winterborn Runestag",
		method = "SPECIAL",
		itemId = 180724,
	},
	[332252] = {
		name = "Shimmermist Runner",
		method = "SPECIAL",
		itemId = 180727,
		coords = {
			{ m = 1565, x = 31, y = 55 },
		},
	},
	[332455] = {
		name = "War-Bred Tauralus",
		method = "SPECIAL",
		itemId = 182077,
	},
	[332456] = {
		name = "Plaguerot Tauralus",
		method = "SPECIAL",
		itemId = 182076,
	},
	[332457] = {
		name = "Bonehoof Tauralus",
		method = "NPC",
		itemId = 182075,
		chance = 100,
		coords = {
			{ m = 1536, x = 44, y = 50.4 },
		},
	},
	[332460] = {
		name = "Chosen Tauralus",
		method = "SPECIAL",
		itemId = 182074,
	},
	[332462] = {
		name = "Armored War-Bred Tauralus",
		method = "SPECIAL",
		itemId = 181822,
	},
	[332466] = {
		name = "Armored Bonehoof Tauralus",
		method = "NPC",
		itemId = 181815,
		chance = 100,
		coords = {
			{ m = 1536, x = 50.2, y = 48.6 },
		},
	},
	[332467] = {
		name = "Armored Chosen Tauralus",
		method = "SPECIAL",
		itemId = 181820,
	},
	[332478] = {
		name = "Blisterback Bloodtusk",
		method = "NPC",
		itemId = 182085,
		chance = 33,
		coords = {
			{ m = 1536, x = 33.6, y = 80.6, n = "Warbringer Mal'Korak" },
		},
	},
	[332480] = {
		name = "Gorespine",
		method = "NPC",
		itemId = 182084,
		chance = 50,
		coords = {
			{ m = 1536, x = 65.4, y = 35.2 },
		},
	},
	[332882] = {
		name = "Horrid Dredwing",
		method = "NPC",
		itemId = 180461,
		chance = 100,
		coords = {
			{ m = 1525, x = 45.4, y = 78.2 },
		},
	},
	[332904] = {
		name = "Harvester's Dredwing",
		method = "USE",
		itemId = 185996,
		chance = 25,
		coords = {
			{ m = 1543 },
		},
	},
	[332905] = {
		name = "Endmire Flyer",
		method = "NPC",
		itemId = 180582,
		chance = 100,
		coords = {
			{ m = 1525, x = 62.4, y = 46.8 },
		},
	},
	[332923] = {
		name = "Inquisition Gargon",
		method = "SPECIAL",
		itemId = 182954,
	},
	[332927] = {
		name = "Sinfall Gargon",
		method = "SPECIAL",
		itemId = 183715,
	},
	[332932] = {
		name = "Crypt Gargon",
		method = "SPECIAL",
		itemId = 180945,
	},
	[332949] = {
		name = "Desire's Battle Gargon",
		method = "SPECIAL",
		itemId = 182209,
	},
	[333021] = {
		name = "Gravestone Battle Armor",
		method = "SPECIAL",
		itemId = 182332,
	},
	[333023] = {
		name = "Silessa's Battle Harness",
		method = "NPC",
		itemId = 183798,
		chance = 100,
		coords = {
			{ m = 1525 },
		},
	},
	[333027] = {
		name = "Loyal Gorger",
		method = "SPECIAL",
		itemId = 182589,
		coords = {
			{ m = 1525, x = 57.5, y = 39.8 },
		},
	},
	[334352] = {
		name = "Wildseed Cradle",
		method = "SPECIAL",
		itemId = 180731,
		coords = {
			{ m = 1565, x = 36.7, y = 55.3 },
		},
	},
	[334364] = {
		name = "Spinemaw Gladechewer",
		method = "NPC",
		itemId = 180725,
		coords = {
			{ m = 1565, x = 26.6, y = 55.2 },
		},
	},
	[334365] = {
		name = "Pale Acidmaw",
		method = "SPECIAL",
		itemId = 180726,
	},
	[334366] = {
		name = "Wild Glimmerfur Prowler",
		method = "NPC",
		itemId = 180730,
		chance = 100,
		coords = {
			{ m = 1565, x = 29.4, y = 55.8 },
		},
	},
	[334382] = {
		name = "Phalynx of Loyalty",
		method = "SPECIAL",
		itemId = 180761,
	},
	[334386] = {
		name = "Phalynx of Humility",
		method = "SPECIAL",
		itemId = 180762,
	},
	[334391] = {
		name = "Phalynx of Courage",
		method = "SPECIAL",
		itemId = 180763,
	},
	[334403] = {
		name = "Eternal Phalynx of Purity",
		method = "SPECIAL",
		itemId = 180765,
	},
	[334406] = {
		name = "Eternal Phalynx of Courage",
		method = "SPECIAL",
		itemId = 180766,
	},
	[334408] = {
		name = "Eternal Phalynx of Loyalty",
		method = "SPECIAL",
		itemId = 180767,
	},
	[334409] = {
		name = "Eternal Phalynx of Humility",
		method = "SPECIAL",
		itemId = 180768,
	},
	[334433] = {
		name = "Silverwind Larion",
		method = "SPECIAL",
		itemId = 180772,
		coords = {
			{ m = 1533, x = 53, y = 88 },
		},
	},
	[336036] = {
		name = "Marrowfang",
		method = "BOSS",
		itemId = 181819,
		chance = 100,
		lockBossName = "Nalthor the Rimebinder",
		coords = {
			{ m = 1533, x = 39.2, y = 38.6 },
		},
		instanceDifficulties = { 23 },
	},
	[336038] = {
		name = "Chewed Reins of the Callow Flayedwing",
		method = "SPECIAL",
		itemId = 181818,
		coords = {
			{ m = 1536, x = 58, y = 74 },
		},
	},
	[336039] = {
		name = "Gruesome Flayedwing",
		method = "SPECIAL",
		itemId = 181300,
	},
	[336041] = {
		name = "Bonesewn Fleshroc",
		method = "USE",
		itemId = 182078,
	},
	[336042] = {
		name = "Hulking Deathroc",
		method = "NPC",
		itemId = 182079,
		chance = 33,
		coords = {
			{ m = 1536, x = 58.6, y = 74.2, n = "Violet Mistake", v = 4492 },
		},
	},
	[336045] = {
		name = "Predatory Plagueroc",
		method = "NPC",
		itemId = 182080,
		chance = 33,
		coords = {
			{ m = 1536, x = 31.4, y = 35.4 },
		},
	},
	[336064] = {
		name = "Dauntless Duskrunner",
		method = "SPECIAL",
		itemId = 181317,
	},
	[339588] = {
		name = "Blanchy's Reins",
		method = "NPC",
		itemId = 182614,
		coords = {
			{ m = 1525, x = 63.1, y = 43.1 },
		},
	},
	[339632] = {
		name = "Arboreal Gulper",
		method = "NPC",
		itemId = 182650,
	},
	[341766] = {
		name = "Warstitched Darkhound",
		method = "SPECIAL",
		itemId = 183615,
	},
	[341776] = {
		name = "Highwind Darkmane",
		method = "SPECIAL",
		itemId = 183618,
	},
	[342335] = {
		name = "Ascended Skymane",
		method = "NPC",
		itemId = 183741,
		chance = 500,
		coords = {
			{ m = 1533, x = 33.2, y = 56.6 },
		},
	},
	[342666] = {
		name = "Amber Ardenmoth",
		method = "USE",
		itemId = 183800,
		chance = 20,
		coords = {
			{ m = 1565 },
		},
	},
	[342680] = {
		name = "Deepstar Aurelid",
		method = "NPC",
		itemId = 187676,
		chance = 100,
		coords = {
			{ m = 1970, x = 51.4, y = 74.2 },
		},
	},
	[344228] = {
		name = "Battle-Bound Warhound",
		method = "NPC",
		itemId = 184062,
		chance = 100,
		coords = {
			{ m = 1536, x = 50.7, y = 47.4, n = "Theater of Pain" },
		},
	},
	[344574] = {
		name = "Bulbous Necroray",
		method = "USE",
		itemId = 184160,
		chance = 3,
		coords = {
			{ m = 1536 },
		},
	},
	[344575] = {
		name = "Pestilent Necroray",
		method = "USE",
		itemId = 184162,
		chance = 3,
		coords = {
			{ m = 1536 },
		},
	},
	[344576] = {
		name = "Infested Necroray",
		method = "USE",
		itemId = 184161,
		chance = 3,
		coords = {
			{ m = 1536 },
		},
	},
	[344577] = {
		name = "Bound Shadehound",
		method = "SPECIAL",
		itemId = 184168,
		coords = {
			{ m = 1543 },
		},
	},
	[346141] = {
		name = "Slime Serpent",
		method = "NPC",
	},
	[347250] = {
		name = "Lord of the Corpseflies",
		method = "NPC",
		itemId = 186489,
		coords = {
			{ m = 1961, x = 59.4, y = 42.4 },
		},
	},
	[347536] = {
		name = "Tamed Mauler",
		method = "USE",
		itemId = 186641,
		chance = 20,
		coords = {
			{ m = 1961 },
		},
	},
	[347810] = {
		name = "Beryl Shardhide",
		method = "USE",
		itemId = 186644,
		chance = 8,
		coords = {
			{ m = 1543 },
		},
	},
	[350219] = {
		name = "Magmashell",
		method = "SPECIAL",
		itemId = 192777,
		coords = {
			{ m = 2022, x = 71.8, y = 24.4 },
		},
	},
	[351195] = {
		name = "Vengeance",
		method = "BOSS",
		itemId = 186642,
		chance = 100,
		lockBossName = "Sylvanas Windrunner",
		coords = {
			{ m = 1543, x = 70.0, y = 32.0 },
		},
		instanceDifficulties = { 16 },
	},
	[352309] = {
		name = "Hand of Bahmethra",
		method = "USE",
		itemId = 185973,
		chance = 50,
		coords = {
			{ m = 1543 },
		},
	},
	[352441] = {
		name = "Wild Hunt Legsplitter",
		method = "USE",
		itemId = 186000,
		chance = 25,
		coords = {
			{ m = 1543 },
		},
	},
	[352742] = {
		name = "Undying Darkhound",
		method = "USE",
		itemId = 186103,
		chance = 25,
		coords = {
			{ m = 1543 },
		},
	},
	[353263] = {
		name = "Cartel Master's Gearglider",
		method = "NPC",
		itemId = 186638,
		chance = 50,
		lockBossName = "So'leah",
		coords = {
			{ m = 1670, x = 60.0, y = 44.0 },
		},
		instanceDifficulties = { 23 },
	},
	[353856] = {
		name = "Ardenweald Wilderling Harness",
		method = "SPECIAL",
		itemId = 186493,
	},
	[353859] = {
		name = "Summer Wilderling",
		method = "NPC",
		itemId = 186492,
		coords = {
			{ m = 1961, x = 33.2, y = 39.4 },
		},
	},
	[353872] = {
		name = "Sinfall Gravewing",
		method = "SPECIAL",
		itemId = 186476,
	},
	[353875] = {
		name = "Elysian Aquilon",
		method = "SPECIAL",
		itemId = 186482,
	},
	[353877] = {
		name = "Forsworn Aquilon",
		method = "NPC",
		itemId = 186483,
	},
	[353883] = {
		name = "Maldraxxian Corpsefly Harness",
		method = "SPECIAL",
		itemId = 186487,
	},
	[353885] = {
		name = "Battlefield Swarmer Harness",
		method = "SPECIAL",
		itemId = 186490,
	},
	[354351] = {
		name = "Sanctum Gloomcharger",
		method = "BOSS",
		itemId = 186656,
		chance = 100,
		lockBossName = "The Nine",
		coords = {
			{ m = 1543, x = 70.0, y = 32.0 },
		},
		instanceDifficulties = { 14 },
	},
	[354352] = {
		name = "Soulbound Gloomcharger",
		method = "USE",
		itemId = 186657,
		chance = 8,
		coords = {
			{ m = 1543 },
		},
	},
	[354353] = {
		name = "Fallen Charger",
		method = "NPC",
		itemId = 186659,
		chance = 7,
		coords = {
			{ m = 1543, x = 16.4, y = 49.6 },
		},
	},
	[354354] = {
		name = "Nilganihmaht Control Ring",
		method = "SPECIAL",
		itemId = 186713,
		coords = {
			{ m = 1543 },
		},
	},
	[354357] = {
		name = "Crimson Shardhide",
		method = "NPC",
		itemId = 186645,
		chance = 100,
		coords = {
			{ m = 1961, x = 44.4, y = 29.4 },
		},
	},
	[354358] = {
		name = "Darkmaul",
		method = "SPECIAL",
		itemId = 186646,
		coords = {
			{ m = 1961 },
		},
	},
	[354359] = {
		name = "Fierce Razorwing",
		method = "USE",
		itemId = 186649,
		chance = 8,
		coords = {
			{ m = 1543 },
		},
	},
	[354360] = {
		name = "Garnet Razorwing",
		method = "NPC",
		itemId = 186652,
		chance = 100,
		coords = {
			{ m = 1961, x = 55.4, y = 67.4 },
		},
	},
	[354361] = {
		name = "Dusklight Razorwing",
		method = "SPECIAL",
		itemId = 186651,
		coords = {
			{ m = 1961 },
		},
	},
	[354362] = {
		name = "Reins of the Wanderer",
		method = "SPECIAL",
		itemId = 186643,
		coords = {
			{ m = 1961 },
		},
	},
	[356501] = {
		name = "Rampaging Mauler",
		method = "NPC",
		itemId = 187183,
		chance = 50,
		coords = {
			{ m = 1961, x = 44.4, y = 29.4 },
		},
	},
	[359622] = {
		name = "Liberated Slyvern",
		method = "NPC",
		itemId = 201440,
		chance = 50,
		coords = {
			{ m = 2024, x = 25.8, y = 46 },
		},
	},
	[363136] = {
		name = "Sturdy Soulsteel Mawrat Harness",
		method = "SPECIAL",
		itemId = 188696,
	},
	[363178] = {
		name = "Colossal Umbrahide Mawrat",
		method = "NPC",
		itemId = 188700,
		chance = 100,
		coords = {
			{ m = 1751 },
		},
	},
	[363297] = {
		name = "Sturdy Gilded Mawrat Harness",
		method = "SPECIAL",
		itemId = 188736,
	},
	[363701] = {
		name = "Patient Bufonid",
		method = "USE",
		itemId = 188808,
		coords = {
			{ m = 1970 },
		},
	},
	[342671] = {
		name = "Pale Regal Cervid",
		method = "USE",
		itemId = 187639,
	},
	[359277] = {
		name = "Reins of the Sundered Zerethsteed",
		method = "USE",
		itemId = 187641,
		coords = {
			{ m = 1970, x = 60.5, y = 30.5 },
		},
	},
	[359278] = {
		name = "Deathrunner",
		method = "USE",
		itemId = 187638,
	},
	[342678] = {
		name = "Vespoid Flutterer",
		method = "USE",
		itemId = 187660,
		coords = {
			{ m = 1970, x = 50.3, y = 27 },
		},
	},
	[359364] = {
		name = "Bronzewing Vespoid",
		method = "USE",
		itemId = 187663,
		coords = {
			{ m = 1970, x = 50.6, y = 31.8 },
		},
	},
	[359366] = {
		name = "Buzz",
		method = "USE",
		itemId = 187665,
		coords = {
			{ m = 1970, x = 42, y = 34.2 },
			{ m = 1970, x = 53.4, y = 25.8 },
			{ m = 1970, x = 52.8, y = 45.8 },
			{ m = 1970, x = 50.3, y = 41.2 },
			{ m = 1970, x = 64.3, y = 63.4 },
		},
	},
	[359367] = {
		name = "Forged Spiteflyer",
		method = "USE",
		itemId = 187664,
		coords = {
			{ m = 1970, x = 53.3, y = 25.6 },
		},
	},
	[342668] = {
		name = "Desertwing Hunter",
		method = "USE",
		itemId = 187666,
		coords = {
			{ m = 1970, x = 62, y = 43.5 },
		},
	},
	[359372] = {
		name = "Mawdapted Raptora",
		method = "USE",
		itemId = 187667,
	},
	[359373] = {
		name = "Raptora Swooper",
		method = "USE",
		itemId = 187668,
		coords = {
			{ m = 1970, x = 65.7, y = 35.9 },
			{ m = 1970, x = 67.4, y = 40.1 },
		},
	},
	[359401] = {
		name = "Genesis Crawler",
		method = "USE",
		itemId = 187677,
		coords = {
			{ m = 1970, x = 31.5, y = 50.3 },
		},
	},
	[359402] = {
		name = "Tarachnid Creeper",
		method = "USE",
		itemId = 187678,
		coords = {
			{ m = 1970, x = 62.8, y = 22 },
		},
	},
	[359403] = {
		name = "Ineffable Skitterer",
		method = "USE",
		itemId = 187679,
		coords = {
			{ m = 1970, x = 34.9, y = 48.7 },
		},
	},
	[359413] = {
		name = "Goldplate Bufonid",
		method = "USE",
		itemId = 187683,
	},
	[363703] = {
		name = "Prototype Leaper",
		method = "USE",
		itemId = 188809,
		coords = {
			{ m = 1970, x = 67, y = 69.4 },
		},
	},
	[363706] = {
		name = "Russet Bufonid",
		method = "USE",
		itemId = 188810,
	},
	[359230] = {
		name = "Curious Crystalsniffer",
		method = "USE",
		itemId = 187630,
	},
	[359231] = {
		name = "Darkened Vombata",
		method = "USE",
		itemId = 187631,
		coords = {
			{ m = 1970, x = 64.1, y = 35.6 },
		},
	},
	[359232] = {
		name = "Adorned Vombata",
		method = "USE",
		itemId = 187632,
		coords = {
			{ m = 1970, x = 37.1, y = 78.3 },
		},
	},
	[346719] = {
		name = "Serenade",
		method = "USE",
		itemId = 187669,
	},
	[359376] = {
		name = "Bronze Helicid",
		method = "USE",
		itemId = 187670,
	},
	[359377] = {
		name = "Unsuccessful Prototype Fleetpod",
		method = "USE",
		itemId = 187671,
		coords = {
			{ m = 1970, x = 47.7, y = 34.5 },
		},
	},
	[359378] = {
		name = "Scarlet Helicid",
		method = "USE",
		itemId = 187672,
		coords = {
			{ m = 1970, x = 47.7, y = 9.5 },
		},
	},
	[367673] = {
		name = "Heartbond Lupine",
		method = "USE",
		itemId = 190580,
		coords = {
			{ m = 1970, x = 51.8, y = 62.7 },
		},
	},
	[368105] = {
		name = "Colossal Plaguespew Mawrat",
		method = "NPC",
		itemId = 190765,
		chance = 100,
		coords = {
			{ m = 1970, x = 63.2, y = 25.4 },
		},
	},
	[368128] = {
		name = "Colossal Wraithbound Mawrat",
		method = "SPECIAL",
		itemId = 190766,
		chance = 200,
		coords = {
			{ m = 1970 },
		},
	},
	[368158] = {
		name = "Zereth Overseer",
		method = "BOSS",
		itemId = 190768,
		chance = 100,
		lockBossName = "The Jailer",
		coords = {
			{ m = 1970, x = 34.1, y = 48.4 },
		},
		instanceDifficulties = { 16 },
	},
	[374138] = {
		name = "Seething Slug",
		method = "SPECIAL",
		itemId = 192779,
		coords = {
			{ m = 2133 },
		},
	},
	[374196] = {
		name = "Plainswalker Bearer",
		method = "Grand Hunt",
		itemId = 192791,
		chance = 20,
	},
	[374247] = {
		name = "Lizi's Reins",
		method = "",
		itemId = 192799,
	},
	[374275] = {
		name = "Raging Magmammoth",
		method = "",
		itemId = 192806,
	},
	[385266] = {
		name = "Zenet Hatchling",
		method = "USE",
		itemId = 198825,
	},
	[395644] = {
		name = "Divine Kiss of Ohn'ahra",
		method = "",
		mountId = 1545,
	},
	[408313] = {
		name = "Big Slick in the City",
		method = "",
		itemId = 205155,
	},
	[408647] = {
		name = "Cobalt Shalewing",
		method = "NPC",
		itemId = 205203,
		chance = 100,
		coords = {
			{ m = 2133, x = 42.2, y = 65.4 },
		},
	},
	[408653] = {
		name = "Boulder Hauler Reins",
		method = "",
		itemId = 205209,
	},
	[408655] = {
		name = "Morsel Sniffer Reins",
		method = "",
		itemId = 205207,
	},
	[414316] = {
		name = "White War Wolf",
		method = "USE",
		itemId = 206673,
		chance = 500,
		coords = {
			{ m = 2025 },
		},
	},
	[414323] = {
		name = "Ravenous Black Gryphon",
		method = "USE",
		itemId = 206674,
		chance = 500,
		coords = {
			{ m = 2025 },
		},
	},
	[414324] = {
		name = "Gold-Toed Albatross",
		method = "USE",
		itemId = 206675,
		chance = 500,
		coords = {
			{ m = 2025 },
		},
	},
	[414326] = {
		name = "Felstorm Dragon",
		method = "USE",
		itemId = 206676,
		chance = 500,
		coords = {
			{ m = 2025 },
		},
	},
	[414327] = {
		name = "Sulfur Hound",
		method = "USE",
		itemId = 206678,
		chance = 500,
		coords = {
			{ m = 2025 },
		},
	},
	[414328] = {
		name = "Perfected Juggernaut",
		method = "USE",
		itemId = 206679,
		chance = 500,
		coords = {
			{ m = 2025 },
		},
	},
	[414334] = {
		name = "Scourgebound Vanquisher",
		method = "USE",
		itemId = 206680,
		chance = 500,
		coords = {
			{ m = 2025 },
		},
	},
	[420097] = {
		name = "Azure Worldchiller",
		method = "NPC",
		itemId = 208572,
		coords = {
			{ m = 104, x = 70.8, y = 42 },
		},
	},
	[423873] = {
		name = "Reins of the Suntouched Dreamstag",
		method = "",
		itemId = 209949,
	},
	[423891] = {
		name = "Reins of the Lunar Dreamstag",
		method = "",
		itemId = 209951,
	},
	[424476] = {
		name = "Winter Night Dreamsaber",
		method = "SPECIAL",
		itemId = 210059,
		chance = 10,
		coords = {
			{ m = 2200 },
		},
	},
	[424484] = {
		name = "Anu'relos, Flame's Guidance",
		method = "BOSS",
		itemId = 210061,
		chance = 100,
		lockBossName = "Fyrakk the Blazing",
		groupSize = 5,
		coords = {
			{ m = 2200, x = 27.0, y = 31.0 },
		},
		instanceDifficulties = { 16 },
	},
	[427222] = {
		name = "Delugen",
		method = "",
		itemId = 210831,
	},
	[427224] = {
		name = "Talont",
		method = "",
		itemId = 210833,
	},
	[427226] = {
		name = "Stargrazer",
		method = "",
		itemId = 210945,
	},
	[427546] = {
		name = "Mammyth",
		method = "",
		itemId = 210946,
	},
	[427549] = {
		name = "Imagiwing",
		method = "",
		itemId = 210948,
	},
	[427724] = {
		name = "Salatrancer",
		method = "",
		itemId = 210969,
	},
	[432455] = {
		name = "Noble Flying Carpet",
		method = "USE",
		itemId = 212599,
		chance = 100,
		coords = {
			{ m = 37, x = 30.4, y = 90.4 },
		},
	},
	[432610] = {
		name = "Clayscale Hornstrider",
		method = "NPC",
		itemId = 212645,
		chance = 200,
		coords = {
			{ m = 2024 },
		},
	},
	[447213] = {
		name = "Alunira",
		method = "COLLECTION",
		itemId = 223270,
		chance = 10,
		coords = {
			{ m = 2248, x = 23, y = 58.6 },
		},
	},
	[447405] = {
		name = "Vicious Skyflayer",
		method = "",
		itemId = 221813,
	},
	[448188] = {
		name = "Machine Defense Unit 1-11",
		method = "USE",
		itemId = 223269,
		chance = 20,
		coords = {
			{ m = 2214, x = 66.5, y = 61.9 },
		},
	},
	[448941] = {
		name = "Beledar's Spawn",
		method = "NPC",
		itemId = 223315,
		chance = 20,
		coords = {
			{ m = 2215, x = 25.8, y = 57.4 },
		},
	},
	[448979] = {
		name = "Dauntless Imperial Lynx",
		method = "USE",
		itemId = 223318,
		chance = 150,
		coords = {
			{ m = 2215 },
		},
	},
	[449258] = {
		name = "Ol' Mole Rufus",
		method = "NPC",
		itemId = 223501,
		chance = 20,
		coords = {
			{ m = 2214, x = 56.8, y = 76.6 },
		},
	},
	[449264] = {
		name = "Wick",
		method = "NPC",
		itemId = 225548,
		chance = 20,
		lockBossName = "The Darkness",
		groupSize = 5,
		coords = {
			{ m = 2214, x = 55.5, y = 21.6 },
		},
		instanceDifficulties = { 23 },
	},
	[449415] = {
		name = "Slatestone Ramolith",
		method = "SPECIAL",
		itemId = 223572,
	},
	[451486] = {
		name = "Sureki Skyrazor",
		method = "BOSS",
		itemId = 224147,
		chance = 150,
		lockBossName = "Queen Ansurek",
		groupSize = 5,
		coords = {
			{ m = 2255, x = 46.2, y = 17.4 },
		},
	},
	[451491] = {
		name = "Ascendant Skyrazor",
		method = "NPC",
		itemId = 224151,
		lockBossName = "Queen Ansurek",
	},
	[466001] = {
		name = "Blackwater Bonecrusher",
		method = "USE",
		itemId = 229937,
		chance = 3,
		coords = {
			{ m = 2346 },
		},
	},
	[466014] = {
		name = "Steamwheedle Supplier",
		method = "USE",
		itemId = 229943,
		chance = 3,
		coords = {
			{ m = 2346 },
		},
	},
	[466020] = {
		name = "Personalized Goblin S.C.R.A.P.per",
		method = "USE",
		itemId = 229949,
		chance = 33,
		coords = {
			{ m = 2346, x = 25.6, y = 38.2, n = "Angelo Rustbin" },
		},
	},
	[466021] = {
		name = "Violet Goblin Shredder",
		method = "USE",
		itemId = 229947,
	},
	[466022] = {
		name = "Venture Co-ordinator",
		method = "USE",
		itemId = 229951,
		chance = 3,
		coords = {
			{ m = 2346 },
		},
	},
	[466024] = {
		name = "Bilgewater Bombardier",
		method = "USE",
		itemId = 229957,
		chance = 3,
		coords = {
			{ m = 2346 },
		},
	},
	[466026] = {
		name = "Salvaged Goblin Gazillionaire's Flying Machine",
		method = "NPC",
		itemId = 229953,
		chance = 50,
		coords = {
			{ m = 2346, x = 32, y = 21.4 },
		},
	},
	[466145] = {
		name = "Vicious Electro Eel",
		method = "",
		itemId = 229988,
	},
	[472479] = {
		name = "Love Witch's Sweeper",
		method = "USE",
		itemId = 232926,
		chance = 666,
		groupSize = 5,
		coords = {
			{ m = 310, x = 40.8, y = 52.6, i = true },
		},
	},
	[472752] = {
		name = "The Breakers Song",
		method = "USE",
		itemId = 232991,
	},
	[473137] = {
		name = "Soweezis Vintage Waveshredder",
		method = "USE",
		itemId = 233058,
		coords = {
			{ m = 2369 },
		},
	},
	[473188] = {
		name = "Bronze Goblin Waveshredder",
		method = "USE",
		itemId = 233064,
		chance = 3,
		coords = {
			{ m = 2346 },
		},
	},
	[473472] = {
		name = "Jani's Trashpile",
		method = "SPECIAL",
		itemId = 235515,
	},
	[474086] = {
		name = "Prismatic Snapdragon",
		method = "USE",
		itemId = 233489,
		coords = {
			{ m = 2369, x = 71, y = 48.6 },
		},
	},
	[1217760] = {
		name = "The Big G",
		method = "NPC",
		itemId = 235626,
		lockBossName = "Chrome King Gallywix",
	},
	[1218013] = {
		name = "Spring Butterfly",
		method = "NPC",
		itemId = 235658,
	},
	[1218229] = {
		name = "Void-Scarred Gryphon",
		method = "USE",
		itemId = 235700,
	},
	[1218305] = {
		name = "Void-Forged Stallion",
		method = "USE",
		itemId = 235705,
	},
	[1218306] = {
		name = "Void-Scarred Pack Mother",
		method = "USE",
		itemId = 235706,
	},
	[1218307] = {
		name = "Void-Scarred Windrider",
		method = "USE",
		itemId = 235707,
	},
	[1221155] = {
		name = "Prototype A.S.M.R.",
		method = "BOSS",
		itemId = 236960,
		chance = 100,
		lockBossName = "Chrome King Gallywix",
		groupSize = 10,
		coords = {
			{ m = 2407, i = true },
		},
		instanceDifficulties = { 14, 15, 16, 17 },
	},
	[1228865] = {
		name = "Void-Scarred Lynx",
		method = "USE",
		itemId = 239563,
		chance = 125,
		coords = {
			{ m = 2215 },
		},
	},
	[1233561] = {
		name = "Curious Slateback",
		method = "USE",
		itemId = 242734,
		chance = 33,
		coords = {
			{ m = 2371 },
		},
	},
	[1234573] = {
		name = "Unbound Star-Eater",
		method = "NPC",
		itemId = 243061,
		lockBossName = "Dimensius, the All-Devouring",
	},
	[1236262] = {
		name = "Shaohao's Sage Serpent",
		method = "",
	},
	[1240632] = {
		name = "Pearlescent Krolusk",
		method = "NPC",
		itemId = 246067,
		chance = 10,
		coords = {
			{ m = 2371, x = 69.4, y = 50 },
		},
	},
	[1241070] = {
		name = "Translocated Gorger",
		method = "USE",
		itemId = 246159,
	},
	[1241076] = {
		name = "Sthaarbs's Last Lunch",
		method = "NPC",
		itemId = 246160,
		chance = 10,
		coords = {
			{ m = 2371, x = 74, y = 32.4 },
		},
	},
	[1242904] = {
		name = "Ashes of Belo'ren",
		method = "USE",
		itemId = 246590,
		lockBossName = "Midnight Falls",
	},
	[1243593] = {
		name = "Fierce Grimlynx",
		method = "",
		itemId = 246734,
	},
	-- Rootstalker Grimlynx / Vibrant Petalwing both drop from any of the
	-- 15 Harandar rares, so they share the same rare coordinates.
	-- dq = the rare's per-day kill credit (the "Leaf None Behind"
	-- criteria quests).  It resets at daily reset, so a killed rare keeps
	-- its pin (greyed out) rather than losing it.
	[1243597] = {
		name = "Rootstalker Grimlynx",
		method = "NPC",
		itemId = 246735,
		coords = {
			{ m = 2413, x = 27.4, y = 71.4, n = "Pterrock", v = 7168, dq = 92191 },
			{ m = 2413, x = 28.1, y = 81.8, n = "Oro'ohna", v = 7167, dq = 92190 },
			{ m = 2413, x = 36.6, y = 74.8, n = "Treetop", v = 7166, dq = 92183 },
			{ m = 2413, x = 39.7, y = 60.8, n = "Ahl'ua'huhi", v = 7171, dq = 92193 },
			{ m = 2413, x = 40.7, y = 43.1, n = "Dracaena", v = 7165, dq = 92176 },
			{ m = 2413, x = 44.4, y = 16.0, n = "Annulus the Worldshaker", v = 7172, dq = 92194 },
			{ m = 2413, x = 46.1, y = 32.4, n = "Mindrot", v = 7164, dq = 92172 },
			{ m = 2413, x = 51.2, y = 45.3, n = "Rhazul", v = 7139, dq = 91832 },
			{ m = 2413, x = 55.8, y = 32.4, n = "Serrasa", v = 7163, dq = 92170 },
			{ m = 2413, x = 59.9, y = 47.0, n = "Queen Lashtongue", v = 7159, dq = 92154 },
			{ m = 2413, x = 64.4, y = 47.5, n = "Chlorokyll", v = 7161, dq = 92161 },
			{ m = 2413, x = 65.8, y = 32.9, n = "Stumpy", v = 7162, dq = 92168 },
			{ m = 2413, x = 68.7, y = 39.0, n = "Chironex", v = 7156, dq = 92137 },
			{ m = 2413, x = 70.0, y = 62.6, n = "Ha'kalawe", v = 7157, dq = 92142 },
			{ m = 2413, x = 72.6, y = 69.3, n = "Tallcap the Truthspreader", v = 7158, dq = 92148 },
		},
	},
	[1245198] = {
		name = "The Headless Horseman's Ghoulish Charger",
		method = "USE",
		itemId = 247721,
		chance = 25,
		groupSize = 5,
		coords = {
			{ m = 435, i = true },
		},
	},
	[1247662] = {
		name = "Brewfest Bomber",
		method = "USE",
		itemId = 248761,
		chance = 25,
		groupSize = 5,
		coords = {
			{ m = 242, x = 46.6, y = 60, i = true },
		},
	},
	[1251630] = {
		name = "Amani Windcaller",
		method = "",
		itemId = 250889,
	},
	[1253927] = {
		name = "Vibrant Petalwing",
		method = "NPC",
		itemId = 252012,
		coords = {
			{ m = 2413, x = 27.4, y = 71.4, n = "Pterrock", v = 7168, dq = 92191 },
			{ m = 2413, x = 28.1, y = 81.8, n = "Oro'ohna", v = 7167, dq = 92190 },
			{ m = 2413, x = 36.6, y = 74.8, n = "Treetop", v = 7166, dq = 92183 },
			{ m = 2413, x = 39.7, y = 60.8, n = "Ahl'ua'huhi", v = 7171, dq = 92193 },
			{ m = 2413, x = 40.7, y = 43.1, n = "Dracaena", v = 7165, dq = 92176 },
			{ m = 2413, x = 44.4, y = 16.0, n = "Annulus the Worldshaker", v = 7172, dq = 92194 },
			{ m = 2413, x = 46.1, y = 32.4, n = "Mindrot", v = 7164, dq = 92172 },
			{ m = 2413, x = 51.2, y = 45.3, n = "Rhazul", v = 7139, dq = 91832 },
			{ m = 2413, x = 55.8, y = 32.4, n = "Serrasa", v = 7163, dq = 92170 },
			{ m = 2413, x = 59.9, y = 47.0, n = "Queen Lashtongue", v = 7159, dq = 92154 },
			{ m = 2413, x = 64.4, y = 47.5, n = "Chlorokyll", v = 7161, dq = 92161 },
			{ m = 2413, x = 65.8, y = 32.9, n = "Stumpy", v = 7162, dq = 92168 },
			{ m = 2413, x = 68.7, y = 39.0, n = "Chironex", v = 7156, dq = 92137 },
			{ m = 2413, x = 70.0, y = 62.6, n = "Ha'kalawe", v = 7157, dq = 92142 },
			{ m = 2413, x = 72.6, y = 69.3, n = "Tallcap the Truthspreader", v = 7158, dq = 92148 },
		},
	},
	[1253929] = {
		name = "Cerulean Sporeglider",
		method = "",
		itemId = 252014,
	},
	[1253938] = {
		name = "Ruddy Sporeglider",
		method = "Treasure",
		itemId = 252017,
		coords = {
			{ m = 2413, x = 40.7, y = 28.1, n = "Peculiar Cauldron", v = 7410, q = 93587,
				steps = {
					{ t = "Gather 150 Crystalized Resin Fragments from Flame-Hardened Sap along the river between the burning roots and The Den - each sap gives 2-7, and they don't show on the minimap.", item = 260531, count = 150 },
					{ t = "Tip the resin into the cauldron.", x = 40.7, y = 28.1, n = "Peculiar Cauldron" },
				} },
		},
	},
	[1260354] = {
		name = "Untainted Grove Crawler",
		method = "Chest",
		itemId = 256423,
		coords = {
			{ m = 2413, x = 46.7, y = 67.8, n = "Sporespawned Cache", v = 7411, q = 93650,
				steps = {
					{ t = "Pick up the Fungal Mallet - it grants a 5 minute buff.", x = 41.3, y = 68.0, n = "Fungal Mallet", aura = 1266347 },
					{ t = "Ring the Mycelium Gong while the buff holds to spawn the cache.", x = 46.7, y = 67.8, n = "Mycelium Gong" },
					{ t = "Loot the Sporespawned Cache." },
				} },
		},
	},
	[1260356] = {
		name = "Echo of Aln'sharan",
		method = "NPC",
		itemId = 256424,
		coords = {
			{ m = 2413, x = 66.2, y = 25.5 },
		},
	},
	[1261155] = {
		name = "Augmented Stormray",
		method = "NPC",
		itemId = 257085,
		coords = {
			{ m = 2405, x = 29.5, y = 50.1, n = "Sundereth the Caller", v = 6949, dq = 90805 },
			{ m = 2405, x = 34.1, y = 82.1, n = "Territorial Voidscythe", v = 6961, dq = 91050 },
			{ m = 2405, x = 35.6, y = 49.4, n = "Bilemaw the Gluttonous", v = 7422, dq = 93884 },
			{ m = 2405, x = 36.4, y = 83.8, n = "Tremora", v = 6962, dq = 91048 },
			{ m = 2405, x = 37.9, y = 71.8, n = "Lotus Darkblossom", v = 7434, dq = 93947 },
			{ m = 2405, x = 39.5, y = 64.6, n = "Aeonelle Blackstar", v = 7432, dq = 93944 },
			{ m = 2405, x = 40.2, y = 41.4, n = "Nightbrood", v = 6964, dq = 91051 },
			{ m = 2405, x = 43.7, y = 51.5, n = "Screammaxa the Matriarch", v = 7436, dq = 93966 },
			{ m = 2405, x = 47.2, y = 79.8, n = "Bane of the Vilebloods", v = 7433, dq = 93946 },
			{ m = 2405, x = 48.8, y = 53.0, n = "Ravengerus", v = 7426, dq = 93895 },
			{ m = 2405, x = 54.0, y = 62.7, n = "Far'thana the Mad", v = 7428, dq = 93896 },
			{ m = 2405, x = 55.7, y = 79.5, n = "Queen o' War", v = 7430, dq = 93934 },
			{ m = 2444, x = 39.8, y = 87.5, n = "Eruundi", v = 6963, dq = 91047 },
			{ m = 2444, x = 46.4, y = 41.0, n = "Rakshur the Bonegrinder", v = 7435, dq = 93953 },
		},
	},
	[1261291] = {
		name = "Fiery Dragonhawk",
		method = "",
		itemId = 257142,
	},
	[1261302] = {
		name = "Cobalt Dragonhawk",
		method = "NPC",
		itemId = 257147,
		coords = {
			{ m = 2395, x = 34.9, y = 20.9, n = "Waverly", v = 7302, dq = 92395 },
			{ m = 2395, x = 36.6, y = 36.2, n = "Coralfang", v = 7298, dq = 92389 },
			{ m = 2395, x = 36.5, y = 63.8, n = "Bloated Snapdragon", v = 7294, dq = 92366 },
			{ m = 2395, x = 36.6, y = 77.3, n = "Lady Liminus", v = 7301, dq = 92393 },
			{ m = 2395, x = 40.2, y = 85.3, n = "Terrinor", v = 7306, dq = 92409 },
			{ m = 2395, x = 42.6, y = 69.3, n = "Duskburn", v = 7396, dq = 93550 },
			{ m = 2395, x = 45.2, y = 79.2, n = "Harried Hawkstrider", v = 7002, dq = 91315 },
			{ m = 2395, x = 45.6, y = 38.8, n = "Dame Bloodshed", v = 7404, dq = 93561 },
			{ m = 2395, x = 49.0, y = 87.8, n = "Bad Zed", v = 7305, dq = 92404 },
			{ m = 2395, x = 51.7, y = 45.7, n = "Malfunctioning Construct", v = 7399, dq = 93555 },
			{ m = 2395, x = 51.8, y = 74.1, n = "Warden of Weeds", dq = 91280 },
			{ m = 2395, x = 54.7, y = 60.8, n = "Overfester Hydra", v = 7300, dq = 92392 },
			{ m = 2395, x = 56.4, y = 77.1, n = "Banuran", v = 7304, dq = 92403 },
			{ m = 2395, x = 59.3, y = 79.3, n = "Lost Guardian", v = 7303, dq = 92399 },
			{ m = 2395, x = 63.1, y = 49.9, n = "Cre'van, Cruel Taskmaster", v = 7299, dq = 92391 },
		},
	},
	[1261316] = {
		name = "Amani Sharptalon",
		method = "NPC",
		itemId = 257152,
		coords = {
			{ m = 2437, x = 21.3, y = 70.6, n = "Voidtouched Crustacean", v = 6906, dq = 89581 },
			{ m = 2437, x = 28.7, y = 24.0, n = "Lightwood Borer", v = 6900, dq = 89575 },
			{ m = 2437, x = 30.7, y = 45.1, n = "Spinefrill", v = 6903, dq = 89578 },
			{ m = 2437, x = 33.7, y = 89.0, n = "Elder Oaktalon", v = 6898, dq = 89572 },
			{ m = 2437, x = 34.4, y = 33.1, n = "Necrohexxer Raz'ka", v = 6895, dq = 89569 },
			{ m = 2437, x = 39.0, y = 50.0, n = "Poacher Rav'ik", v = 7117, dq = 91634 },
			{ m = 2437, x = 39.5, y = 20.1, n = "The Devouring Invader", v = 6907, dq = 89583 },
			{ m = 2437, x = 45.1, y = 41.5, n = "Ash'an the Empowered", v = 6972, dq = 91073 },
			{ m = 2437, x = 46.4, y = 51.9, n = "Oophaga", v = 6904, dq = 89579 },
			{ m = 2437, x = 46.7, y = 43.5, n = "The Decaying Diamondback", v = 6971, dq = 91072 },
			{ m = 2437, x = 47.8, y = 21.0, n = "Depthborn Eelamental", v = 6899, dq = 89573 },
			{ m = 2437, x = 47.9, y = 34.2, n = "Tiny Vermin", v = 6905, dq = 89580 },
			{ m = 2437, x = 50.8, y = 65.2, n = "Mrrlokk", v = 6977, dq = 91174 },
			{ m = 2437, x = 51.5, y = 18.4, n = "The Snapping Scourge", v = 6896, dq = 89570 },
			{ m = 2437, x = 51.8, y = 72.9, n = "Skullcrusher Harak", v = 6897, dq = 89571 },
		},
	},
	[1261322] = {
		name = "Crimson Silvermoon Hawkstrider",
		method = "",
		itemId = 257154,
	},
	[1261323] = {
		name = "Cerulean Hawkstrider",
		method = "NPC",
		itemId = 257156,
		coords = {
			{ m = 2395, x = 34.9, y = 20.9, n = "Waverly", v = 7302, dq = 92395 },
			{ m = 2395, x = 36.6, y = 36.2, n = "Coralfang", v = 7298, dq = 92389 },
			{ m = 2395, x = 36.5, y = 63.8, n = "Bloated Snapdragon", v = 7294, dq = 92366 },
			{ m = 2395, x = 36.6, y = 77.3, n = "Lady Liminus", v = 7301, dq = 92393 },
			{ m = 2395, x = 40.2, y = 85.3, n = "Terrinor", v = 7306, dq = 92409 },
			{ m = 2395, x = 42.6, y = 69.3, n = "Duskburn", v = 7396, dq = 93550 },
			{ m = 2395, x = 45.2, y = 79.2, n = "Harried Hawkstrider", v = 7002, dq = 91315 },
			{ m = 2395, x = 45.6, y = 38.8, n = "Dame Bloodshed", v = 7404, dq = 93561 },
			{ m = 2395, x = 49.0, y = 87.8, n = "Bad Zed", v = 7305, dq = 92404 },
			{ m = 2395, x = 51.7, y = 45.7, n = "Malfunctioning Construct", v = 7399, dq = 93555 },
			{ m = 2395, x = 51.8, y = 74.1, n = "Warden of Weeds", dq = 91280 },
			{ m = 2395, x = 54.7, y = 60.8, n = "Overfester Hydra", v = 7300, dq = 92392 },
			{ m = 2395, x = 56.4, y = 77.1, n = "Banuran", v = 7304, dq = 92403 },
			{ m = 2395, x = 59.3, y = 79.3, n = "Lost Guardian", v = 7303, dq = 92399 },
			{ m = 2395, x = 63.1, y = 49.9, n = "Cre'van, Cruel Taskmaster", v = 7299, dq = 92391 },
		},
	},
	[1261332] = {
		name = "Duskbrute Harrower",
		method = "USE",
		itemId = 257176,
	},
	[1261334] = {
		name = "Contained Stormarion Defender",
		method = "USE",
		itemId = 257180,
	},
	[1261351] = {
		name = "Witherbark Pango",
		method = "NPC",
		itemId = 257200,
		coords = {
			{ m = 2437, x = 21.3, y = 70.6, n = "Voidtouched Crustacean", v = 6906, dq = 89581 },
			{ m = 2437, x = 28.7, y = 24.0, n = "Lightwood Borer", v = 6900, dq = 89575 },
			{ m = 2437, x = 30.7, y = 45.1, n = "Spinefrill", v = 6903, dq = 89578 },
			{ m = 2437, x = 33.7, y = 89.0, n = "Elder Oaktalon", v = 6898, dq = 89572 },
			{ m = 2437, x = 34.4, y = 33.1, n = "Necrohexxer Raz'ka", v = 6895, dq = 89569 },
			{ m = 2437, x = 39.0, y = 50.0, n = "Poacher Rav'ik", v = 7117, dq = 91634 },
			{ m = 2437, x = 39.5, y = 20.1, n = "The Devouring Invader", v = 6907, dq = 89583 },
			{ m = 2437, x = 45.1, y = 41.5, n = "Ash'an the Empowered", v = 6972, dq = 91073 },
			{ m = 2437, x = 46.4, y = 51.9, n = "Oophaga", v = 6904, dq = 89579 },
			{ m = 2437, x = 46.7, y = 43.5, n = "The Decaying Diamondback", v = 6971, dq = 91072 },
			{ m = 2437, x = 47.8, y = 21.0, n = "Depthborn Eelamental", v = 6899, dq = 89573 },
			{ m = 2437, x = 47.9, y = 34.2, n = "Tiny Vermin", v = 6905, dq = 89580 },
			{ m = 2437, x = 50.8, y = 65.2, n = "Mrrlokk", v = 6977, dq = 91174 },
			{ m = 2437, x = 51.5, y = 18.4, n = "The Snapping Scourge", v = 6896, dq = 89570 },
			{ m = 2437, x = 51.8, y = 72.9, n = "Skullcrusher Harak", v = 6897, dq = 89571 },
		},
	},
	[1261357] = {
		name = "Amani Blessed Bear",
		method = "",
		itemId = 257219,
	},
	[1261360] = {
		name = "Ancestral War Bear",
		method = "Treasure",
		itemId = 257223,
		coords = {
			{ m = 2437, x = 46.7, y = 81.7, n = "Honored Warrior's Cache", v = 6937,
				steps = {
					{ t = "Find the Honored Warrior's Cache in the cavern under the tree in Solemn Valley and interact with it.", x = 46.7, y = 81.7, n = "Honored Warrior's Cache" },
					{ t = "Kill Nalorakk's Chosen at its urn for the Bear Tooth.", x = 32.7, y = 83.5, n = "Nalorakk's Chosen", item = 259219 },
					{ t = "Kill Halazzi's Chosen for the Lynx Claw.", x = 34.6, y = 33.5, n = "Halazzi's Chosen", item = 259223 },
					{ t = "Kill Jan'alai's Chosen for the Dragonhawk Feather.", x = 54.8, y = 22.4, n = "Jan'alai's Chosen", item = 259220 },
					{ t = "Kill Akil'zon's Chosen for the Eagle Talon.", x = 51.6, y = 84.9, n = "Akil'zon's Chosen", item = 259221 },
					{ t = "Return to the cache - the four tokens unlock it.", x = 46.7, y = 81.7, n = "Honored Warrior's Cache" },
				} },
		},
	},
	[1261576] = {
		name = "Hexed Vilefeather Eagle",
		method = "Treasure",
		itemId = 257444,
		coords = {
			{ m = 2437, x = 44.7, y = 44.1 },
		},
	},
	[1261579] = {
		name = "Ravenous Shredclaw",
		method = "",
		itemId = 257445,
	},
	[1261583] = {
		name = "Reins of the Insatiable Shredclaw",
		method = "Treasure",
		itemId = 257446,
		coords = {
			{ m = 2405, x = 50, y = 79.3 },
		},
	},
	[1263635] = {
		name = "Spectral Hawkstrider",
		method = "NPC",
		itemId = 262914,
		lockBossName = "The Restless Heart",
		groupSize = 5,
		coords = {
			{ m = 2395, x = 36, y = 79.1, i = true },
		},
	},
	[1265784] = {
		name = "Lucent Hawkstrider",
		method = "Dungeon",
		itemId = 260231,
		lockBossName = "Degentrius",
		coords = {
			{ m = 2424, x = 63, y = 16 },
		},
	},
	[1266700] = {
		name = "Sanguine Harrower",
		method = "NPC",
		itemId = 260635,
		coords = {
			{ m = 2405, x = 29.5, y = 50.1, n = "Sundereth the Caller", v = 6949, dq = 90805 },
			{ m = 2405, x = 34.1, y = 82.1, n = "Territorial Voidscythe", v = 6961, dq = 91050 },
			{ m = 2405, x = 35.6, y = 49.4, n = "Bilemaw the Gluttonous", v = 7422, dq = 93884 },
			{ m = 2405, x = 36.4, y = 83.8, n = "Tremora", v = 6962, dq = 91048 },
			{ m = 2405, x = 37.9, y = 71.8, n = "Lotus Darkblossom", v = 7434, dq = 93947 },
			{ m = 2405, x = 39.5, y = 64.6, n = "Aeonelle Blackstar", v = 7432, dq = 93944 },
			{ m = 2405, x = 40.2, y = 41.4, n = "Nightbrood", v = 6964, dq = 91051 },
			{ m = 2405, x = 43.7, y = 51.5, n = "Screammaxa the Matriarch", v = 7436, dq = 93966 },
			{ m = 2405, x = 47.2, y = 79.8, n = "Bane of the Vilebloods", v = 7433, dq = 93946 },
			{ m = 2405, x = 48.8, y = 53.0, n = "Ravengerus", v = 7426, dq = 93895 },
			{ m = 2405, x = 54.0, y = 62.7, n = "Far'thana the Mad", v = 7428, dq = 93896 },
			{ m = 2405, x = 55.7, y = 79.5, n = "Queen o' War", v = 7430, dq = 93934 },
			{ m = 2444, x = 39.8, y = 87.5, n = "Eruundi", v = 6963, dq = 91047 },
			{ m = 2444, x = 46.4, y = 41.0, n = "Rakshur the Bonegrinder", v = 7435, dq = 93953 },
		},
	},
	[1266702] = {
		name = "Voidbound Stormray",
		method = "",
		itemId = 260696,
	},
	-- Treasures of Harandar — all 9 hidden treasures (map 2413).
	-- Same shape as the Coiled Isle set: q retires a looted pin, steps
	-- carry the unlock chain for the four that need one.  Two of these
	-- treasures also hand out mounts of their own — Peculiar Cauldron
	-- and Sporespawned Cache — so those entries repeat the chain.
	[1270673] = {
		name = "Vivacious Chloroceros",
		method = "Treasure",
		itemId = 263579,
		coords = {
			{ m = 2413, x = 26.7, y = 67.7, n = "Impenetrably Sealed Gourd", q = 93508,
				steps = {
					{ t = "Head into the cave mouth south-west of the Fungal Flats.", x = 27.5, y = 68.0, n = "Cave entrance" },
					{ t = "Collect the Mysterious Red Fluid.", x = 27.1, y = 67.8, n = "Mysterious Red Fluid", item = 260251 },
					{ t = "Collect the Mysterious Purple Fluid.", x = 26.7, y = 68.0, n = "Mysterious Purple Fluid", item = 260250 },
					{ t = "Mix the two at the Durable Vase to make Fizzing Fluid.", x = 26.6, y = 67.9, n = "Durable Vase", item = 260266 },
					{ t = "Pour the Fizzing Fluid over the gourd to crack it open.", x = 26.7, y = 67.7, n = "Impenetrably Sealed Gourd" },
				} },
			{ m = 2413, x = 40.7, y = 28.1, n = "Peculiar Cauldron", v = 7410, q = 93587,
				steps = {
					{ t = "Gather 150 Crystalized Resin Fragments from Flame-Hardened Sap along the river between the burning roots and The Den - each sap gives 2-7, and they don't show on the minimap.", item = 260531, count = 150 },
					{ t = "Tip the resin into the cauldron.", x = 40.7, y = 28.1, n = "Peculiar Cauldron" },
				} },
			{ m = 2413, x = 46.7, y = 67.8, n = "Sporespawned Cache", v = 7411, q = 93650,
				steps = {
					{ t = "Pick up the Fungal Mallet - it grants a 5 minute buff.", x = 41.3, y = 68.0, n = "Fungal Mallet", aura = 1266347 },
					{ t = "Ring the Mycelium Gong while the buff holds to spawn the cache.", x = 46.7, y = 67.8, n = "Mycelium Gong" },
					{ t = "Loot the Sporespawned Cache." },
				} },
			{ m = 2413, x = 47.0, y = 50.5, n = "Burning Branch of the World Tree", v = 7309, q = 92426 },
			{ m = 2413, x = 47.2, y = 50.8, n = "Gift of the Cycle", v = 7351, q = 93144,
				steps = {
					{ t = "Take A Tattered Ball.", x = 51.1, y = 50.6, n = "A Tattered Ball", item = 256882 },
					{ t = "Place it on the Altar of Innocence.", x = 51.1, y = 47.6, n = "Altar of Innocence" },
					{ t = "Take A Lost Hunting Knife.", x = 45.1, y = 54.1, n = "A Lost Hunting Knife", item = 257024 },
					{ t = "Place it on the Altar of Vigor.", x = 47.2, y = 53.1, n = "Altar of Vigor" },
					{ t = "Take A Rolled-Up Pillow.", x = 51.4, y = 56.0, n = "A Rolled-Up Pillow", item = 257054 },
					{ t = "Place it on the Altar of Wisdom.", x = 51.1, y = 58.5, n = "Altar of Wisdom" },
					{ t = "Collect the Gift of the Cycle from the pool inside The Den.", x = 47.2, y = 50.8, n = "Gift of the Cycle" },
				} },
			{ m = 2413, x = 55.7, y = 39.4, n = "Kemet's Simmering Cauldron", v = 7313, q = 92436 },
			{ m = 2413, x = 62.9, y = 51.2, n = "Reliquary's Lost Paintbrush", v = 7312, q = 92431 },
			{ m = 2413, x = 71.7, y = 31.1, n = "Failed Shroom Jumper's Satchel", v = 7308, q = 92424 },
			{ m = 2413, x = 73.6, y = 65.2, n = "Sporelord's Fight Prize", v = 7311, q = 92427 },
		},
	},
	[1296731] = {
		name = "Cerulean Deathwalker",
		method = "VENDOR",
		itemId = 275440,
		coords = {
			{ m = 2393, x = 42.3, y = 58.8, n = "Lindormi" },
		},
	},
	[1296734] = {
		name = "Amethyst Mechsuit",
		method = "VENDOR",
		itemId = 275442,
		coords = {
			{ m = 2393, x = 42.3, y = 58.8, n = "Lindormi" },
		},
	},
	[1296756] = {
		name = "Blue-Chip Shreddertank",
		method = "VENDOR",
		itemId = 275444,
		coords = {
			{ m = 2393, x = 42.3, y = 58.8, n = "Lindormi" },
		},
	},
	[1296758] = {
		name = "Profit-Green Shreddertank",
		method = "VENDOR",
		itemId = 275445,
		coords = {
			{ m = 2393, x = 42.3, y = 58.8, n = "Lindormi" },
		},
	},
	[1296759] = {
		name = "High-Yield Shreddertank",
		method = "VENDOR",
		itemId = 275446,
		coords = {
			{ m = 2393, x = 42.3, y = 58.8, n = "Lindormi" },
		},
	},
	[1296760] = {
		name = "Speculative Shreddertank",
		method = "VENDOR",
		itemId = 275447,
		coords = {
			{ m = 2393, x = 42.3, y = 58.8, n = "Lindormi" },
		},
	},

	-- ── Patch 12.1 — The Curse of Ula'tek ──────────────────────
	-- Map IDs: 2512 = The Coiled Isle, 2509 = Vaults of Atal'Utek
	-- (a child of 2512), 2393 = Silvermoon City.
	[1266211] = {
		name = "Venomous Gladiator's Goredrake",
		method = "SPECIAL",
		itemId = 275302,
	},
	[1292668] = {
		name = "Spirit of Tok'jara",
		method = "QUEST",
		itemId = 273838,
		coords = {
			-- Six time-gated quests, one a day, so the tracker is mostly
			-- here to answer "which day am I on".  Only the first and last
			-- quest IDs are published; the four in between are ticked by
			-- hand until someone datamines them.
			{ m = 2509, x = 50.5, y = 63.9, n = "Du'gal",
				steps = {
					{ t = "Reach Renown 10 with Zul'jarra's Forces." },
					{ t = "Day 1 - take \"Ancestral Gems\" from Du'gal in the Vaults of Atal'Utek.", x = 50.5, y = 63.9, n = "Du'gal", quest = 96267 },
					{ t = "Day 2 - return to Du'gal for the next quest.", x = 50.5, y = 63.9, n = "Du'gal" },
					{ t = "Day 3 - return to Du'gal for the next quest.", x = 50.5, y = 63.9, n = "Du'gal" },
					{ t = "Day 4 - return to Du'gal for the next quest.", x = 50.5, y = 63.9, n = "Du'gal" },
					{ t = "Day 5 - return to Du'gal for the next quest.", x = 50.5, y = 63.9, n = "Du'gal" },
					{ t = "Day 6 - finish \"The Innocent Essence\": recover 15 Essence of Tok'jara from the venom geyser.", quest = 96305 },
				} },
		},
	},
	[1296670] = {
		name = "Vicious Lightbloom Boar",
		method = "SPECIAL",
		itemId = 275433,
	},
	[1296672] = {
		name = "Vicious Lightbloom Boar",
		method = "SPECIAL",
		itemId = 275432,
	},
	[1297216] = {
		name = "Sea-Dwelling Isle Serpent",
		method = "VENDOR",
		itemId = 275653,
		coords = {
			{ m = 2512, x = 51.6, y = 49.8, n = "Second Mate Sluggs" },
		},
	},
	[1297217] = {
		name = "Caustic Venomfang",
		method = "VENDOR",
		itemId = 275654,
		coords = {
			{ m = 2509, x = 51.2, y = 62.4, n = "Skull of Er'inye" },
		},
	},
	[1297220] = {
		name = "Crimson Venomfang",
		method = "SPECIAL",
		itemId = 275652,
		coords = {
			{ m = 2509, x = 47.2, y = 21.7, n = "The Venomous Abyss", v = 8032, i = true },
		},
	},
	-- Treasures of the Coiled Isle — all 22 hidden treasures.
	-- q = the treasure's hidden tracking quest; once looted the pin is
	-- retired, since a one-time treasure never comes back.
	-- steps = the unlock chain for the seven that can't just be clicked,
	-- as an ordered list.  Each step is:
	--   t     = what to do
	--   x/y/n = where, if it sends you somewhere.  Drawn as a numbered
	--           map marker and click-to-waypoint in the step tracker.
	--   spots = extra candidate locations for the same step (the clams)
	--   item  = item ID whose presence means the step is done
	--   count = how many of `item` are needed (default 1)
	--   aura  = spell ID (or list) whose buff means the step is done
	--   quest = quest ID (or list) whose completion means the step is done
	-- Steps with no trigger are conversation-only: nothing in the API
	-- exposes them, so the tracker lets you tick those off by hand.
	[1297224] = {
		name = "Auriferous Venomfang",
		method = "Treasure",
		itemId = 275656,
		coords = {
			{ m = 2512, x = 29.5, y = 67.2, n = "Smoldering Incense", v = 7592, q = 95855 },
			{ m = 2512, x = 31.4, y = 83.5, n = "Possessed Vase", v = 7743, q = 96985 },
			{ m = 2512, x = 43.6, y = 67.5, n = "Profane Ritual Spoils", q = 95941,
				steps = {
					{ t = "Find the ritual table at the top of the venom river and stand behind it, facing the river.", x = 43.6, y = 67.5, n = "Ritual table" },
					{ t = "Click the four Mysterious Trinkets in order: bottom-left, bottom-right, top-left, top-right." },
					{ t = "The spoils spawn behind you - loot them." },
				} },
			{ m = 2512, x = 43.9, y = 26.5, n = "Zul'jan's Stash", v = 7577, q = 95727 },
			{ m = 2512, x = 45.9, y = 66.3, n = "Fangbound Sack", v = 7604, q = 95938 },
			{ m = 2512, x = 46.9, y = 29.6, n = "Damaged Loa Trinket", v = 7564, q = 95596 },
			{ m = 2512, x = 49.5, y = 32.0, n = "Waterlogged Basket", v = 7591, q = 95854 },
			{ m = 2512, x = 53.1, y = 43.1, n = "Stinking Vessel", v = 7590, q = 95841 },
			{ m = 2512, x = 55.2, y = 38.0, n = "Tarnished Amani Glaive", q = 95563 },
			{ m = 2512, x = 58.1, y = 43.5, n = "Cracked Skull", v = 7563, q = 95594 },
			{ m = 2512, x = 58.2, y = 45.7, n = "Vul'zahn's Smuggled Treasure", v = 7610, q = 95976,
				steps = {
					{ t = "Ask Vul'zahn about the treasure - he wants food first.", x = 58.2, y = 45.7, n = "Vul'zahn" },
					{ t = "Ask the Witherbark Cook for food - he has a headache.", x = 58.0, y = 48.8, n = "Witherbark Cook" },
					{ t = "Get the Potion of Headache Relief from Apothecary Dezi.", x = 57.3, y = 48.5, n = "Apothecary Dezi", item = 271791 },
					{ t = "Hand the potion to the Cook for Snuffling Boar Stew.", x = 58.0, y = 48.8, n = "Witherbark Cook", item = 271788 },
					{ t = "Give the stew to Vul'zahn for the Soldier's Smuggled Treasure Key.", x = 58.2, y = 45.7, n = "Vul'zahn", item = 271792 },
					{ t = "Unlock the cache." },
				} },
			{ m = 2512, x = 60.4, y = 59.5, n = "Jaktu's Cursed Blade", v = 7560, q = 95566 },
			{ m = 2512, x = 64.7, y = 36.6, n = "Venomjade Necklace", v = 7587, q = 95835 },
			{ m = 2512, x = 64.9, y = 78.9, n = "Forgotten Mask", v = 7562, q = 95591 },
			{ m = 2512, x = 65.4, y = 5.8, n = "Sunken Diver's Chest", v = 7599, q = 95907,
				steps = {
					{ t = "Swim north off the coast to the wreck - the chest is on the sea floor.", x = 65.4, y = 5.8, n = "Sunken Diver's Chest" },
					{ t = "Kill the Glittering Grouper Brinetails circling it for 3 Diver's Key Fragments.", item = 271424, count = 3 },
					{ t = "Combine the fragments into the Diver's Key.", item = 271423 },
					{ t = "Unlock the chest." },
				} },
			{ m = 2512, x = 67.0, y = 28.0, n = "Ornate Bottle", v = 7589, q = 95836 },
			{ m = 2512, x = 67.3, y = 48.5, n = "Grave of Someone Forgotten", v = 7608, q = 95956,
				steps = {
					{ t = "Interact with the Forgotten Soldier and the Nameless Grave.", x = 67.3, y = 48.5, n = "Nameless Grave" },
					{ t = "Ask Zuzan about Jin'ta.", x = 69.1, y = 52.7, n = "Zuzan" },
					{ t = "Ask Nan'ja about Jin'ta.", x = 70.4, y = 58.5, n = "Nan'ja" },
					{ t = "Ask Ru'ko about Jin'ta.", x = 66.4, y = 57.2, n = "Ru'ko" },
					{ t = "Return to the grave and loot it.", x = 67.3, y = 48.5, n = "Nameless Grave" },
				} },
			{ m = 2512, x = 68.0, y = 65.9, n = "Lost Spirit", v = 7696, q = 95571,
				steps = {
					{ t = "Talk to the Lost Spirit.", x = 68.0, y = 65.9, n = "Lost Spirit" },
					{ t = "Take the Forgotten Trinket from the pillar.", x = 70.3, y = 64.5, n = "Forgotten Trinket", item = 269935 },
					{ t = "Bring the trinket back to the Lost Spirit to finish the conversation.", x = 68.0, y = 65.9, n = "Lost Spirit" },
				} },
			{ m = 2512, x = 70.6, y = 76.6, n = "Brine-Crusted Chest", v = 7627, q = 95995,
				steps = {
					{ t = "Dive the Bubbling Clams offshore until one yields a Luminescent Pearl.",
						x = 68.1, y = 80.3, n = "Bubbling Clam", item = 271815,
						spots = {
							{ x = 69.6, y = 82.5, n = "Bubbling Clam" },
							{ x = 70.9, y = 81.6, n = "Bubbling Clam" },
							{ x = 71.3, y = 83.3, n = "Bubbling Clam" },
						} },
					{ t = "Drop the pearl on the marked spot in the cave south of the Ring of Glory - Nacretta swaps it for the Dropped Key.", x = 70.6, y = 76.6, n = "Brine-Crusted Chest", item = 271881 },
					{ t = "Unlock the chest." },
				} },
			{ m = 2512, x = 71.9, y = 66.6, n = "Amani Privateer's Cache", q = 94569,
				steps = {
					{ t = "Fish a Grisly Morsel out of the Grisly Cod Pool.", x = 73.3, y = 65.9, n = "Grisly Cod Pool", item = 265525 },
					{ t = "Feed it to the Hungry Dolphin in the bay off the cache for the 5 minute Blue Water, Blue Sky buff.", aura = { 1269487, 1275730 } },
					{ t = "While the buff holds, loot the Privateer's Loop Half of Key from the Waterlogged Crate.", x = 73.1, y = 67.0, n = "Waterlogged Crate", item = 265610 },
					{ t = "And the Privateer's Teeth Half of Key from the Broken Urn.", x = 72.5, y = 68.4, n = "Broken Urn", item = 265603 },
					{ t = "Combine the halves into the Amani Privateer's Key and unlock the cache.", item = 265602 },
				} },
			{ m = 2512, x = 73.5, y = 56.5, n = "Crumbling Urn", q = 95558 },
			{ m = 2512, x = 75.4, y = 68.4, n = "Malfunctioning Staff", v = 7532, q = 95164 },
		},
	},
	[1297404] = {
		name = "Apophic Soul Crusher",
		method = "SPECIAL",
		itemId = 275657,
		lockBossName = "Azta'rec",
		coords = {
			{ m = 2512, x = 51.2, y = 31.0, n = "Venomfall Deeps", i = true },
		},
	},
	[1297405] = {
		name = "Primeval Skyfriend",
		method = "BOSS",
		itemId = 275658,
		lockBossName = "Ula'tek",
		groupSize = 20,
		instanceDifficulties = { 16 },
		coords = {
			{ m = 2509, x = 47.2, y = 21.7, n = "The Venomous Abyss", v = 8032, i = true },
		},
	},
	[1297407] = {
		name = "Hexflame Reaver",
		method = "NPC",
		itemId = 275659,
		lockBossName = "Ral'kala",
		coords = {
			{ m = 2512, x = 58.2, y = 48.7, n = "Image of Astalor Bloodsworn",
				steps = {
					{ t = "Unlock Preyhunter's Journey Rank 1 for Season 2." },
					{ t = "Toggle Nightmare mode with the Image of Astalor Bloodsworn at Tokka's Landing, or pick up a Nightmare Prey hunt in the zone.", x = 58.2, y = 48.7, n = "Image of Astalor Bloodsworn" },
					{ t = "Burn Ossified Relics at a Haunted Brazier (the blue brazier icons on the world map) until the bar fills. It's a public event, so any Nightmare-flagged player can feed it." },
					{ t = "Defeat Ral'kala when he spawns." },
				} },
		},
	},
	[1297408] = {
		name = "Preyhunter's Fury",
		method = "VENDOR",
		itemId = 275660,
		coords = {
			{ m = 2393, x = 55.7, y = 65.9, n = "Construct V'anore" },
		},
	},
	[1298808] = {
		name = "Corroded Soul Crusher",
		method = "VENDOR",
		itemId = 276162,
		coords = {
			{ m = 2393, x = 52.5, y = 78.8, n = "Telemancer Astrandis" },
		},
	},
	-- Topaz Skyfang / Ruby Writhe both drop from any of the 12
	-- Coiled Isle rares, so they share the same rare coordinates.
	-- dq = the rare's per-day kill credit.  It resets at daily reset, so
	-- a killed rare keeps its pin (greyed out) rather than losing it —
	-- the location still matters for tomorrow's route.
	[1299961] = {
		name = "Topaz Skyfang",
		method = "NPC",
		itemId = 276549,
		coords = {
			{ m = 2512, x = 24.8, y = 73.5, n = "Kari'zah the Forgotten", v = 7757, dq = 97122 },
			{ m = 2512, x = 31.7, y = 56.7, n = "Lockjaw the Snapper", v = 7688, dq = 96456 },
			{ m = 2512, x = 43.9, y = 50.8, n = "Hisstara the Raiser", v = 7689, dq = 96464 },
			{ m = 2512, x = 50.1, y = 69.0, n = "Siltmouth, the Unflappable", v = 7756, dq = 97112 },
			{ m = 2512, x = 52.0, y = 32.3, n = "Destra", v = 7550, dq = 95452 },
			{ m = 2512, x = 52.7, y = 70.7, n = "Farthik the Plunderer", v = 7694, dq = 96491 },
			{ m = 2512, x = 57.5, y = 68.2, n = "Coin-Eye Skully", v = 7484, dq = 94619 },
			{ m = 2512, x = 57.7, y = 40.2, n = "Sss'alik, The Rotten Claw", v = 7548, dq = 95447 },
			{ m = 2512, x = 52.1, y = 44.8, n = "Nar'zira", v = 7501, dq = 94860 },
			{ m = 2512, x = 69.5, y = 45.0, n = "Garsecg", v = 7500, dq = 94856 },
			{ m = 2512, x = 70.1, y = 63.5, n = "Big Mon", v = 7417, dq = 93829 },
		},
	},
	[1299963] = {
		name = "Violet-Backed Skyfang",
		method = "VENDOR",
		itemId = 276551,
		coords = {
			{ m = 2512, x = 58.8, y = 46.0, n = "Jan'sari the Watchful" },
		},
	},
	[1299965] = {
		name = "Emerald Skyfang",
		method = "SPECIAL",
		itemId = 276553,
		coords = {
			{ m = 2509, x = 51.2, y = 62.4, n = "Amani Foothold — Temple Patrols" },
		},
	},
	[1300776] = {
		name = "The Writhing Brood",
		method = "BOSS",
		itemId = 276804,
		lockBossName = "Zul'jan",
		groupSize = 5,
		instanceDifficulties = { 23 },
		coords = {
			{ m = 2509, x = 47.2, y = 67.6, n = "Altar of Fangs", i = true },
		},
	},
	-- Assault the Vault meta — the 12 Funerary Inscriptions are the
	-- only fixed-location component of the meta.
	[1300777] = {
		name = "Venomous Coiler",
		method = "SPECIAL",
		itemId = 276801,
		coords = {
			{ m = 2509, x = 38.0, y = 48.1, n = "To comrades", q = 98038 },
			{ m = 2509, x = 42.5, y = 33.0, n = "To a stranger", q = 98039 },
			{ m = 2509, x = 42.9, y = 39.9, n = "To sons", q = 98034 },
			{ m = 2509, x = 45.8, y = 61.8, n = "To failure", q = 98035 },
			{ m = 2509, x = 46.8, y = 7.6, n = "To a sister", q = 98037 },
			{ m = 2509, x = 47.2, y = 28.8, n = "To a father", q = 98036 },
			{ m = 2509, x = 49.5, y = 56.6, n = "To a daughter", q = 98029 },
			{ m = 2509, x = 52.2, y = 45.2, n = "To a lover", q = 98030 },
			{ m = 2509, x = 52.9, y = 33.9, n = "To a captain", q = 98033 },
			{ m = 2509, x = 55.3, y = 48.2, n = "To parents (Profaned Mausoleum)", q = 98031 },
			{ m = 2509, x = 55.6, y = 40.6, n = "To a dream", q = 98032 },
			{ m = 2509, x = 56.5, y = 22.9, n = "To a shield-bearer", q = 98040 },
		},
	},
	[1300778] = {
		name = "Indigo Coiled Horror",
		method = "VENDOR",
		itemId = 276802,
		coords = {
			{ m = 2512, x = 58.8, y = 46.0, n = "Jan'sari the Watchful" },
		},
	},
	[1300779] = {
		name = "Ruby Writhe",
		method = "NPC",
		itemId = 276803,
		coords = {
			{ m = 2512, x = 24.8, y = 73.5, n = "Kari'zah the Forgotten", v = 7757, dq = 97122 },
			{ m = 2512, x = 31.7, y = 56.7, n = "Lockjaw the Snapper", v = 7688, dq = 96456 },
			{ m = 2512, x = 43.9, y = 50.8, n = "Hisstara the Raiser", v = 7689, dq = 96464 },
			{ m = 2512, x = 50.1, y = 69.0, n = "Siltmouth, the Unflappable", v = 7756, dq = 97112 },
			{ m = 2512, x = 52.0, y = 32.3, n = "Destra", v = 7550, dq = 95452 },
			{ m = 2512, x = 52.7, y = 70.7, n = "Farthik the Plunderer", v = 7694, dq = 96491 },
			{ m = 2512, x = 57.5, y = 68.2, n = "Coin-Eye Skully", v = 7484, dq = 94619 },
			{ m = 2512, x = 57.7, y = 40.2, n = "Sss'alik, The Rotten Claw", v = 7548, dq = 95447 },
			{ m = 2512, x = 52.1, y = 44.8, n = "Nar'zira", v = 7501, dq = 94860 },
			{ m = 2512, x = 69.5, y = 45.0, n = "Garsecg", v = 7500, dq = 94856 },
			{ m = 2512, x = 70.1, y = 63.5, n = "Big Mon", v = 7417, dq = 93829 },
		},
	},
	[1301070] = {
		name = "Breath of Blight",
		method = "SPECIAL",
		itemId = 276881,
	},
	[1301074] = {
		name = "Breath of Ruin",
		method = "SPECIAL",
		itemId = 276882,
	},
	[1301775] = {
		name = "Umbral Ashes",
		method = "SPECIAL",
		itemId = 277192,
	},
}

MCL_GUIDE_DATA.zones = {
	[14] = { 279456, 279457, 279569, 279608, 279611, 279868 },
	[18] = { 48025, 1245198 },
	[21] = { 71342, 472479 },
	[23] = { 17481 },
	[32] = { 43900, 49379, 1247662 },
	[37] = { 432455 },
	[42] = { 36702, 229499 },
	[50] = { 24242, 96491, 96499 },
	[62] = { 288438, 288495, 288499, 288503, 288505 },
	[69] = { 88750 },
	[70] = { 69395 },
	[71] = { 107842, 107845, 110039 },
	[81] = { 26054 },
	[104] = { 62048, 420097 },
	[108] = { 41252 },
	[109] = { 40192 },
	[114] = { 59567, 59568 },
	[115] = { 59650 },
	[118] = { 72286 },
	[119] = { 61294 },
	[120] = { 54753, 60002, 63796 },
	[130] = { 59569 },
	[198] = { 97493, 101542 },
	[205] = { 98718 },
	[207] = { 88718, 88746 },
	[249] = { 88742, 88744 },   -- Cata Uldum: Throne of the Four Winds / Vortex Pinnacle raid drakes
	[310] = { 1218013 },
	[348] = { 1265784 },
	[376] = { 130965 },
	[379] = { 127158 },
	[390] = { 127170, 132036, 148417, 312751, 315014, 316722, 316723 },
	[418] = { 138424, 138425, 138426 },
	[504] = { 136471, 139442, 139448 },
	[507] = { 138423 },
	[534] = { 171619, 171630, 171837, 182912 },
	[535] = { 171824, 171828 },
	[539] = { 171830 },
	[542] = { 171636, 171851 },
	[543] = { 171621, 171849 },
	[550] = { 171620, 171622 },
	[554] = { 148476 },
	[630] = { 242881 },
	[634] = { 242882 },
	[641] = { 242875 },
	[646] = { 232519, 238454 },
	[650] = { 242874 },
	[680] = { 171827, 213134, 233364 },
	[790] = { 223018 },
	[862] = { 266058, 289083, 289555 },
	[863] = { 273541 },
	[864] = { 298367 },
	[882] = { 253107, 253662 },
	[885] = { 243651, 243652, 253088, 253661 },
	[895] = { 254813 },
	[909] = { 253660 },
	[1355] = { 275623, 294038, 300149, 300150 },
	[1462] = { 290718, 291492, 297157 },
	[1525] = { 332882, 332905 },
	[1527] = { 315847, 316275, 316337 },   -- Present-day (N'Zoth) Uldum: Amathet/Aqir assault mounts
	[1530] = { 312751, 315014, 315427, 316722, 316723 },
	[1533] = { 312765 },
	[1536] = { 327405, 332457, 332466, 332478, 332480, 336042, 336045, 344228, 344574, 344575, 344576 },
	[1543] = { 312762, 332904, 347810, 351195, 352309, 352441, 352742, 354351, 354352, 354353, 354359 },
	[1565] = { 312767, 334364, 334366, 342666 },
	[1740] = { 339632 },
	[1751] = { 363178 },
	[1961] = { 215545, 347250, 347536, 353859, 354357, 354360, 356501 },
	[1970] = { 342680, 368105, 368128, 368158 },
	[2024] = { 359622, 432610 },
	[2025] = { 414316, 414323, 414324, 414326, 414327, 414328, 414334 },
	[2129] = { 385266 },
	[2133] = { 408647 },
	[2200] = { 424476, 424484 },
	[2214] = { 449258, 449264 },
	[2215] = { 253058, 448941, 448979, 1228865 },
	[2248] = { 353877, 447213 },
	[2255] = { 451486 },
	[2298] = { 451491 },
	[2346] = { 466001, 466014, 466020, 466022, 466024, 466026, 473188, 1217760 },
	[2371] = { 1233561, 1240632, 1241076 },
	[2374] = { 466021 },
	[2403] = { 1218306, 1218307 },
	[2404] = { 315987, 1218229, 1218305 },
	[2472] = { 1241070 },
	[2479] = { 1261334 },
	[2480] = { 1260356 },
	[2492] = { 1263635 },
}

MCL_GUIDE_DATA.instanceToZone = {
	[141] = 114,
	[150] = 120,
	[155] = 115,
	[191] = 118,
	[233] = 50,
	[242] = 32,
	[243] = 32,
	[248] = 70,
	[258] = 108,
	[310] = 21,
	[317] = 23,
	[319] = 81,
	[324] = 207,
	[325] = 249,
	[328] = 249,
	[334] = 109,
	[337] = 50,
	[350] = 42,
	[367] = 198,
	[409] = 71,
	[435] = 18,
	[471] = 390,
	[508] = 504,
	[510] = 504,
	[567] = 390,
	[600] = 543,
	[670] = 534,
	[772] = 680,
	[794] = 42,
	[851] = 646,
	[910] = 885,
	[936] = 895,
	[1004] = 862,
	[1042] = 863,
	[1364] = 862,
	[1998] = 1543,
	[2047] = 1970,
	[2232] = 2200,
	[2291] = 2255,
	[2303] = 2214,
}

-- ─── Equivalent (alias) map IDs ──────────────────────────────
-- Some zones exist as several UiMapIDs — typically an older version and a
-- later, re-themed version (e.g. a Cataclysm/Zidormi "past" map and the
-- present-day map).  When these share the same physical terrain and
-- coordinate space, a mount indexed under one ID should also appear when
-- the World Map resolves to the sibling ID.  This matters because the map
-- can land on either ID depending on how the player navigated to it
-- (GetBestMapForUnit while standing in the zone vs. clicking in from the
-- continent map), which would otherwise make the visible pin set flip.
--
-- Each entry is a group of UiMapIDs that share the same coordinate space.
-- Only include IDs whose (x, y) coordinates line up 1:1.
MCL_GUIDE_DATA.mapEquivalents = {
	{ 249, 1527 },   -- Uldum: 249 = Cataclysm/Zidormi past, 1527 = BfA N'Zoth present
}
