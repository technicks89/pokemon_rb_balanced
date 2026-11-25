SafariZoneEastWildMons:
	def_grass_wildmons 30 ; encounter rate
IF DEF(_RED)
	db 32, TAUROS
	db 33, RHYHORN
	db 35, EXEGGCUTE
	db 34, TAUROS
	db 36, CUBONE
	db 36, MAROWAK
	db 36, SCYTHER
	db 37, SCYTHER
	db 35, CHANSEY
	db 40, SCYTHER
ELIF DEF(_BLUE)
	db 32, TAUROS
	db 33, RHYHORN
	db 35, EXEGGCUTE
	db 34, TAUROS
	db 36, CUBONE
	db 36, MAROWAK
	db 36, PINSIR
	db 37, PINSIR
	db 35, CHANSEY
	db 40, PINSIR
ELSE
	db 32, TAUROS
	db 33, RHYHORN
	db 35, EXEGGCUTE
	db 34, TAUROS
	db 36, CUBONE
	db 36, MAROWAK
	db 36, SCYTHER
	db 37, PINSIR
	db 35, CHANSEY
	db 40, SCYTHER
ENDC
	end_grass_wildmons

	def_water_wildmons 0 ; encounter rate
	end_water_wildmons
