object_const_def
	const SANCTUARY_UNOWN_1
	const SANCTUARY_UNOWN_2
	const SANCTUARY_UNOWN_3
	const SANCTUARY_UNOWN_4
	const SANCTUARY_UNOWN_5
	const SANCTUARY_UNOWN_6

Sanctuary_MapScripts:
	def_scene_scripts

	def_callbacks

SanctuaryUnownScript:
	cry UNOWN
	end

SanctuaryUnownKingScript:
	checkevent EVENT_VANILLA_MODE
	iftrue .VanillaMode
	opentext
	cry UNOWNKING
   	writetext UnkiSanctuaryTalk
	waitbutton
	pause 15
	writetext UnkiSanctuaryTalk2
	waitbutton
	playsound SFX_WARP_FROM
	special FadeOutToBlack
	closetext
	special FadeOutMusic
    pause 60
    playmusic MUSIC_HEAL
    pause 150
    playsound SFX_CALL
    waitsfx
    pause 10
    playsound SFX_CALL
    waitsfx
    pause 10
    playsound SFX_CALL
    waitsfx
    pause 10
    playsound SFX_CALL
    waitsfx
    pause 10
    playsound SFX_CALL
    waitsfx
    pause 10
    playsound SFX_CALL
    pause 10
    playsound SFX_ENTER_DOOR
    pause 60
	setevent EVENT_TALKEDTOUNKI
	setflag ENGINE_UNOWNKING_TRIGGER
	warp PLAYERS_HOUSE_2F, 1, 4
	end
.VanillaMode
	end

SlowFadeOut2:
	call RotateFourPalettesLeft
	ret

UnkiSanctuaryTalk:
    text "Unkiiing..."
	
	para "...Greetings,"
	line "mortal."
	
	para "I'm not sure how"
	line "you arrived here."
	
	para "But either way,"
	line "I welcome you to"
	cont "my sanctuary."
	
	para "I come here to"
	line "unwind and find"
	cont "some peace when"
	cont "I'm dreaming."
	
	para "Being a deity of"
	line "famine and power"
	cont "can be quite"
	cont "stressful."

	para "So I often come"
	line "here to let my"
	cont "worries fade"
	cont "away..."
	
	para "I find this place"
	line "very soothing"
	cont "amidst the death"
	cont "and destruction."
	
	para "...I'm sure you"
	line "feel the same,"
	cont "don't you?"
	done
	
UnkiSanctuaryTalk2:
    text "<PLAYER>..."
	
	para "I am sorry for"
	line "what I will have"
	cont "to do to you."
	
	para "But it must be"
	line "done."
	
	para "I do want you to"
	line "know this:"
	
	para "I am very"
	line "grateful to you"
	cont "for freeing me"
	cont "from my"
	cont "chamber."
	
	para "Your death may"
	line "be inevitable,"
	cont "but your kindness"
	cont "will forever be"
	cont "appreciated."

	para "...You know, I'm"
	line "gonna let you in"
	cont "on a secret."
	
	para "...I really,"
	line "really, really,"
	cont "REALLY love"
	cont "SLOWPOKETAIL!"
	
	para "I was given one"
	line "as an offering,"
	cont "and it was love"
	cont "at first bite."
	
	para "It is why I hunt"
	line "down Slowpokes all"
	cont "the time!"

	para "Mmmmm..."
	line "Oh! Excuse me, I"
	cont "spaced out for a"
	cont "moment."

	para "Anyway, you"
	line "should probably"
	cont "get going."

	para "I am about to"
	line "wake up from my"
	cont "dream."

	para "At least we got"
	line "to talk face-to-"
	cont "face."
	
	para "Thank you,"
	line "<PLAYER>."

	para "I hope to meet"
	line "you in Kanto."

	para "Goodbye..."
	done
	

Sanctuary_MapEvents:
	db 0, 0 ; filler

	def_warp_events

	def_coord_events

	def_bg_events

	def_object_events
	object_event 10,  5, SPRITE_UNOWN, SPRITEMOVEDATA_POKEMON, 0, 1, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, SanctuaryUnownScript, -1
	object_event 24,  2, SPRITE_UNOWN, SPRITEMOVEDATA_POKEMON, 0, 1, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, SanctuaryUnownScript, -1
	object_event  3, 13, SPRITE_UNOWN, SPRITEMOVEDATA_POKEMON, 0, 1, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, SanctuaryUnownScript, -1
	object_event 21, 18, SPRITE_UNOWN, SPRITEMOVEDATA_POKEMON, 0, 1, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, SanctuaryUnownScript, -1
	object_event  7, 48, SPRITE_UNOWN, SPRITEMOVEDATA_POKEMON, 0, 1, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, SanctuaryUnownScript, -1
	object_event 18, 42, SPRITE_UNOWN, SPRITEMOVEDATA_POKEMON, 0, 1, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, SanctuaryUnownScript, -1
    object_event 14, 11, SPRITE_UNKI, SPRITEMOVEDATA_UNKI_BLINK, 0, 1, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, SanctuaryUnownKingScript, -1