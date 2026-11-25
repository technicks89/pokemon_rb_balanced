SeafoamIslandsB1FWildMons:
	def_grass_wildmons 10 ; encounter rate
IF DEF(_RED)
	db 27, ZUBAT
	db 26, KRABBY
	db 36, GOLBAT
	db 38, KINGLER
	db 37, GOLBAT
	db 33, SLOWPOKE
	db 38, DEWGONG
	db 28, KINGLER
	db 35, SLOWPOKE
	db 38, SLOWBRO
ELIF DEF(_BLUE)
	db 27, ZUBAT
	db 26, KRABBY
	db 36, GOLBAT
	db 38, KINGLER
	db 37, GOLBAT
	db 33, SLOWPOKE
	db 38, DEWGONG
	db 28, KINGLER
	db 35, SLOWPOKE
	db 38, SLOWBRO
ELSE
	db 27, ZUBAT
	db 26, KRABBY
	db 36, GOLBAT
	db 38, KINGLER
	db 37, GOLBAT
	db 33, SLOWPOKE
	db 38, JYNX
	db 28, KINGLER
	db 35, SLOWPOKE
	db 38, SLOWBRO
ENDC
	end_grass_wildmons

	def_water_wildmons 0 ; encounter rate
	end_water_wildmons
