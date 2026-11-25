CeruleanCave2FWildMons:
	def_grass_wildmons 15 ; encounter rate
IF DEF(_RED)
	db 64, GRAVELER
	db 63, ARBOK
	db 62, WIGGLYTUFF
	db 61, MAROWAK
	db 65, DODRIO
	db 60, DITTO
	db 64, MAGNETON
	db 63, CHANSEY
	db 64, MAGNETON
	db 65, RAICHU
ELSE
	db 64, GRAVELER
	db 63, SANDSLASH
	db 62, WIGGLYTUFF
	db 61, MAROWAK
	db 65, DODRIO
	db 60, DITTO
	db 64, MAGNETON
	db 63, CHANSEY
	db 64, MAGNETON
	db 65, RAICHU
ENDC
	end_grass_wildmons

	def_water_wildmons 0 ; encounter rate
	end_water_wildmons
