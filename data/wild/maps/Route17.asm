Route17WildMons:
	def_grass_wildmons 25 ; encounter rate
IF DEF(_RED)
	db 26, DODUO
	db 27, FEAROW
	db 27, DODUO
	db 28, GRIMER
	db 28, PONYTA
	db 29, GRIMER
	db 29, FEAROW
	db 28, DODUO
	db 32, PONYTA
	db 31, DODRIO
ELIF DEF(_BLUE)
	db 26, DODUO
	db 27, FEAROW
	db 27, DODUO
	db 28, GRIMER
	db 28, PONYTA
	db 29, GRIMER
	db 29, FEAROW
	db 28, DODUO
	db 32, PONYTA
	db 31, DODRIO
ELSE
	db 26, DODUO
	db 27, FEAROW
	db 27, DODUO
	db 28, EKANS
	db 28, GROWLITHE
	db 29, EKANS
	db 29, FEAROW
	db 28, DODUO
	db 32, GROWLITHE
	db 31, DODRIO
ENDC
	end_grass_wildmons

	def_water_wildmons 0 ; encounter rate
	end_water_wildmons
