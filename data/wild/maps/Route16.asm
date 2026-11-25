Route16WildMons:
	def_grass_wildmons 25 ; encounter rate
IF DEF(_RED)
	db 22, SPEAROW
	db 22, DODUO
	db 23, RATTATA
	db 24, DODUO
	db 24, GRIMER
	db 26, DODUO
	db 23, SPEAROW
	db 24, FEAROW
	db 25, RATICATE
	db 26, RATICATE
ELIF DEF(_BLUE)
	db 22, SPEAROW
	db 22, DODUO
	db 23, RATTATA
	db 24, DODUO
	db 24, GRIMER
	db 26, DODUO
	db 23, SPEAROW
	db 24, FEAROW
	db 25, RATICATE
	db 26, RATICATE
ELSE
	db 22, SPEAROW
	db 22, DODUO
	db 23, RATTATA
	db 24, DODUO
	db 24, EKANS
	db 26, DODUO
	db 23, SPEAROW
	db 24, FEAROW
	db 25, RATICATE
	db 26, RATICATE
ENDC
	end_grass_wildmons

	def_water_wildmons 0 ; encounter rate
	end_water_wildmons
