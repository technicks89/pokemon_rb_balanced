Route15WildMons:
	def_grass_wildmons 15 ; encounter rate
IF DEF(_RED)
	db 26, ODDISH
	db 26, ODDISH
	db 24, VENONAT
	db 32, PIDGEOTTO
	db 28, ODDISH
	db 28, ODDISH
	db 30, GLOOM
	db 30, GLOOM
	db 30, VENOMOTH
	db 34, VENOMOTH
ELIF DEF(_BLUE)
	db 26, BELLSPROUT
	db 26, BELLSPROUT
	db 24, VENONAT
	db 32, PIDGEOTTO
	db 28, BELLSPROUT
	db 28, BELLSPROUT
	db 30, WEEPINBELL
	db 30, WEEPINBELL
	db 30, VENOMOTH
	db 34, VENOMOTH
ELSE
	db 26, ODDISH
	db 26, BELLSPROUT
	db 24, VENONAT
	db 32, PIDGEOTTO
	db 28, ODDISH
	db 28, BELLSPROUT
	db 30, GLOOM
	db 30, WEEPINBELL
	db 30, VENOMOTH
	db 34, VENOMOTH
ENDC
	end_grass_wildmons

	def_water_wildmons 0 ; encounter rate
	end_water_wildmons
