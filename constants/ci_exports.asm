; Values the CI emulator tests (.github/scripts/smoke_test.py and
; scenario_tests.py) read from the .sym files, so they never parse assembly
; source. EXPORT only adds .sym entries; the ROMs are unchanged.

	; wStatusFlags3 bit for a warp started by a script (constants/ram_constants.asm)
	EXPORT BIT_WARP_FROM_CUR_SCRIPT
	EXPORT STARTER_LEVEL

	; maps
	EXPORT REDS_HOUSE_2F, REDS_HOUSE_1F, PALLET_TOWN, OAKS_LAB
	EXPORT POKEMON_TOWER_1F, POKEMON_TOWER_2F
	EXPORT CERULEAN_CITY, CERULEAN_TRASHED_HOUSE

	; Oak's lab script IDs are exported in scripts/OaksLab.asm

	; species
	EXPORT CHARMANDER, SQUIRTLE, BULBASAUR, WARTORTLE
	EXPORT PIKACHU, MEW, PIDGEY, GEODUDE, GASTLY, GENGAR, MACHOP, MACHAMP

	; charmap, for decoding the tilemap
	EXPORT DEF CI_CHAR_A EQU CHARVAL("A")
	EXPORT DEF CI_CHAR_LOWER_A EQU CHARVAL("a")
	EXPORT DEF CI_CHAR_0 EQU CHARVAL("0")
	EXPORT DEF CI_CHAR_CURSOR EQU CHARVAL("▶")
