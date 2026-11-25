PokemonMansion3FWildMons:
	def_grass_wildmons 10 ; encounter rate
IF DEF(_RED)
	db 37, RATTATA
	db 37, RATICATE
	db 36, GRIMER
	db 39, GRIMER
	db 40, MUK
	db 40, RATICATE
	db 42, MUK
	db 40, ELECTABUZZ
	db 42, ELECTABUZZ
	db 45, ELECTABUZZ
ELIF DEF(_BLUE)
	db 37, RATTATA
	db 37, RATICATE
	db 36, GRIMER
	db 39, GRIMER
	db 40, MUK
	db 40, RATICATE
	db 42, MUK
	db 40, MAGMAR
	db 42, MAGMAR
	db 45, MAGMAR
ELSE
	db 37, RATTATA
	db 37, RATICATE
	db 36, EKANS
	db 39, EKANS
	db 40, ARBOK
	db 40, RATICATE
	db 42, ARBOK
	db 40, MAGMAR
	db 42, MAGMAR
	db 45, MAGMAR
ENDC
	end_grass_wildmons

	def_water_wildmons 0 ; encounter rate
	end_water_wildmons
