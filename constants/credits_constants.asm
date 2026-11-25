; CreditsTextPointers indexes (see data/credits/credits_text.asm)
	const_def
	const CRED_VERSION        ; $00
	const CRED_TAJIRI         ; $01
	const CRED_TA_OOTA        ; $02
	const CRED_MORIMOTO       ; $03
	const CRED_WATANABE       ; $04
	const CRED_MASUDE         ; $05
	const CRED_NISINO         ; $06
	const CRED_SUGIMORI       ; $07
	const CRED_NISHIDA        ; $08
	const CRED_MIYAMOTO       ; $09
	const CRED_KAWAGUCHI      ; $0A
	const CRED_ISHIHARA       ; $0B
	const CRED_YAMAUCHI       ; $0C
	const CRED_ZINNAI         ; $0D
	const CRED_HISHIDA        ; $0E
	const CRED_SAKAI          ; $0F
	const CRED_YAMAGUCHI      ; $10
	const CRED_YAMAMOTO       ; $11
	const CRED_TANIGUCHI      ; $12
	const CRED_NONOMURA       ; $13
	const CRED_FUZIWARA       ; $14
	const CRED_MATSUSIMA      ; $15
	const CRED_TOMISAWA       ; $16
	const CRED_KAWAMOTO       ; $17
	const CRED_KAKEI          ; $18
	const CRED_TSUCHIYA       ; $19
	const CRED_TA_NAKAMURA    ; $1A
	const CRED_YUDA           ; $1B
	const CRED_MON            ; $1C
	const CRED_DIRECTOR       ; $1D
	const CRED_PROGRAMMERS    ; $1E
	const CRED_CHAR_DESIGN    ; $1F
	const CRED_MUSIC          ; $20
	const CRED_SOUND_EFFECTS  ; $21
	const CRED_GAME_DESIGN    ; $22
	const CRED_MONSTER_DESIGN ; $23
	const CRED_GAME_SCENE     ; $24
	const CRED_PARAM          ; $25
	const CRED_MAP            ; $26
	const CRED_TEST           ; $27
	const CRED_SPECIAL        ; $28
	const CRED_PRODUCERS      ; $29
	const CRED_PRODUCER       ; $2A
	const CRED_EXECUTIVE      ; $2B
	const CRED_TAMADA         ; $2C
	const CRED_SA_OOTA        ; $2D
	const CRED_YOSHIKAWA      ; $2E
	const CRED_TO_OOTA        ; $2F
	const CRED_US_STAFF       ; $30
	const CRED_US_COORD       ; $31
	const CRED_TILDEN         ; $32
	const CRED_KAWAKAMI       ; $33
	const CRED_HI_NAKAMURA    ; $34
	const CRED_GIESE          ; $35
	const CRED_OSBORNE        ; $36
	const CRED_TRANS          ; $37
	const CRED_OGASAWARA      ; $38
	const CRED_IWATA          ; $39
	const CRED_IZUSHI         ; $3A
	const CRED_HARADA         ; $3B
	const CRED_MURAKAWA       ; $3C
	const CRED_FUKUI          ; $3D
	const CRED_CLUB           ; $3E
	const CRED_PAAD           ; $3F
	const CRED_CREATOR        ; Legacy/Yellow Balanced
	const CRED_DEVELOPER      ; Legacy/Yellow Balanced
	const CRED_EDITOR         ; Legacy/Yellow Balanced
	const CRED_MODERATORS     ; Legacy/Yellow Balanced
	const CRED_PLAYTESTERS    ; Legacy/Yellow Balanced
	const CRED_SPRITE_ARTISTS ; Legacy/Yellow Balanced
	const CRED_BACKSPRITE_ARTISTS ; Legacy/Yellow Balanced
	const CRED_TUTORIALS      ; Legacy/Yellow Balanced
	const CRED_PRET1          ; Legacy/Yellow Balanced
	const CRED_PRET2          ; Legacy/Yellow Balanced
	const CRED_PRET3          ; Legacy/Yellow Balanced
	const CRED_PRET4          ; Legacy/Yellow Balanced
	const CRED_SMITH_PLAYS_POKEMON ; Legacy/Yellow Balanced
	const CRED_SMITH          ; Legacy/Yellow Balanced
	const CRED_CRZSHADOWS     ; Legacy/Yellow Balanced
	const CRED_WEEBRA         ; Legacy/Yellow Balanced
	const CRED_AERO           ; Legacy/Yellow Balanced
	const CRED_ZACH           ; Legacy/Yellow Balanced
	const CRED_KARLOS         ; Legacy/Yellow Balanced
	const CRED_ISONA          ; Legacy/Yellow Balanced
	const CRED_REGI           ; Legacy/Yellow Balanced
	const CRED_DAILY          ; Legacy/Yellow Balanced
	const CRED_OBELISK        ; Legacy/Yellow Balanced
	const CRED_DISQ           ; Legacy/Yellow Balanced
	const CRED_BRICE          ; Legacy/Yellow Balanced
	const CRED_READERDRAGON   ; Legacy/Yellow Balanced
	const CRED_SABLE          ; Legacy/Yellow Balanced
	const CRED_SOUL           ; Legacy/Yellow Balanced
	const CRED_TALOS          ; Legacy/Yellow Balanced
	const CRED_ALAKADOOFF     ; Legacy/Yellow Balanced
	const CRED_RWNE           ; Legacy/Yellow Balanced
	const CRED_RANGI42        ; Legacy/Yellow Balanced
	const CRED_PLAGUEVONKARMA ; Legacy/Yellow Balanced
	const CRED_JOJOBEAR13     ; Legacy/Yellow Balanced
	const CRED_YAKINEED       ; Legacy/Yellow Balanced
	const CRED_PGATTIC        ; Legacy/Yellow Balanced
	const CRED_XILLICIS       ; Legacy/Yellow Balanced
	const CRED_DANNYE         ; Legacy/Yellow Balanced
	const CRED_SOUPPOTATO     ; Legacy/Yellow Balanced
	const CRED_VOLOVED        ; Legacy/Yellow Balanced
	const CRED_VEGANLIES2ME   ; Legacy/Yellow Balanced
	const CRED_SATOMEW        ; Legacy/Yellow Balanced
	const CRED_TPP            ; Legacy/Yellow Balanced
	const CRED_IDAIN          ; Legacy/Yellow Balanced
	const CRED_NAYRU62        ; Legacy/Yellow Balanced
	const CRED_JAAS           ; Legacy/Yellow Balanced
	const CRED_LONGLOSTSOUL   ; Legacy/Yellow Balanced
	const CRED_GHOSTMISSINGNO ; Legacy/Yellow Balanced
	const CRED_ZETANULL       ; Legacy/Yellow Balanced
	const CRED_CHAMBER        ; Legacy/Yellow Balanced
	const CRED_SOLOO993       ; Legacy/Yellow Balanced
	const CRED_BLUE_EMERALD   ; Legacy/Yellow Balanced
	const CRED_LAKE           ; Legacy/Yellow Balanced
	const CRED_NESLUG         ; Legacy/Yellow Balanced
	const CRED_TOM_WANG       ; Legacy/Yellow Balanced
	const CRED_YB_HEADER      ; Balanced
	const CRED_TECHNICKS89    ; Balanced
DEF NUM_CRED_STRINGS EQU const_value

	const_def -1, -1
	const CRED_TEXT_FADE_MON ; $FF
	const CRED_TEXT_MON      ; $FE
	const CRED_TEXT_FADE     ; $FD
	const CRED_TEXT          ; $FC
	const CRED_COPYRIGHT     ; $FB
	const CRED_THE_END       ; $FA
