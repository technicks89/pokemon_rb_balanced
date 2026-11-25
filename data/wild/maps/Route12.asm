Route12WildMons:
	def_grass_wildmons 15 ; encounter rate
IF DEF(_RED)
	db 25, ODDISH
	db 25, ODDISH
	db 28, PIDGEY
	db 28, PIDGEOTTO
	db 28, ODDISH
	db 29, TANGELA
	db 29, GLOOM
	db 29, GLOOM
	db 26, DODUO
	db 31, DODUO
ELIF DEF(_BLUE)
	db 25, BELLSPROUT
	db 25, BELLSPROUT
	db 28, PIDGEY
	db 28, PIDGEOTTO
	db 28, BELLSPROUT
	db 29, TANGELA
	db 29, WEEPINBELL
	db 29, WEEPINBELL
	db 26, DODUO
	db 31, DODUO
ELSE
	db 25, ODDISH
	db 25, BELLSPROUT
	db 28, PIDGEY
	db 28, PIDGEOTTO
	db 28, ODDISH
	db 29, LICKITUNG
	db 29, GLOOM
	db 29, WEEPINBELL
	db 26, FARFETCHD
	db 31, FARFETCHD
ENDC
	end_grass_wildmons

	def_water_wildmons 3 ; encounter rate
	db 15, SLOWPOKE
	db 15, SLOWPOKE
	db 15, SLOWPOKE
	db 15, SLOWPOKE
	db 15, SLOWPOKE
	db 15, SLOWPOKE
	db 15, SLOWPOKE
	db 15, SLOWPOKE
	db 15, SLOWBRO
	db 20, SLOWBRO
	end_water_wildmons
