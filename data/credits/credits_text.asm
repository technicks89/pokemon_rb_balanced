CreditsTextPointers:
; entries correspond to CRED_* constants
	table_width 2
	dw CredVersion
	dw CredTajiri
	dw CredTaOota
	dw CredMorimoto
	dw CredWatanabe
	dw CredMasuda
	dw CredNisino
	dw CredSugimori
	dw CredNishida
	dw CredMiyamoto
	dw CredKawaguchi
	dw CredIshihara
	dw CredYamauchi
	dw CredZinnai
	dw CredHishida
	dw CredSakai
	dw CredYamaguchi
	dw CredYamamoto
	dw CredTaniguchi
	dw CredNonomura
	dw CredFuziwara
	dw CredMatsusima
	dw CredTomisawa
	dw CredKawamoto
	dw CredKakei
	dw CredTsuchiya
	dw CredTaNakamura
	dw CredYuda
	dw CredMon
	dw CredDirector
	dw CredProgrammers
	dw CredCharDesign
	dw CredMusic
	dw CredSoundEffects
	dw CredGameDesign
	dw CredMonsterDesign
	dw CredGameScene
	dw CredParam
	dw CredMap
	dw CredTest
	dw CredSpecial
	dw CredProducers
	dw CredProducer
	dw CredExecutive
	dw CredTamada
	dw CredSaOota
	dw CredYoshikawa
	dw CredToOota
	dw CredUSStaff
	dw CredUSCoord
	dw CredTilden
	dw CredKawakami
	dw CredHiNakamura
	dw CredGiese
	dw CredOsborne
	dw CredTrans
	dw CredOgasawara
	dw CredIwata
	dw CredIzushi
	dw CredHarada
	dw CredMurakawa
	dw CredFukui
	dw CredClub
	dw CredPAAD
	dw CreditsText_Creator
	dw CreditsText_Developer
	dw CreditsText_Editor
	dw CreditsText_Moderators
	dw CreditsText_Playtesters
	dw CreditsText_SpriteArtists
	dw CreditsText_BackspriteArtists
	dw CreditsText_Tutorials
	dw CreditsText_Pret1
	dw CreditsText_Pret2
	dw CreditsText_Pret3
	dw CreditsText_Pret4
	dw CreditsText_SmithPlaysPokemon
	dw CreditsText_Smith
	dw CreditsText_cRzShadows
	dw CreditsText_Weebra
	dw CreditsText_Aero
	dw CreditsText_Zach
	dw CreditsText_Karlos
	dw CreditsText_Isona
	dw CreditsText_Regi
	dw CreditsText_Daily
	dw CreditsText_Obelisk
	dw CreditsText_Disq
	dw CreditsText_Brice
	dw CreditsText_ReaderDragon
	dw CreditsText_Sable
	dw CreditsText_Soul
	dw CreditsText_Talos
	dw CreditsText_Alakadoof
	dw CreditsText_Rwne
	dw CreditsText_Rangi42
	dw CreditsText_PlagueVonKarma
	dw CreditsText_Jojobear13
	dw CreditsText_YakiNeen
	dw CreditsText_Pgattic
	dw CreditsText_Xillicis
	dw CreditsText_Dannye
	dw CreditsText_SoupPotato
	dw CreditsText_Voloved
	dw CreditsText_Veganlies2me
	dw CreditsText_SatoMew
	dw CreditsText_TPP
	dw CreditsText_Idain
	dw CreditsText_Nayru62
	dw CreditsText_Jaas
	dw CreditsText_Longlostsoul
	dw CreditsText_GhostMissingNo
	dw CreditsText_ZetaNull
	dw CreditsText_Chamber
	dw CreditsText_Soloo993
	dw CreditsText_BlueEmerald
	dw CreditsText_Lake
	dw CreditsText_Neslug
	dw CreditsText_TomWang
	dw CreditsText_YBHeader
	dw CreditsText_Technicks89
	assert_table_length NUM_CRED_STRINGS

CredVersion:
IF DEF(_RED)
	db -8, "RED VERSION STAFF@"
ENDC
IF DEF(_BLUE)
	db -8, "BLUE VERSION STAFF@"
ENDC
IF DEF(_GREEN)
	db -9, "GREEN VERSION STAFF@"
ENDC
CredTajiri:
	db -6, "SATOSHI TAJIRI@"
