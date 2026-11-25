Route2WildMons:
	def_grass_wildmons 25 ; encounter rate
IF DEF(_RED)
	db  5, RATTATA
	db  5, PIDGEY
	db  6, NIDORAN_F
	db  6, NIDORAN_M
	db  5, GROWLITHE
	db  6, PIDGEY
	db  7, GROWLITHE
	db  8, RATTATA
	db  8, PIDGEY
	db  8, PIDGEY
ELSE
	db  5, RATTATA
	db  5, PIDGEY
	db  6, NIDORAN_F
	db  6, NIDORAN_M
	db  5, VULPIX
	db  6, PIDGEY
	db  7, VULPIX
	db  8, RATTATA
	db  8, PIDGEY
	db  8, PIDGEY
ENDC
	end_grass_wildmons

	def_water_wildmons 0 ; encounter rate
	end_water_wildmons
