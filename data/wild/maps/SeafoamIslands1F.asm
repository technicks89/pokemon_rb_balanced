SeafoamIslands1FWildMons:
	def_grass_wildmons 15 ; encounter rate
IF DEF(_RED)
	db 25, ZUBAT
	db 30, KRABBY
	db 32, KRABBY
	db 33, GOLBAT
	db 35, GOLBAT
	db 32, SLOWPOKE
	db 35, SLOWPOKE
	db 32, GOLBAT
	db 35, DEWGONG
	db 36, DEWGONG
ELIF DEF(_BLUE)
	db 25, ZUBAT
	db 30, KRABBY
	db 32, KRABBY
	db 33, GOLBAT
	db 35, GOLBAT
	db 32, SLOWPOKE
	db 35, SLOWPOKE
	db 32, GOLBAT
	db 35, DEWGONG
	db 36, DEWGONG
ELSE
	db 25, ZUBAT
	db 30, KRABBY
	db 32, KRABBY
	db 33, GOLBAT
	db 35, GOLBAT
	db 32, SLOWPOKE
	db 35, SLOWPOKE
	db 32, GOLBAT
	db 35, JYNX
	db 36, JYNX
ENDC
	end_grass_wildmons

	def_water_wildmons 0 ; encounter rate
	end_water_wildmons
