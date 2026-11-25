CeruleanCave1FWildMons:
	def_grass_wildmons 10 ; encounter rate
IF DEF(_RED)
	db 64, RHYDON
	db 63, GRAVELER
	db 62, MAGNETON
	db 61, CHANSEY
	db 65, CHANSEY
	db 60, DITTO
	db 64, VILEPLUME
	db 63, VILEPLUME
	db 64, RAICHU
	db 65, RAICHU
ELIF DEF(_BLUE)
	db 64, RHYDON
	db 63, GRAVELER
	db 62, MAGNETON
	db 61, CHANSEY
	db 65, CHANSEY
	db 60, DITTO
	db 64, VICTREEBEL
	db 63, VICTREEBEL
	db 64, RAICHU
	db 65, RAICHU
ELSE
	db 64, RHYDON
	db 63, GRAVELER
	db 62, MAGNETON
	db 61, LICKITUNG
	db 65, CHANSEY
	db 60, DITTO
	db 64, VILEPLUME
	db 63, VICTREEBEL
	db 64, RAICHU
	db 65, RAICHU
ENDC
	end_grass_wildmons

	def_water_wildmons 0 ; encounter rate
	end_water_wildmons
