Route23WildMons:
	def_grass_wildmons 10 ; encounter rate
IF DEF(_BLUE)
	db 44, NIDORINO
	db 44, NIDORINA
	db 51, PERSIAN
	db 49, NIDOKING
	db 49, NIDOQUEEN
	db 50, FEAROW
	db 55, VICTREEBEL
	db 55, GOLDUCK
	db 55, NINETALES
	db 55, MAGNETON
ELSE
	db 44, NIDORINO
	db 44, NIDORINA
	db 51, PRIMEAPE
	db 49, NIDOKING
	db 49, NIDOQUEEN
	db 50, FEAROW
	db 55, VILEPLUME
	db 55, GOLDUCK
	db 55, ARCANINE
	db 55, MAGNETON
ENDC
	end_grass_wildmons

	def_water_wildmons 0 ; encounter rate
	end_water_wildmons
