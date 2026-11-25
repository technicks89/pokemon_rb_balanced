; Syntactic sugar macros

MACRO? lb ; r, hi, lo
	ld \1, ((\2) & $ff) << 8 + ((\3) & $ff)
ENDM

MACRO? ldpal
	ld \1, \2 << 6 | \3 << 4 | \4 << 2 | \5
ENDM

; Game mode checks (see the wDifficulty flags in constants/misc_constants.asm)

; nz if Hard rules apply (BIT_DIFFICULTY_HARD); clobbers a
MACRO test_hard_rules
	ld a, [wDifficulty]
	bit BIT_DIFFICULTY_HARD, a
ENDM

; nz if Hard rules apply to this battle: like test_hard_rules, except in link
; battles, which always use the Normal rules so both consoles draw the same
; random numbers; clobbers a
MACRO test_hard_battle_rules
	ld a, [wLinkState]
	cp LINK_STATE_BATTLING
	jr z, :+ ; z: not Hard
	test_hard_rules
:
ENDM

; nz if the player picks their starter (BIT_DIFFICULTY_PICK); clobbers a
MACRO test_pick_starter
	ld a, [wDifficulty]
	bit BIT_DIFFICULTY_PICK, a
ENDM

; Design patterns

MACRO ld_hli_a_string
	FOR n, CHARLEN(\1) - 1
		ld a, CHARVAL(STRCHAR(\1, n))
		ld [hli], a
	ENDR
	ld [hl], CHARVAL(STRCHAR(\1, CHARLEN(\1) - 1))
ENDM

MACRO dict
	IF \1 == 0
		and a
	ELSE
		cp \1
	ENDC
	jp z, \2
ENDM
