Route7WildMons:
	def_grass_wildmons 15 ; encounter rate
IF DEF(_RED)
	db 20, GROWLITHE
	db 22, PIDGEY
	db 20, RATTATA
	db 22, KOFFING
	db 23, KOFFING
	db 24, PIDGEOTTO
	db 26, ABRA
	db 19, JIGGLYPUFF
	db 24, JIGGLYPUFF
	db 30, JIGGLYPUFF
ELIF DEF(_BLUE)
	db 20, VULPIX
	db 22, PIDGEY
	db 20, RATTATA
	db 22, KOFFING
	db 23, KOFFING
	db 24, PIDGEOTTO
	db 26, ABRA
	db 19, JIGGLYPUFF
	db 24, JIGGLYPUFF
	db 30, JIGGLYPUFF
ELSE
	db 20, VULPIX
	db 22, PIDGEY
	db 20, RATTATA
	db 22, EKANS
	db 23, EKANS
	db 24, PIDGEOTTO
	db 26, ABRA
	db 19, JIGGLYPUFF
	db 24, JIGGLYPUFF
	db 30, JIGGLYPUFF
ENDC
	end_grass_wildmons

	def_water_wildmons 0 ; encounter rate
	end_water_wildmons
