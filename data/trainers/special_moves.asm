; Custom movesets for trainers' Pokémon (read by ReadTrainer).
; Entry format:
;	db trainer class, trainer number
;	repeat { db party position (1-6), move slot (1-4), move }
;	db 0
; The list ends with db -1.

SpecialTrainerMoves:
	db AGATHA, 1
	db 1, 1, MEGA_DRAIN
	db 2, 1, FLY
	db 2, 2, TOXIC
	db 2, 4, DOUBLE_TEAM
	db 4, 2, SUBSTITUTE
	db 5, 1, PSYCHIC_M
	db 5, 3, MEGA_DRAIN
	db 5, 4, THUNDER
	db 0

	db BRUNO, 1
	db 2, 3, ICE_PUNCH
	db 2, 4, THUNDERPUNCH
	db 3, 1, BODY_SLAM
	db 1, 1, EXPLOSION
	db 5, 1, BODY_SLAM
	db 5, 2, ROCK_SLIDE
	db 5, 3, EARTHQUAKE
	db 0

	db ERIKA, 1
	db 2, 1, BIND
	db 3, 1, ACID
	db 3, 2, SOLARBEAM
	db 3, 3, STUN_SPORE
	db 3, 4, SLEEP_POWDER
	db 0

	db BLAINE, 1
	db 4, 1, FIRE_BLAST
	db 4, 2, DOUBLE_EDGE
	db 4, 3, DIG
	db 0

	db KOGA, 1
	db 2, 1, ACID_ARMOR
	db 2, 3, MEGA_DRAIN
	db 0

	db LANCE, 1
	db 5, 1, WRAP
	db 5, 3, THUNDER_WAVE
	db 1, 1, FLY
	db 1, 2, SURF
	db 1, 3, SLAM
	db 4, 3, EARTHQUAKE
	db 0

	db LORELEI, 1
	db 3, 1, EARTHQUAKE
	db 3, 2, BLIZZARD
	db 2, 1, SURF
	db 2, 3, EXPLOSION
	db 1, 1, SURF
	db 1, 2, REST
	db 4, 2, BUBBLEBEAM
	db 4, 3, LOVELY_KISS
	db 5, 1, THUNDERBOLT
	db 5, 3, SURF
	db 0

	db BROCK, 1
	db 1, 3, ROCK_THROW
	db 2, 1, CONSTRICT
	db 2, 3, BIDE
	db 2, 4, BIND
	db 0

	db GIOVANNI, 1
	db 1, 1, ROCK_THROW
	db 1, 2, DIG
	db 1, 3, SCREECH
	db 1, 4, TAKE_DOWN
	db 3, 1, MEGA_PUNCH
	db 3, 2, SUBMISSION
	db 0

	db SABRINA, 1
	db 2, 1, LIGHT_SCREEN
	db 2, 2, MIMIC
	db 1, 1, REFLECT
	db 1, 2, PSYWAVE
	db 1, 3, PSYCHIC_M
	db 1, 4, RECOVER
	db 4, 1, THUNDER_WAVE
	db 0

	db GIOVANNI, 2
	db 2, 1, ICE_PUNCH
	db 2, 2, ROCK_SLIDE
	db 2, 3, SUBMISSION
	db 0

	db LT_SURGE, 1
	db 3, 1, THUNDERBOLT
	db 3, 2, THUNDER_WAVE
	db 3, 3, BODY_SLAM
	db 3, 4, SURF
	db 0

	db GIOVANNI, 3
	db 2, 1, EARTHQUAKE
	db 2, 2, SLASH
	db 2, 3, FISSURE
	db 2, 4, ROCK_SLIDE
	db 3, 1, EARTHQUAKE
	db 3, 2, ICE_BEAM
	db 3, 3, THUNDERBOLT
	db 3, 4, BODY_SLAM
	db 4, 1, EARTHQUAKE
	db 4, 2, BLIZZARD
	db 4, 3, THUNDER
	db 4, 4, SLUDGE
	db 1, 1, ROCK_SLIDE
	db 1, 2, EARTHQUAKE
	db 1, 3, SUBMISSION
	db 1, 4, THUNDERBOLT
	db 0

	db RIVAL2, 7
	db 4, 1, DOUBLE_TEAM
	db 4, 4, TRI_ATTACK
	db 0

	db RIVAL2, 8
	db 2, 1, SURF
	db 2, 2, ICE_BEAM
	db 2, 3, DOUBLE_EDGE
	db 2, 4, FLY
	db 4, 1, THUNDER_WAVE
	db 4, 4, TRI_ATTACK
	db 0

	db RIVAL2, 9
	db 4, 1, TRI_ATTACK
	db 0

	db RIVAL2, 10
	db 1, 1, DOUBLE_EDGE
	db 1, 2, TOXIC
	db 5, 1, TRI_ATTACK
	db 5, 4, THUNDER_WAVE
	db 0

	db RIVAL2, 11
	db 1, 1, DOUBLE_EDGE
	db 1, 2, SKY_ATTACK
	db 1, 3, TOXIC
	db 1, 4, DOUBLE_TEAM
	db 5, 1, TRI_ATTACK
	db 5, 4, THUNDER_WAVE
	db 0

	db RIVAL2, 12
	db 5, 1, TRI_ATTACK
	db 5, 4, THUNDER_WAVE
	db 0

	db RIVAL3, 1
	db 1, 1, TOXIC
	db 1, 2, HYPER_BEAM
	db 1, 4, DOUBLE_TEAM
	db 2, 1, DOUBLE_TEAM
	db 0

	db RIVAL3, 2
	db 2, 1, THUNDER_WAVE
	db 2, 4, DOUBLE_TEAM
	db 3, 3, HORN_DRILL
	db 3, 4, SUBMISSION
	db 4, 1, BLIZZARD
	db 4, 3, FLY
	db 5, 1, FIRE_BLAST
	db 5, 2, DIG
	db 5, 3, REST
	db 5, 4, HYPER_BEAM
	db 0

	db RIVAL3, 3
	db 2, 1, THUNDER_WAVE
	db 0

	db RIVAL3, 4
	db 1, 1, THUNDER_WAVE
	db 2, 1, ROCK_SLIDE
	db 2, 2, EARTHQUAKE
	db 2, 3, BODY_SLAM
	db 3, 1, DOUBLE_TEAM
	db 3, 3, BODY_SLAM
	db 3, 4, BLIZZARD
	db 4, 1, TOXIC
	db 4, 2, HYPER_BEAM
	db 4, 4, DOUBLE_TEAM
	db 5, 1, REFLECT
	db 5, 2, LEECH_SEED
	db 5, 4, SOFTBOILED
	db 6, 1, FIRE_BLAST
	db 6, 2, BODY_SLAM
	db 6, 3, REST
	db 6, 4, DIG
	db 0

	db BROCK, 2
	db 1, 1, BLIZZARD
	db 2, 1, FISSURE
	db 4, 1, BODY_SLAM
	db 5, 2, SOLARBEAM
	db 5, 3, CONFUSE_RAY
	db 6, 1, FLY
	db 6, 3, EARTHQUAKE
	db 6, 4, DOUBLE_EDGE
	db 0

	db MISTY, 2
	db 1, 1, ICE_BEAM
	db 1, 2, DOUBLE_TEAM
	db 2, 1, BLIZZARD
	db 3, 1, PSYCHIC_M
	db 3, 2, THUNDER
	db 4, 1, SURF
	db 4, 2, EARTHQUAKE
	db 4, 4, REFLECT
	db 5, 1, SUBSTITUTE
	db 5, 3, BLIZZARD
	db 6, 1, SURF
	db 6, 3, RECOVER
	db 6, 4, THUNDERBOLT
	db 0

	db LT_SURGE, 2
	db 1, 2, THUNDER_WAVE
	db 2, 1, THUNDER_WAVE
	db 2, 3, REFLECT
	db 3, 1, HEADBUTT
	db 3, 2, DIG
	db 4, 1, THUNDER
	db 4, 2, BLIZZARD
	db 4, 3, RECOVER
	db 5, 1, ICE_PUNCH
	db 5, 3, PSYCHIC_M
	db 6, 1, SURF
	db 6, 2, CUT
	db 6, 3, THUNDER
	db 6, 4, THUNDER_WAVE
	db 0

	db ERIKA, 2
	db 2, 1, BIND
	db 2, 2, BODY_SLAM
	db 1, 1, SWORDS_DANCE
	db 1, 2, WRAP
	db 3, 2, SLEEP_POWDER
	db 0

	db ERIKA, 3
	db 2, 2, STUN_SPORE
	db 2, 3, SOLARBEAM
	db 1, 4, SWORDS_DANCE
	db 3, 1, LEECH_SEED
	db 0

	db ERIKA, 4
	db 1, 3, STUN_SPORE
	db 2, 2, LEECH_SEED
	db 2, 3, SLEEP_POWDER
	db 2, 4, RAZOR_LEAF
	db 3, 1, LEECH_LIFE
	db 3, 3, SOLARBEAM
	db 4, 1, MEGA_DRAIN
	db 4, 2, SUBSTITUTE
	db 5, 1, MEGA_DRAIN
	db 5, 3, GROWTH
	db 6, 2, LEECH_SEED
	db 6, 3, SUBSTITUTE
	db 6, 4, MEGA_DRAIN
	db 0

	db KOGA, 2
	db 2, 2, MEGA_DRAIN
	db 2, 4, ACID_ARMOR
	db 4, 2, SLUDGE
	db 4, 3, THUNDERBOLT
	db 0

	db KOGA, 3
	db 1, 1, FLY
	db 1, 2, TOXIC
	db 1, 3, DOUBLE_TEAM
	db 1, 4, CONFUSE_RAY
	db 2, 3, MEGA_DRAIN
	db 2, 4, MINIMIZE
	db 3, 1, SURF
	db 3, 3, BLIZZARD
	db 3, 4, REFLECT
	db 4, 2, FIRE_BLAST
	db 4, 3, THUNDERBOLT
	db 4, 4, SLUDGE
	db 5, 2, EARTHQUAKE
	db 5, 3, ROCK_SLIDE
	db 6, 1, DOUBLE_TEAM
	db 6, 4, LEECH_LIFE
	db 0

	db SABRINA, 2
	db 2, 1, SUBSTITUTE
	db 2, 2, MIMIC
	db 2, 3, SUBSTITUTE
	db 2, 4, PSYCHIC_M
	db 1, 1, PSYWAVE
	db 4, 1, THUNDER_WAVE
	db 0

	db SABRINA, 3
	db 1, 1, THUNDERBOLT
	db 1, 4, THUNDER_WAVE
	db 2, 1, SUBSTITUTE
	db 2, 2, PSYWAVE
	db 3, 1, SURF
	db 3, 2, REFLECT
	db 4, 1, LOVELY_KISS
	db 4, 2, DREAM_EATER
	db 4, 3, BUBBLEBEAM
	db 5, 1, PSYCHIC_M
	db 5, 3, DOUBLE_TEAM
	db 5, 4, MEGA_DRAIN
	db 6, 1, THUNDER_WAVE
	db 0

	db BLAINE, 2
	db 1, 2, AGILITY
	db 1, 3, SOLARBEAM
	db 1, 4, HORN_DRILL
	db 2, 4, DIG
	db 3, 2, FIRE_BLAST
	db 3, 3, EARTHQUAKE
	db 3, 4, SWORDS_DANCE
	db 4, 2, CONFUSE_RAY
	db 4, 3, SOLARBEAM
	db 5, 1, FIRE_BLAST
	db 5, 2, DIG
	db 5, 3, DOUBLE_EDGE
	db 6, 1, THUNDERPUNCH
	db 6, 2, PSYCHIC_M
	db 6, 3, CONFUSE_RAY
	db 0

	db LORELEI, 2
	db 1, 4, BLIZZARD
	db 2, 1, THUNDER_WAVE
	db 2, 3, THUNDER
	db 2, 4, SURF
	db 3, 3, TOXIC
	db 3, 4, EXPLOSION
	db 4, 1, BLIZZARD
	db 4, 3, HORN_DRILL
	db 5, 1, LEECH_SEED
	db 6, 1, CONFUSE_RAY
	db 6, 2, PSYCHIC_M
	db 6, 3, SURF
	db 0

	db BRUNO, 2
	db 1, 1, SOFTBOILED
	db 1, 2, PSYCHIC_M
	db 1, 3, ICE_BEAM
	db 1, 4, THUNDERBOLT
	db 2, 3, MINIMIZE
	db 2, 4, FIRE_BLAST
	db 3, 1, DOUBLE_TEAM
	db 3, 2, SURF
	db 4, 1, BODY_SLAM
	db 4, 2, DOUBLE_TEAM
	db 4, 4, METRONOME
	db 5, 3, BODY_SLAM
	db 5, 4, SURF
	db 6, 1, EARTHQUAKE
	db 6, 2, HYPER_BEAM
	db 6, 3, ROCK_SLIDE
	db 0

	db AGATHA, 2
	db 1, 2, LOVELY_KISS
	db 1, 3, REFLECT
	db 2, 1, FIRE_BLAST
	db 2, 2, THUNDERBOLT
	db 2, 3, SURF
	db 3, 1, THUNDER_WAVE
	db 3, 4, SUBSTITUTE
	db 4, 1, SLEEP_POWDER
	db 4, 2, DOUBLE_EDGE
	db 4, 3, LEECH_SEED
	db 5, 2, EARTHQUAKE
	db 6, 1, CONFUSE_RAY
	db 6, 3, EXPLOSION
	db 6, 4, THUNDERBOLT
	db 0

	db LANCE, 2
	db 1, 1, DRAGON_RAGE
	db 1, 2, FIRE_BLAST
	db 1, 3, HYPER_BEAM
	db 1, 4, DIG
	db 2, 1, THUNDER_WAVE
	db 2, 4, PSYCHIC_M
	db 3, 1, SELFDESTRUCT
	db 3, 2, EARTHQUAKE
	db 3, 3, REFLECT
	db 4, 1, SLASH
	db 4, 2, FIRE_BLAST
	db 4, 3, EARTHQUAKE
	db 4, 4, DOUBLE_TEAM
	db 5, 1, HYPER_BEAM
	db 5, 2, SUBMISSION
	db 5, 3, EARTHQUAKE
	db 5, 4, ROCK_SLIDE
	db 6, 1, THUNDER
	db 6, 2, THUNDER_WAVE
	db 6, 3, BLIZZARD
	db 0

	db PROF_OAK, 1
	db 1, 1, HYPER_BEAM
	db 1, 2, EARTHQUAKE
	db 1, 3, BLIZZARD
	db 1, 4, THUNDER
	db 2, 1, FIRE_BLAST
	db 2, 2, EARTHQUAKE
	db 2, 3, SLASH
	db 2, 4, DOUBLE_TEAM
	db 3, 2, SWORDS_DANCE
	db 3, 3, EARTHQUAKE
	db 3, 4, SLEEP_POWDER
	db 4, 1, REFLECT
	db 4, 2, EARTHQUAKE
	db 5, 2, REST
	db 5, 2, AMNESIA
	db 5, 3, PSYCHIC_M
	db 6, 1, EARTHQUAKE
	db 6, 2, ROCK_SLIDE
	db 6, 3, SLUDGE
	db 6, 4, BLIZZARD
	db 0

	db PROF_OAK, 2
	db 1, 1, HYPER_BEAM
	db 1, 2, EARTHQUAKE
	db 1, 3, BLIZZARD
	db 1, 4, THUNDER
	db 2, 1, THUNDER_WAVE
	db 3, 1, BUBBLEBEAM
	db 3, 4, REFLECT
	db 4, 1, FIRE_BLAST
	db 4, 2, SOLARBEAM
	db 5, 1, AMNESIA
	db 5, 2, REFLECT
	db 5, 3, REST
	db 6, 1, EARTHQUAKE
	db 6, 2, ROCK_SLIDE
	db 6, 3, THUNDER
	db 6, 4, SLUDGE
	db 0

	db SMITH, 1
	db 1, 1, SKY_ATTACK
	db 1, 3, FIRE_BLAST
	db 2, 1, MEGA_DRAIN
	db 2, 3, PSYCHIC_M
	db 2, 4, THUNDERBOLT
	db 3, 1, SURF
	db 3, 4, SWORDS_DANCE
	db 4, 1, THUNDER_WAVE
	db 5, 1, BLIZZARD
	db 5, 2, FIRE_BLAST
	db 5, 3, HYPER_BEAM
	db 5, 4, EARTHQUAKE
	db 6, 1, RECOVER
	db 6, 3, SURF
	db 6, 4, THUNDERBOLT
	db 0

	db CRAIG, 1
	db 1, 2, THUNDERBOLT
	db 1, 4, DIG
	db 2, 1, SKY_ATTACK
	db 2, 3, EARTHQUAKE
	db 3, 1, MEGA_DRAIN
	db 3, 2, SOFTBOILED
	db 3, 4, REFLECT
	db 4, 1, SURF
	db 4, 2, PSYCHIC_M
	db 4, 4, AMNESIA
	db 5, 2, EXPLOSION
	db 5, 3, REFLECT
	db 6, 1, HYPER_BEAM
	db 6, 2, DIG
	db 6, 4, REFLECT
	db 0

	db WEEBRA, 1
	db 1, 1, METRONOME
	db 1, 4, EARTHQUAKE
	db 2, 1, PSYCHIC_M
	db 3, 1, FLY
	db 3, 2, CUT
	db 3, 4, HYPER_BEAM
	db 4, 1, TOXIC
	db 4, 2, REFLECT
	db 4, 3, ICE_BEAM
	db 5, 1, BODY_SLAM
	db 6, 1, SEISMIC_TOSS
	db 6, 2, HYPER_BEAM
	db 6, 3, METRONOME
	db 6, 4, EARTHQUAKE
	db 0

	db JOY, 1
	db 1, 1, REST
	db 1, 2, DOUBLE_TEAM
	db 1, 3, FISSURE
	db 2, 2, ICE_BEAM
	db 2, 3, AMNESIA
	db 2, 4, DOUBLE_TEAM
	db 3, 1, RECOVER
	db 3, 3, THUNDER_WAVE
	db 3, 4, SUBSTITUTE
	db 4, 1, REFLECT
	db 4, 2, BLIZZARD
	db 4, 3, RECOVER
	db 4, 4, THUNDER_WAVE
	db 5, 1, SOFTBOILED
	db 5, 2, REFLECT
	db 5, 3, DREAM_EATER
	db 6, 1, SOFTBOILED
	db 6, 2, REFLECT
	db 6, 3, EGG_BOMB
	db 6, 4, THUNDER_WAVE
	db 0

	db JENNY, 1
	db 1, 1, TAKE_DOWN
	db 1, 4, TOXIC
	db 2, 1, SURF
	db 2, 2, EARTHQUAKE
	db 2, 4, BODY_SLAM
	db 3, 2, SLEEP_POWDER
	db 3, 3, MIMIC
	db 4, 1, PSYCHIC_M
	db 4, 4, THUNDERBOLT
	db 5, 4, LEECH_LIFE
	db 6, 1, REFLECT
	db 6, 2, FIRE_BLAST
	db 6, 3, BODY_SLAM
	db 6, 4, DIG
	db 0

	db -1 ; end
