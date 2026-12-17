	object_const_def
	const SEAFOAMGYM_BLAINE
	const SEAFOAMGYM_GYM_GUIDE
	const SEAFOAMGYM_ARTICUNO

SeafoamGym_MapScripts:
	def_scene_scripts
	scene_script SeafoamGymNoopScene ; unusable

	def_callbacks

SeafoamGymNoopScene:
	end

SeafoamGymBlaineScript:
	faceplayer
	opentext
	checkflag ENGINE_VOLCANOBADGE
	iftrue .FightDone
	writetext BlaineIntroText
	waitbutton
	closetext
	winlosstext BlaineWinLossText, 0
	loadtrainer BLAINE, BLAINE1
	startbattle
	iftrue .ReturnAfterBattle
	appear SEAFOAMGYM_GYM_GUIDE
.ReturnAfterBattle:
	reloadmapafterbattle
	setevent EVENT_BEAT_BLAINE
	opentext
	writetext ReceivedVolcanoBadgeText
	playsound SFX_GET_BADGE
	waitsfx
	setflag ENGINE_VOLCANOBADGE
	writetext BlaineAfterBattleText
	waitbutton
	closetext
	end

.FightDone:
    checkevent EVENT_OAK_TOLD_ABOUT_LEGENDARY_BIRDS
	iftrue .ArticunoBanter
	writetext BlaineFightDoneText
	waitbutton
	closetext
	end

.ArticunoBanter
	checkevent EVENT_ARTICUNO_CAUGHT
	iffalse .ArticunoNotCaught
	checkevent EVENT_BLAINE_ARTICUNO_BANTER2
	iftrue .ArticunoBanter3
	sjump .ArticunoBanterOver

.ArticunoNotCaught
    checkevent EVENT_BLAINE_ARTICUNO_BANTER1
	iftrue .ArticunoBanter2
    writetext BlaineArticunoBanter1Text
	waitbutton
	closetext
	setevent EVENT_BLAINE_ARTICUNO_BANTER1
	end

.ArticunoBanter2
    checkevent EVENT_BLAINE_ARTICUNO_BANTER2
	iftrue .ArticunoBanter3
    writetext BlaineArticunoBanter2Text
	waitbutton
	closetext
	end

.ArticunoBanter3
    checkevent EVENT_BLAINE_ARTICUNO_BANTER3
	iftrue .ArticunoBanterOver
    writetext BlaineArticunoBanter3Text
	waitbutton
	closetext
	setevent EVENT_BLAINE_ARTICUNO_BANTER3
	end

.ArticunoBanterOver
    writetext BlaineFightDoneText
	waitbutton
	closetext
	end

SeafoamGymGuideScript:
	faceplayer
	opentext
	checkevent EVENT_TALKED_TO_SEAFOAM_GYM_GUIDE_ONCE
	iftrue .TalkedToSeafoamGymGuideScript
	writetext SeafoamGymGuideWinText
	waitbutton
	closetext
	setevent EVENT_TALKED_TO_SEAFOAM_GYM_GUIDE_ONCE
	end

.TalkedToSeafoamGymGuideScript:
	writetext SeafoamGymGuideWinText2
	waitbutton
	closetext
	end

SeafoamGymArticunoScript:
	faceplayer
	opentext
	writetext ArticunoText
	cry ARTICUNO
	pause 15
	closetext
	setevent EVENT_ARTICUNO_ENCOUNTER_STARTED
	loadwildmon ARTICUNO, 65
	loadvar VAR_BATTLETYPE, BATTLETYPE_CELEBI
	startbattle
	disappear SEAFOAMGYM_ARTICUNO
	setevent EVENT_ARTICUNO_HIDDEN
	setevent EVENT_BLAINE_ARTICUNO_BANTER2
	reloadmapafterbattle
	setval ARTICUNO
	special MonCheck
	iffalse .DidntCatchArticuno
	setevent EVENT_ARTICUNO_CAUGHT
.DidntCatchArticuno:
	end

BlaineIntroText:
	text "BLAINE: Waaah!"

	para "My GYM in CINNABAR"
	line "burned down."

	para "My fire-breathing"
	line "#MON and I are"

	para "homeless because"
	line "of the volcano."

	para "Waaah!"

	para "But I'm back in"
	line "business as a GYM"

	para "LEADER here in"
	line "this cave."

	para "If you can beat"
	line "me, I'll give you"
	cont "a BADGE."

	para "Ha! You'd better"
	line "have BURN HEAL!"
	done

BlaineWinLossText:
	text "BLAINE: Awesome."
	line "I've burned out…"

	para "You've earned"
	line "VOLCANOBADGE!"
	done

ReceivedVolcanoBadgeText:
	text "<PLAYER> received"
	line "VOLCANOBADGE."
	done

BlaineAfterBattleText:
	text "BLAINE: I did lose"
	line "this time, but I'm"

	para "going to win the"
	line "next time."

	para "When I rebuild my"
	line "CINNABAR GYM,"

	para "we'll have to have"
	line "a rematch."
	done

BlaineFightDoneText:
	text "BLAINE: My fire"
	line "#MON will be"

	para "even stronger."
	line "Just you watch!"
	done

BlaineArticunoBanter1Text:
	text "BLAINE: Hahah!"
	line "Hello again!"

	para "You won't believe"
	line "what just"
	cont "happened."

	para "I was just"
	line "getting ready for"
	cont "my next battle."

	para "But then, this"
	line "big bird here"
	cont "came swooping"
	cont "into my gym!"

	para "And it was none"
	line "other than"
	cont "ARTICUNO itself!"

	para "It was as if it"
	line "came here to"
	cont "bless me with"
	cont "its presence."

	para "I even gave it a"
	line "BERRY as an"
	cont "offering."

	para "How majestic..."
	done

BlaineArticunoBanter2Text:
	text "BLAINE: Oh?"
	line "Yeah, you can"
	cont "fight it if"
	cont "you want."

	para "My fire #MON"
	line "would just"
	cont "overpower it"
	cont "easily."
	done

BlaineArticunoBanter3Text:
	text "BLAINE: Looks"
	line "like ARTICUNO"
	cont "has left."

	para "...Or maybe you"
	line "caught it?"

	para "I don't even"
	line "know, hahah!"

	para "I was too busy"
	line "pondering what"
	cont "kind of BERRY"
	cont "is its favorite."

	para "Either way, good"
	line "luck out there,"
	cont "<PLAYER>."
	done


SeafoamGymGuideWinText:
	text "Yo!"

	para "… Huh? It's over"
	line "already?"

	para "Sorry, sorry!"

	para "CINNABAR GYM was"
	line "gone, so I didn't"

	para "know where to find"
	line "you."

	para "But, hey, you're"
	line "plenty strong even"

	para "without my advice."
	line "I knew you'd win!"
	done

SeafoamGymGuideWinText2:
	text "A #MON GYM can"
	line "be anywhere as"

	para "long as the GYM"
	line "LEADER is there."

	para "There's no need"
	line "for a building."
	done

ArticunoText:
	text "Gyaoo!"
	done

SeafoamGym_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  5,  5, ROUTE_20, 1

	def_coord_events

	def_bg_events

	def_object_events
	object_event  5,  2, SPRITE_BLAINE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, SeafoamGymBlaineScript, -1
	object_event  6,  5, SPRITE_GYM_GUIDE, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, SeafoamGymGuideScript, EVENT_SEAFOAM_GYM_GYM_GUIDE
	object_event  4,  2, SPRITE_BIRD, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, SeafoamGymArticunoScript, EVENT_ARTICUNO_HIDDEN
