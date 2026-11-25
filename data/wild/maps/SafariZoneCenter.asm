SafariZoneCenterWildMons:
	def_grass_wildmons 30 ; encounter rate
IF DEF(_RED)
	db 32, NIDORINO
	db 32, NIDORINA
	db 35, EXEGGCUTE
	db 34, RHYHORN
	db 36, NIDOKING
	db 36, NIDOQUEEN
	db 36, GLOOM
	db 37, GLOOM
	db 35, TANGELA
	db 32, CHANSEY
ELIF DEF(_BLUE)
	db 32, NIDORINO
	db 32, NIDORINA
	db 35, EXEGGCUTE
	db 34, RHYHORN
	db 36, NIDOKING
	db 36, NIDOQUEEN
	db 36, WEEPINBELL
	db 37, WEEPINBELL
	db 35, TANGELA
	db 32, CHANSEY
ELSE
	db 32, NIDORINO
	db 32, NIDORINA
	db 35, EXEGGCUTE
	db 34, RHYHORN
	db 36, NIDOKING
	db 36, NIDOQUEEN
	db 36, WEEPINBELL
	db 37, WEEPINBELL
	db 35, LICKITUNG
	db 32, CHANSEY
ENDC
	end_grass_wildmons

	def_water_wildmons 0 ; encounter rate
	end_water_wildmons
