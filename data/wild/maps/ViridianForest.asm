ViridianForestWildMons:
	def_grass_wildmons 25 ; encounter rate
IF DEF(_BLUE)
	db  4, CATERPIE
	db  4, WEEDLE
	db  7, PIDGEY
	db  7, PIKACHU
	db  5, BELLSPROUT
	db  6, METAPOD
	db  6, BELLSPROUT
	db  7, KAKUNA
	db  8, PIDGEY
	db  9, PIDGEOTTO
ELSE
	db  4, CATERPIE
	db  4, WEEDLE
	db  7, PIDGEY
	db  7, PIKACHU
	db  5, ODDISH
	db  6, METAPOD
	db  6, ODDISH
	db  7, KAKUNA
	db  8, PIDGEY
	db  9, PIDGEOTTO
ENDC
	end_grass_wildmons

	def_water_wildmons 0 ; encounter rate
	end_water_wildmons
