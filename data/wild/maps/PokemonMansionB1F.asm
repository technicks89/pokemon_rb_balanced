PokemonMansionB1FWildMons:
	def_grass_wildmons 10 ; encounter rate
IF DEF(_RED)
	db 37, RATICATE
	db 37, ELECTABUZZ
	db 36, GRIMER
	db 39, GRIMER
	db 40, MUK
	db 40, RATICATE
	db  7, DITTO
	db 40, ELECTABUZZ
	db 25, DITTO
	db 30, DITTO
ELIF DEF(_BLUE)
	db 37, RATICATE
	db 37, MAGMAR
	db 36, GRIMER
	db 39, GRIMER
	db 40, MUK
	db 40, RATICATE
	db  7, DITTO
	db 40, MAGMAR
	db 25, DITTO
	db 30, DITTO
ELSE
	db 37, RATICATE
	db 37, MAGMAR
	db 36, EKANS
	db 39, EKANS
	db 40, ARBOK
	db 40, RATICATE
	db  7, DITTO
	db 40, MAGMAR
	db 25, DITTO
	db 30, DITTO
ENDC
	end_grass_wildmons

	def_water_wildmons 0 ; encounter rate
	end_water_wildmons
