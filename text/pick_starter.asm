; Pick Starter mode texts.

; In the intro, before the picker (PickStarterIntroMenu)
_PickStarterIntroText::
	text "PROF.OAK has a"
	line "#MON for you to"
	cont "start your"
	cont "journey."

	para "Which one do you"
	line "want?"

	para "UP/DOWN: look"
	line "LEFT/RIGHT: page"
	cont "SELECT: more info"
	cont "A: choose"
	prompt

; Oak's lab: whichever ball the player takes holds the picked Pokémon
_OaksLabPickStarterText::
	text "So! You want"
	line "@"
	text_ram wNameBuffer
	text "?"
	done

; The rival's comment on the player's starter in Oak's lab
; (PickStarterRivalComment), before his first battle.

_PickStarterRivalLegendaryText::
	text "<RIVAL>: What?!"
	line "Gramps gave you"
	cont "a legendary"
	cont "#MON?!"

	para "That's not fair!"
	prompt

_PickStarterRivalCantAttackText::
	text "<RIVAL>: Ha! Your"
	line "@"
	text_ram wNameBuffer
	text " can't"
	cont "even attack!"

	para "This'll be easy!"
	prompt

_PickStarterRivalCounterText::
	text "<RIVAL>: Heh!"
	line "Your @"
	text_ram wNameBuffer
	text "?"
	cont "My @"
	text_ram wStringBuffer
	text_start
	cont "can handle that!"
	prompt

; the picker's confirmation (PickStarter_Choose)
_PickStarterConfirmText::
	text "So, you want"
	line "@"
	text_ram wNameBuffer
	text "?"
	done

_PickStarterConfirmCantAttackText::
	text "So, you want"
	line "@"
	text_ram wNameBuffer
	text "?"

	para "It can't attack"
	line "yet. Are you sure?"
	done

; before his first battle, around PickStarterRivalComment
_OaksLabRivalWaitText::
	text "<RIVAL>: Wait"
	line "<PLAYER>!"
	cont "Let's check out"
	cont "our #MON!"
	prompt

_OaksLabRivalComeOnText::
	text "Come on, I'll take"
	line "you on!"
	done
