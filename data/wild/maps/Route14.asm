Route14WildMons:
	def_grass_wildmons 15 ; encounter rate
IF DEF(_RED)
	db 26, ODDISH
	db 26, ODDISH
	db 24, GLOOM
	db 30, PIDGEOTTO
	db 28, GLOOM
	db 28, SCYTHER
	db 30, GLOOM
	db 28, VENONAT
	db 27, VENONAT
	db 33, VENOMOTH
ELIF DEF(_BLUE)
	db 26, BELLSPROUT
	db 26, BELLSPROUT
	db 24, WEEPINBELL
	db 30, PIDGEOTTO
	db 28, WEEPINBELL
	db 28, PINSIR
	db 30, WEEPINBELL
	db 28, VENONAT
	db 27, VENONAT
	db 33, VENOMOTH
ELSE
	db 26, ODDISH
	db 26, BELLSPROUT
	db 24, WEEPINBELL
	db 30, PIDGEOTTO
	db 28, GLOOM
	db 28, SCYTHER
	db 30, GLOOM
	db 28, VENONAT
	db 27, VENONAT
	db 33, VENOMOTH
ENDC
	end_grass_wildmons

	def_water_wildmons 0 ; encounter rate
	end_water_wildmons
