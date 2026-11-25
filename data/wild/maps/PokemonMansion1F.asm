PokemonMansion1FWildMons:
	def_grass_wildmons 10 ; encounter rate
IF DEF(_RED)
	db 34, RATTATA
	db 34, RATICATE
	db 33, GRIMER
	db 36, GROWLITHE
	db 37, RATTATA
	db 37, RATICATE
	db 32, GROWLITHE
	db 36, GRIMER
	db 40, ELECTABUZZ
	db 45, ELECTABUZZ
ELIF DEF(_BLUE)
	db 34, RATTATA
	db 34, RATICATE
	db 33, GRIMER
	db 36, VULPIX
	db 37, RATTATA
	db 37, RATICATE
	db 32, VULPIX
	db 36, GRIMER
	db 40, MAGMAR
	db 45, MAGMAR
ELSE
	db 34, RATTATA
	db 34, RATICATE
	db 33, EKANS
	db 36, GROWLITHE
	db 37, RATTATA
	db 37, RATICATE
	db 32, GROWLITHE
	db 36, EKANS
	db 40, MAGMAR
	db 45, MAGMAR
ENDC
	end_grass_wildmons

	def_water_wildmons 0 ; encounter rate
	end_water_wildmons
