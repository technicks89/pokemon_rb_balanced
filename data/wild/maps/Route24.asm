Route24WildMons:
	def_grass_wildmons 25 ; encounter rate
IF DEF(_RED)
	db 12, PIDGEY
	db 12, ODDISH
	db 13, ABRA
	db 14, ODDISH
	db 15, GROWLITHE
	db 14, ODDISH
	db 13, VENONAT
	db 16, VENONAT
	db 17, PIDGEY
	db 17, PIDGEOTTO
ELIF DEF(_BLUE)
	db 12, PIDGEY
	db 12, BELLSPROUT
	db 13, ABRA
	db 14, BELLSPROUT
	db 15, VULPIX
	db 14, BELLSPROUT
	db 13, VENONAT
	db 16, VENONAT
	db 17, PIDGEY
	db 17, PIDGEOTTO
ELSE
	db 12, PIDGEY
	db 12, BELLSPROUT
	db 13, ABRA
	db 14, ODDISH
	db 15, GROWLITHE
	db 14, BELLSPROUT
	db 13, VENONAT
	db 16, VENONAT
	db 17, PIDGEY
	db 17, PIDGEOTTO
ENDC
	end_grass_wildmons

	def_water_wildmons 0 ; encounter rate
	end_water_wildmons
