Route3WildMons:
	def_grass_wildmons 20 ; encounter rate
IF DEF(_BLUE)
	db  8, SPEAROW
	db  9, MEOWTH
	db 10, BELLSPROUT
	db  9, JIGGLYPUFF
	db 10, RATTATA
	db 10, RATTATA
	db 11, BELLSPROUT
	db 12, RATTATA
	db 13, SPEAROW
	db 14, SPEAROW
ELSE
	db  8, SPEAROW
	db  9, MANKEY
	db 10, ODDISH
	db  9, JIGGLYPUFF
	db 10, RATTATA
	db 10, RATTATA
	db 11, ODDISH
	db 12, RATTATA
	db 13, SPEAROW
	db 14, SPEAROW
ENDC
	end_grass_wildmons

	def_water_wildmons 0 ; encounter rate
	end_water_wildmons