CredTaOota:
	db -6, "TAKENORI OOTA@"
CredMorimoto:
	db -7, "SHIGEKI MORIMOTO@"
CredWatanabe:
	db -7, "TETSUYA WATANABE@"
CredMasuda:
	db -6, "JUNICHI MASUDA@"
CredNisino:
	db -5, "KOHJI NISINO@"
CredSugimori:
	db -5, "KEN SUGIMORI@"
CredNishida:
	db -6, "ATSUKO NISHIDA@"
CredMiyamoto:
	db -7, "SHIGERU MIYAMOTO@"
CredKawaguchi:
	db -8, "TAKASHI KAWAGUCHI@"
CredIshihara:
	db -8, "TSUNEKAZU ISHIHARA@"
CredYamauchi:
	db -7, "HIROSHI YAMAUCHI@"
CredZinnai:
	db -7, "HIROYUKI ZINNAI@"
CredHishida:
	db -7, "TATSUYA HISHIDA@"
CredSakai:
	db -6, "YASUHIRO SAKAI@"
CredYamaguchi:
	db -7, "WATARU YAMAGUCHI@"
CredYamamoto:
	db -8, "KAZUYUKI YAMAMOTO@"
CredTaniguchi:
	db -8, "RYOHSUKE TANIGUCHI@"
CredNonomura:
	db -8, "FUMIHIRO NONOMURA@"
CredFuziwara:
	db -7, "MOTOFUMI FUZIWARA@"
CredMatsusima:
	db -7, "KENJI MATSUSIMA@"
CredTomisawa:
	db -7, "AKIHITO TOMISAWA@"
CredKawamoto:
	db -7, "HIROSHI KAWAMOTO@"
CredKakei:
	db -6, "AKIYOSHI KAKEI@"
CredTsuchiya:
	db -7, "KAZUKI TSUCHIYA@"
CredTaNakamura:
	db -6, "TAKEO NAKAMURA@"
CredYuda:
	db -6, "MASAMITSU YUDA@"
CredMon:
	db -3, "#MON@"
CredDirector:
	db -3, "DIRECTOR@"
CredProgrammers:
	db -5, "PROGRAMMERS@"
CredCharDesign:
	db -7, "CHARACTER DESIGN@"
CredMusic:
	db -2, "MUSIC@"
CredSoundEffects:
	db -6, "SOUND EFFECTS@"
CredGameDesign:
	db -5, "GAME DESIGN@"
CredMonsterDesign:
	db -6, "MONSTER DESIGN@"
CredGameScene:
	db -6, "GAME SCENARIO@"
CredParam:
	db -8, "PARAMETRIC DESIGN@"
CredMap:
	db -4, "MAP DESIGN@"
CredTest:
	db -7, "PRODUCT TESTING@"
CredSpecial:
	db -6, "SPECIAL THANKS@"
CredProducers:
	db -4, "PRODUCERS@"
CredProducer:
	db -4, "PRODUCER@"
CredExecutive:
	db -8, "EXECUTIVE PRODUCER@"
CredTamada:
	db -6, "SOUSUKE TAMADA@"
CredSaOota:
	db -5, "SATOSHI OOTA@"
CredYoshikawa:
	db -6, "RENA YOSHIKAWA@"
CredToOota:
	db -6, "TOMOMICHI OOTA@"
CredUSStaff:
	db -7, "US VERSION STAFF@"
CredUSCoord:
	db -7, "US COORDINATION@"
CredTilden:
	db -5, "GAIL TILDEN@"
CredKawakami:
	db -6, "NAOKO KAWAKAMI@"
CredHiNakamura:
	db -6, "HIRO NAKAMURA@"
CredGiese:
	db -6, "WILLIAM GIESE@"
CredOsborne:
	db -5, "SARA OSBORNE@"
CredTrans:
	db -7, "TEXT TRANSLATION@"
CredOgasawara:
	db -6, "NOB OGASAWARA@"
CredIwata:
	db -5, "SATORU IWATA@"
CredIzushi:
	db -7, "TAKEHIRO IZUSHI@"
CredHarada:
	db -7, "TAKAHIRO HARADA@"
CredMurakawa:
	db -7, "TERUKI MURAKAWA@"
CredFukui:
	db -5, "KOHTA FUKUI@"
