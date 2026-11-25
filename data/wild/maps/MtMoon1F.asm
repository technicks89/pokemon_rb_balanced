MtMoon1FWildMons:
	def_grass_wildmons 10 ; encounter rate
IF DEF(_RED)
	db  8, ZUBAT
	db  9, CLEFAIRY
	db 10, GEODUDE
	db  6, ZUBAT
	db  7, CLEFAIRY
	db 10, EKANS
	db 10, GEODUDE
	db 11, EKANS
	db 12, EKANS
	db 12, CLEFAIRY
ELSE
	db  8, ZUBAT
	db  9, CLEFAIRY
	db 10, GEODUDE
	db  6, ZUBAT
	db  7, CLEFAIRY
	db 10, SANDSHREW
	db 10, GEODUDE
	db 11, SANDSHREW
	db 12, SANDSHREW
	db 12, CLEFAIRY
ENDC
	end_grass_wildmons

	def_water_wildmons 0 ; encounter rate
	end_water_wildmons
