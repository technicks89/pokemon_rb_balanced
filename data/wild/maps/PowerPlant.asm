PowerPlantWildMons:
	def_grass_wildmons 10 ; encounter rate
IF DEF(_RED)
	db 30, MAGNEMITE
	db 33, MAGNETON
	db 35, MAGNETON
	db 33, VOLTORB
	db 37, ELECTRODE
	db 33, GRIMER
	db 37, MUK
	db 38, ELECTABUZZ
	db 39, ELECTABUZZ
	db 33, RAICHU
ELIF DEF(_BLUE)
	db 30, MAGNEMITE
	db 33, MAGNETON
	db 35, MAGNETON
	db 33, VOLTORB
	db 37, ELECTRODE
	db 33, GRIMER
	db 37, MUK
	db 38, MAGMAR
	db 39, MAGMAR
	db 33, RAICHU
ELSE
	db 30, MAGNEMITE
	db 33, MAGNETON
	db 35, MAGNETON
	db 33, VOLTORB
	db 37, ELECTRODE
	db 33, EKANS
	db 37, ARBOK
	db 38, ELECTABUZZ
	db 39, ELECTABUZZ
	db 33, RAICHU
ENDC
	end_grass_wildmons

	def_water_wildmons 0 ; encounter rate
	end_water_wildmons