CredClub:
	db -9, "NCL SUPER MARIO CLUB@"
CredPAAD:
	db -5, "PAAD TESTING@"

; Yellow Legacy and Yellow Balanced credits
CreditsText_Creator:
	db -4, "CREATED BY@"
CreditsText_Developer:
	db -3, "DEVELOPER@"
CreditsText_Editor:
	db -2, "EDITOR@"
CreditsText_Moderators:
	db -4, "MODERATORS@"
CreditsText_Playtesters:
	db -4, "PLAYTESTERS@"
CreditsText_SpriteArtists:
	db -6, "SPRITE ARTISTS@"
CreditsText_BackspriteArtists:
	db -8, "BACKSPRITE ARTISTS@"
CreditsText_Tutorials:
	db -7, "TUTORIALS / CODE@"
CreditsText_Pret1:
	db -7, "THANK YOU TO THE@"
CreditsText_Pret2:
	db -7, "PRET TEAM FOR THE@"
CreditsText_Pret3:
	db -3, "POKERED@"
CreditsText_Pret4:
	db -4, "DISASSEMBLY@"
CreditsText_SmithPlaysPokemon:
	db -7, "SMITHPLAYSPOKEMON@"
CreditsText_Smith:
	db -6, "THE SMITH PLAYS@"
CreditsText_cRzShadows:
	db -4, "CRZ SHADOWS@"
CreditsText_Weebra:
	db -2, "WEEBRA@"
CreditsText_Aero:
	db -1, "AERO@"
CreditsText_Zach:
	db -3, "ZUPERZACH@"
CreditsText_Karlos:
	db -2, "KARLOS@"
CreditsText_Isona:
	db -1, "ISONA@"
CreditsText_Regi:
	db -1, "REGI@"
CreditsText_Daily:
	db -1, "DAILY@"
CreditsText_Obelisk:
	db -2, "OBELISK@"
CreditsText_Disq:
	db -1, "DISQ@"
CreditsText_Brice:
	db -1, "BRICE@"
CreditsText_ReaderDragon:
	db -5, "READER DRAGON@"
CreditsText_Sable:
	db -1, "SABLE@"
CreditsText_Soul:
	db -4, "SOULXCROSS@"
CreditsText_Talos:
	db -1, "TALOS@"
CreditsText_Alakadoof:
	db -3, "ALAKADOOF@"
CreditsText_Rwne:
	db -1, "RWNE@"
CreditsText_Rangi42:
	db -2, "RANGI42@"
CreditsText_PlagueVonKarma:
	db -6, "PLAGUEVONKARMA@"
CreditsText_Jojobear13:
	db -4, "JOJOBEAR13@"
CreditsText_YakiNeen:
	db -3, "YAKINEEN@"
CreditsText_Pgattic:
	db -2, "PGATTIC@"
CreditsText_Xillicis:
	db -3, "XILLICIS@"
CreditsText_Dannye:
	db -2, "DANNYE@"
CreditsText_SoupPotato:
	db -4, "SOUPPOTATO@"
CreditsText_Voloved:
	db -2, "VOLOVED@"
CreditsText_Veganlies2me:
	db -5, "VEGANLIES2ME@"
CreditsText_SatoMew:
	db -2, "SATOMEW@"
CreditsText_TPP:
	db -8, "TWITCHPLAYSPOKEMON@"
CreditsText_Idain:
	db -1, "IDAIN@"
CreditsText_Nayru62:
	db -2, "NAYRU62@"
CreditsText_Jaas:
	db -4, "JaaShooUhh@"
CreditsText_Longlostsoul:
	db -4, "MADAME FROG@"
CreditsText_GhostMissingNo:
	db -6, "GHOST-MISSINGNO@"
CreditsText_ZetaNull:
	db -3, "ZETA NULL@"
CreditsText_Chamber:
	db -2, "CHAMBER@"
CreditsText_Soloo993:
	db -3, "SOLOO993@"
CreditsText_BlueEmerald:
	db -5, "BLUE EMERALD@"
CreditsText_Lake:
	db -1, "LAKE@"
CreditsText_Neslug:
	db -2, "NESLUG@"
CreditsText_TomWang:
	db -3, "TOM WANG@"
CreditsText_YBHeader:
	db -7, "YELLOW BALANCED@"
CreditsText_Technicks89:
	db -5, "TECHNICKS89@"
