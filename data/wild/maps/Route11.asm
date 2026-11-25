Route11WildMons:
	def_grass_wildmons 15 ; encounter rate
IF DEF(_RED)
	db 16, PIDGEY
	db 15, RATTATA
	db 18, EKANS
	db 17, DROWZEE
	db 17, EKANS
	db 18, DROWZEE
	db 20, PIDGEOTTO
	db 19, MAGNEMITE
	db 19, DROWZEE
	db 20, DROWZEE
ELIF DEF(_BLUE)
	db 16, PIDGEY
	db 15, RATTATA
	db 18, SANDSHREW
	db 17, DROWZEE
	db 17, SANDSHREW
	db 18, DROWZEE
	db 20, PIDGEOTTO
	db 19, MAGNEMITE
	db 19, DROWZEE
	db 20, DROWZEE
ELSE
	db 16, PIDGEY
	db 15, RATTATA
	db 18, SANDSHREW
	db 17, DROWZEE
	db 17, EKANS
	db 18, DROWZEE
	db 20, PIDGEOTTO
	db 19, MAGNEMITE
	db 19, DROWZEE
	db 20, DROWZEE
ENDC
	end_grass_wildmons

	def_water_wildmons 0 ; encounter rate
	end_water_wildmons
