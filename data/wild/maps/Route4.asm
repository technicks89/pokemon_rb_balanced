Route4WildMons:
	def_grass_wildmons 20 ; encounter rate
IF DEF(_RED)
	db 11, SPEAROW
	db 11, EKANS
	db 12, MANKEY
	db 13, DODUO
	db 13, EKANS
	db 13, RATTATA
	db 14, EKANS
	db 12, PSYDUCK
	db 13, PSYDUCK
	db 15, PSYDUCK
ELIF DEF(_BLUE)
	db 11, SPEAROW
	db 11, SANDSHREW
	db 12, MEOWTH
	db 13, DODUO
	db 13, SANDSHREW
	db 13, RATTATA
	db 14, SANDSHREW
	db 12, PSYDUCK
	db 13, PSYDUCK
	db 15, PSYDUCK
ELSE
	db 11, SPEAROW
	db 11, EKANS
	db 12, MANKEY
	db 13, FARFETCHD
	db 13, SANDSHREW
	db 13, RATTATA
	db 14, SANDSHREW
	db 12, PSYDUCK
	db 13, PSYDUCK
	db 15, PSYDUCK
ENDC
	end_grass_wildmons

	def_water_wildmons 0 ; encounter rate
	end_water_wildmons
