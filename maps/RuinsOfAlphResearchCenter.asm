	object_const_def
	const RUINSOFALPHRESEARCHCENTER_SCIENTIST1
	const RUINSOFALPHRESEARCHCENTER_SCIENTIST2
	const RUINSOFALPHRESEARCHCENTER_SCIENTIST3
	const RUINSOFALPHRESEARCHCENTER_SCIENTIST4

RuinsOfAlphResearchCenter_MapScripts:
	def_scene_scripts
	scene_script RuinsOfAlphResearchCenterNoopScene,        SCENE_RUINSOFALPHRESEARCHCENTER_NOOP
	scene_script RuinsOfAlphResearchCenterGetUnownDexScene, SCENE_RUINSOFALPHRESEARCHCENTER_GET_UNOWN_DEX

	def_callbacks
	callback MAPCALLBACK_OBJECTS, RuinsOfAlphResearchCenterScientistCallback

RuinsOfAlphResearchCenterNoopScene:
	end

RuinsOfAlphResearchCenterGetUnownDexScene:
	sdefer RuinsOfAlphResearchCenterGetUnownDexScript
	end

RuinsOfAlphResearchCenterScientistCallback:
	checkscene
	ifequal SCENE_RUINSOFALPHRESEARCHCENTER_GET_UNOWN_DEX, .ShowScientist
	endcallback

.ShowScientist:
	moveobject RUINSOFALPHRESEARCHCENTER_SCIENTIST3, 3, 7
	appear RUINSOFALPHRESEARCHCENTER_SCIENTIST3
	endcallback

RuinsOfAlphResearchCenterGetUnownDexScript:
	applymovement RUINSOFALPHRESEARCHCENTER_SCIENTIST3, RuinsOfAlphResearchCenterApproachesComputerMovement
	playsound SFX_BOOT_PC
	pause 60
	playsound SFX_SWITCH_POKEMON
	pause 30
	playsound SFX_TALLY
	pause 30
	playsound SFX_TRANSACTION
	pause 30
	turnobject RUINSOFALPHRESEARCHCENTER_SCIENTIST3, DOWN
	opentext
	writetext RuinsOfAlphResearchCenterModifiedDexText
	waitbutton
	closetext
	applymovement RUINSOFALPHRESEARCHCENTER_SCIENTIST3, RuinsOfAlphResearchCenterApproachesPlayerMovement
	opentext
	writetext RuinsOfAlphResearchCenterDexUpgradedText
	playsound SFX_ITEM
	waitsfx
	setflag ENGINE_UNOWN_DEX
	writetext RuinsOfAlphResearchCenterScientist3Text
	waitbutton
	closetext
	applymovement RUINSOFALPHRESEARCHCENTER_SCIENTIST3, RuinsOfAlphResearchCenterLeavesPlayerMovement
	setscene SCENE_RUINSOFALPHRESEARCHCENTER_NOOP
	special RestartMapMusic
	end

RuinsOfAlphResearchCenterScientist3Script:
	faceplayer
	opentext
	readvar VAR_UNOWNCOUNT
	ifequal NUM_UNOWN, .PrinterAvailable
	writetext RuinsOfAlphResearchCenterScientist3Text
	waitbutton
	closetext
	end

.PrinterAvailable:
	writetext RuinsOfAlphResearchCenterScientist3_PrinterAvailable
	waitbutton
	closetext
	end

RuinsOfAlphResearchCenterFossilRevivalScript:
	faceplayer
	opentext
	checkevent EVENT_TALKED_TO_FOSSIL_REVIVAL_SCIENTIST
	iftrue .FossilIntroDone
	farwritetext _RuinsOfAlphResearchCenterFossilsIntroText
	waitbutton
	setevent EVENT_TALKED_TO_FOSSIL_REVIVAL_SCIENTIST
	closetext
	pause 10
	opentext
.FossilIntroDone:
	checkflag ENGINE_FOGBADGE
	iffalse .NeedFogBadge
	checkitem HELIX_FOSSIL
	iftrue .HasHelix
	checkitem DOME_FOSSIL
	iftrue .NoHelixDome
	checkitem OLD_AMBER
	iftrue .OnlyAmber
	farwritetext _RuinsOfAlphResearchCenterNoFossilsText
	waitbutton
	closetext
	end

.NeedFogBadge:
	farwritetext _RuinsOfAlphResearchCenterNeedFogBadgeText
	waitbutton
	closetext
	end

.HasHelix:
	checkitem DOME_FOSSIL
	iftrue .HelixDome
	checkitem OLD_AMBER
	iftrue .HelixAmber
	farwritetext _RuinsOfAlphResearchCenterHasOneFossilText
	waitbutton
	loadmenu .HelixMenuHeader
	verticalmenu
	closewindow
	ifequal 1, .AskHelix
	closetext
	end

.NoHelixDome:
	checkitem OLD_AMBER
	iftrue .DomeAmber
	farwritetext _RuinsOfAlphResearchCenterHasOneFossilText
	waitbutton
	loadmenu .DomeMenuHeader
	verticalmenu
	closewindow
	ifequal 1, .AskDome
	closetext
	end

	; Menu variants contain only fossils currently in the bag.
.OnlyAmber:
	farwritetext _RuinsOfAlphResearchCenterHasOneFossilText
	waitbutton
	loadmenu .AmberMenuHeader
	verticalmenu
	closewindow
	ifequal 1, .AskOldAmber
	closetext
	end

.HelixDome:
	checkitem OLD_AMBER
	iftrue .AllFossils
	farwritetext _RuinsOfAlphResearchCenterHasMultipleFossilsText
	waitbutton
	loadmenu .HelixDomeMenuHeader
	verticalmenu
	closewindow
	ifequal 1, .AskHelix
	ifequal 2, .AskDome
	closetext
	end

.HelixAmber:
	farwritetext _RuinsOfAlphResearchCenterHasMultipleFossilsText
	waitbutton
	loadmenu .HelixAmberMenuHeader
	verticalmenu
	closewindow
	ifequal 1, .AskHelix
	ifequal 2, .AskOldAmber
	closetext
	end

.DomeAmber:
	farwritetext _RuinsOfAlphResearchCenterHasMultipleFossilsText
	waitbutton
	loadmenu .DomeAmberMenuHeader
	verticalmenu
	closewindow
	ifequal 1, .AskDome
	ifequal 2, .AskOldAmber
	closetext
	end

.AllFossils:
	farwritetext _RuinsOfAlphResearchCenterHasMultipleFossilsText
	waitbutton
	loadmenu .AllFossilsMenuHeader
	verticalmenu
	closewindow
	ifequal 1, .AskHelix
	ifequal 2, .AskDome
	ifequal 3, .AskOldAmber
	closetext
	end

.AskHelix:
	farwritetext _RuinsOfAlphResearchCenterAskHelixText
	yesorno
	iftrue .ReviveHelix
	sjump .MaybeLater

.AskDome:
	farwritetext _RuinsOfAlphResearchCenterAskDomeText
	yesorno
	iftrue .ReviveDome
	sjump .MaybeLater

.AskOldAmber:
	farwritetext _RuinsOfAlphResearchCenterAskOldAmberText
	yesorno
	iftrue .ReviveOldAmber
	sjump .MaybeLater

.ReviveHelix:
	farwritetext _RuinsOfAlphResearchCenterRevivingText
	waitbutton
	closetext
	turnobject RUINSOFALPHRESEARCHCENTER_SCIENTIST4, UP
	playsound SFX_BOOT_PC
	waitsfx
	pause 30
	playsound SFX_4_NOTE_DITTY
	waitsfx
	pause 30
	playsound SFX_SHUT_DOWN_PC
	waitsfx
	turnobject RUINSOFALPHRESEARCHCENTER_SCIENTIST4, DOWN
	opentext
	farwritetext _RuinsOfAlphResearchCenterRevivedOmanyteText
	waitbutton
	pause 10
	givepoke OMANYTE, 20
	ifequal 2, .NoRoomClosed
	takeitem HELIX_FOSSIL
	writetext FossilRevivalPlayerReceivedOmanyteText
	playsound SFX_CAUGHT_MON
	waitsfx
	jump .RevivalComplete

.ReviveDome:
	farwritetext _RuinsOfAlphResearchCenterRevivingText
	waitbutton
	closetext
	turnobject RUINSOFALPHRESEARCHCENTER_SCIENTIST4, UP
	playsound SFX_BOOT_PC
	waitsfx
	pause 30
	playsound SFX_4_NOTE_DITTY
	waitsfx
	pause 30
	playsound SFX_SHUT_DOWN_PC
	waitsfx
	turnobject RUINSOFALPHRESEARCHCENTER_SCIENTIST4, DOWN
	opentext
	farwritetext _RuinsOfAlphResearchCenterRevivedKabutoText
	waitbutton
	pause 10
	givepoke KABUTO, 20
	ifequal 2, .NoRoomClosed
	takeitem DOME_FOSSIL
	writetext FossilRevivalPlayerReceivedKabutoText
	playsound SFX_CAUGHT_MON
	waitsfx
	jump .RevivalComplete

.ReviveOldAmber:
	farwritetext _RuinsOfAlphResearchCenterRevivingText
	waitbutton
	closetext
	turnobject RUINSOFALPHRESEARCHCENTER_SCIENTIST4, UP
	playsound SFX_BOOT_PC
	waitsfx
	pause 30
	playsound SFX_4_NOTE_DITTY
	waitsfx
	pause 30
	playsound SFX_SHUT_DOWN_PC
	waitsfx
	turnobject RUINSOFALPHRESEARCHCENTER_SCIENTIST4, DOWN
	opentext
	farwritetext _RuinsOfAlphResearchCenterRevivedAerodactylText
	waitbutton
	pause 10
	givepoke AERODACTYL, 20
	ifequal 2, .NoRoomClosed
	takeitem OLD_AMBER
	writetext FossilRevivalPlayerReceivedAerodactylText
	playsound SFX_CAUGHT_MON
	waitsfx

.RevivalComplete:
	opentext
	farwritetext _RuinsOfAlphResearchCenterFossilRevivedText
	waitbutton
	closetext
	end

.NoRoomClosed:
	opentext
	farwritetext _RuinsOfAlphResearchCenterNoRoomText
	waitbutton
	closetext
	end

.MaybeLater:
	farwritetext _RuinsOfAlphResearchCenterMaybeLaterText
	waitbutton
	closetext
	end

.HelixMenuHeader:
	db MENU_BACKUP_TILES
	menu_coords 0, 2, 15, TEXTBOX_Y - 1
	dw .HelixMenuData
	db 1
.HelixMenuData:
	db STATICMENU_CURSOR
	db 2
	db "HELIX FOSSIL@"
	db "CANCEL@"

.DomeMenuHeader:
	db MENU_BACKUP_TILES
	menu_coords 0, 2, 15, TEXTBOX_Y - 1
	dw .DomeMenuData
	db 1
.DomeMenuData:
	db STATICMENU_CURSOR
	db 2
	db "DOME FOSSIL@"
	db "CANCEL@"

.AmberMenuHeader:
	db MENU_BACKUP_TILES
	menu_coords 0, 2, 15, TEXTBOX_Y - 1
	dw .AmberMenuData
	db 1
.AmberMenuData:
	db STATICMENU_CURSOR
	db 2
	db "OLD AMBER@"
	db "CANCEL@"

.HelixDomeMenuHeader:
	db MENU_BACKUP_TILES
	menu_coords 0, 2, 15, TEXTBOX_Y - 1
	dw .HelixDomeMenuData
	db 1
.HelixDomeMenuData:
	db STATICMENU_CURSOR
	db 3
	db "HELIX FOSSIL@"
	db "DOME FOSSIL@"
	db "CANCEL@"

.HelixAmberMenuHeader:
	db MENU_BACKUP_TILES
	menu_coords 0, 2, 15, TEXTBOX_Y - 1
	dw .HelixAmberMenuData
	db 1
.HelixAmberMenuData:
	db STATICMENU_CURSOR
	db 3
	db "HELIX FOSSIL@"
	db "OLD AMBER@"
	db "CANCEL@"

.DomeAmberMenuHeader:
	db MENU_BACKUP_TILES
	menu_coords 0, 2, 15, TEXTBOX_Y - 1
	dw .DomeAmberMenuData
	db 1
.DomeAmberMenuData:
	db STATICMENU_CURSOR
	db 3
	db "DOME FOSSIL@"
	db "OLD AMBER@"
	db "CANCEL@"

.AllFossilsMenuHeader:
	db MENU_BACKUP_TILES
	menu_coords 0, 2, 15, TEXTBOX_Y - 1
	dw .AllFossilsMenuData
	db 1
.AllFossilsMenuData:
	db STATICMENU_CURSOR
	db 4
	db "HELIX FOSSIL@"
	db "DOME FOSSIL@"
	db "OLD AMBER@"
	db "CANCEL@"

RuinsOfAlphResearchCenterScientist1Script:
	faceplayer
	opentext
	readvar VAR_UNOWNCOUNT
	ifequal NUM_UNOWN, .GotAllUnown
	checkflag ENGINE_UNOWN_DEX
	iftrue .GotUnownDex
	checkevent EVENT_MADE_UNOWN_APPEAR_IN_RUINS
	iftrue .UnownAppeared
	writetext RuinsOfAlphResearchCenterScientist1Text
	waitbutton
	closetext
	end

.UnownAppeared:
	writetext RuinsOfAlphResearchCenterScientist1Text_UnownAppeared
	waitbutton
	closetext
	end

.GotUnownDex:
	writetext RuinsOfAlphResearchCenterScientist1Text_GotUnownDex
	waitbutton
	closetext
	end

.GotAllUnown:
	writetext RuinsOfAlphResearchCenterScientist1Text_GotAllUnown
	waitbutton
	closetext
	clearevent EVENT_RUINS_OF_ALPH_OUTSIDE_TOURIST_YOUNGSTERS
	end

RuinsOfAlphResearchCenterScientist2Script:
	faceplayer
	opentext
	readvar VAR_UNOWNCOUNT
	ifequal NUM_UNOWN, .GotAllUnown
	checkevent EVENT_MADE_UNOWN_APPEAR_IN_RUINS
	iftrue .UnownAppeared
	writetext RuinsOfAlphResearchCenterScientist2Text
	waitbutton
	closetext
	end

.UnownAppeared:
	writetext RuinsOfAlphResearchCenterScientist2Text_UnownAppeared
	waitbutton
	closetext
	end

.GotAllUnown:
	writetext RuinsOfAlphResearchCenterScientist2Text_GotAllUnown
	waitbutton
	closetext
	end

RuinsOfAlphResearchCenterComputer:
	opentext
	checkevent EVENT_RUINS_OF_ALPH_RESEARCH_CENTER_SCIENTIST
	iftrue .SkipChecking
	readvar VAR_UNOWNCOUNT
	ifequal NUM_UNOWN, .GotAllUnown
.SkipChecking:
	writetext RuinsOfAlphResearchCenterComputerText
	waitbutton
	closetext
	end

.GotAllUnown:
	writetext RuinsOfAlphResearchCenterComputerText_GotAllUnown
	waitbutton
	closetext
	end

RuinsOfAlphResearchCenterPrinter:
	opentext
	checkevent EVENT_RUINS_OF_ALPH_RESEARCH_CENTER_SCIENTIST
	iftrue .SkipChecking
	readvar VAR_UNOWNCOUNT
	ifequal NUM_UNOWN, .PrinterAvailable
.SkipChecking:
	writetext RuinsOfAlphResearchCenterPrinterText_DoesntWork
	waitbutton
	closetext
	end

.PrinterAvailable:
	writetext RuinsOfAlphResearchCenterUnownPrinterText
	waitbutton
	special UnownPrinter
	closetext
	end

RuinsOfAlphResearchCenterPhoto: ; unreferenced
	jumptext RuinsOfAlphResearchCenterProfSilktreePhotoText

RuinsOfAlphResearchCenterBookshelf:
	opentext
	writetext RuinsOfAlphResearchCenterAcademicBooksText
	waitbutton
	checkevent EVENT_UNOWNKING_AWAKENING
	iffalse .Done
	pause 10
	showemote EMOTE_SHOCK, PLAYER, 15
	writetext RuinsOfAlphResearchCenterUnkiBookText
	yesorno
	iftrue .BookMenu
	closetext
	end

.BookMenu:
	checkevent EVENT_READ_VOLUME2
	iftrue .AllVolumesAvailable
	checkevent EVENT_READ_VOLUME1
	iftrue .TwoVolumesAvailable
	loadmenu .Volume1MenuHeader
	verticalmenu
	closewindow
	ifequal 1, .ReadVolume1
	sjump .Done

.TwoVolumesAvailable:
	loadmenu .Volume2MenuHeader
	verticalmenu
	closewindow
	ifequal 1, .ReadVolume1
	ifequal 2, .ReadVolume2
	sjump .Done

.AllVolumesAvailable:
	loadmenu .Volume3MenuHeader
	verticalmenu
	closewindow
	ifequal 1, .ReadVolume1
	ifequal 2, .ReadVolume2
	ifequal 3, .ReadVolume3
	sjump .Done

.ReadVolume1:
	farwritetext RuinsOfAlphResearchCenterUnownKingVolume1Text
	setevent EVENT_READ_VOLUME1
	sjump .BookMenu

.ReadVolume2:
	farwritetext RuinsOfAlphResearchCenterUnownKingVolume2Text
	setevent EVENT_READ_VOLUME2
	sjump .BookMenu

.ReadVolume3:
	farwritetext RuinsOfAlphResearchCenterUnownKingVolume3Text
	sjump .BookMenu

.Done:
	closetext
	end

.Volume1MenuHeader:
	db MENU_BACKUP_TILES ; flags
	menu_coords 0, 2, 15, TEXTBOX_Y - 1
	dw .Volume1MenuData
	db 1 ; default option

.Volume1MenuData:
	db STATICMENU_CURSOR ; flags
	db 2 ; items
	db "VOLUME 1@"
	db "CANCEL@"

.Volume2MenuHeader:
	db MENU_BACKUP_TILES ; flags
	menu_coords 0, 2, 15, TEXTBOX_Y - 1
	dw .Volume2MenuData
	db 1 ; default option

.Volume2MenuData:
	db STATICMENU_CURSOR ; flags
	db 3 ; items
	db "VOLUME 1@"
	db "VOLUME 2@"
	db "CANCEL@"

.Volume3MenuHeader:
	db MENU_BACKUP_TILES ; flags
	menu_coords 0, 2, 15, TEXTBOX_Y - 1
	dw .Volume3MenuData
	db 1 ; default option

.Volume3MenuData:
	db STATICMENU_CURSOR ; flags
	db 4 ; items
	db "VOLUME 1@"
	db "VOLUME 2@"
	db "VOLUME 3@"
	db "CANCEL@"

RuinsOfAlphResearchCenterApproachesComputerMovement:
	step UP
	step UP
	step LEFT
	turn_head UP
	step_end

RuinsOfAlphResearchCenterApproachesPlayerMovement:
	step DOWN
	step_end

RuinsOfAlphResearchCenterLeavesPlayerMovement:
	step UP
	step_end

FossilRevivalPlayerReceivedOmanyteText:
	text "<PLAYER> received"
	line "OMANYTE!"
	done

FossilRevivalPlayerReceivedKabutoText:
	text "<PLAYER> received"
	line "KABUTO!"
	done

FossilRevivalPlayerReceivedAerodactylText:
	text "<PLAYER> received"
	line "AERODACTYL!"
	done

RuinsOfAlphResearchCenterModifiedDexText:
	text "Done!"

	para "I modified your"
	line "#DEX."

	para "I added an"
	line "optional #DEX"

	para "to store UNOWN"
	line "data."

	para "It records them in"
	line "the sequence that"
	cont "they were caught."
	done

RuinsOfAlphResearchCenterDexUpgradedText:
	text "<PLAYER>'s #DEX"
	line "was upgraded."
	done

RuinsOfAlphResearchCenterScientist3Text:
	text "The UNOWN you"
	line "catch will all be"
	cont "recorded."

	para "Check to see how"
	line "many kinds exist."
	done

RuinsOfAlphResearchCenterScientist3_PrinterAvailable:
	text "You caught all the"
	line "UNOWN variations?"

	para "That's a great"
	line "achievement!"

	para "I've set up the"
	line "printer here for"
	cont "handling UNOWN."

	para "Feel free to use"
	line "it anytime."
	done

RuinsOfAlphResearchCenterScientist1Text:
	text "The RUINS are"
	line "about 1500 years"
	cont "old."

	para "But it's not known"
	line "why they were"
	cont "built--or by whom."
	done

RuinsOfAlphResearchCenterScientist1Text_GotUnownDex:
	text "I wonder how many"
	line "kinds of #MON"
	cont "are in the RUINS?"
	done

RuinsOfAlphResearchCenterScientist1Text_UnownAppeared:
	text "#MON appeared"
	line "in the RUINS?"

	para "That's incredible"
	line "news!"

	para "We'll need to"
	line "investigate this."
	done

RuinsOfAlphResearchCenterScientist1Text_GotAllUnown:
	text "Our investigation,"
	line "with your help, is"

	para "giving us insight"
	line "into the RUINS."

	para "The RUINS appear"
	line "to have been built"

	para "as a habitat for"
	line "#MON."
	done

RuinsOfAlphResearchCenterScientist2Text:
	text "There are odd pat-"
	line "terns drawn on the"

	para "walls of the"
	line "RUINS."

	para "They must be the"
	line "keys for unravel-"
	cont "ing the mystery"
	cont "of the RUINS."
	done

RuinsOfAlphResearchCenterScientist2Text_UnownAppeared:
	text "The strange #-"
	line "MON you saw in the"
	cont "RUINS?"

	para "They appear to be"
	line "very much like the"

	para "drawings on the"
	line "walls there."

	para "Hmm…"

	para "That must mean"
	line "there are many"
	cont "kinds of them…"
	done

RuinsOfAlphResearchCenterUnusedText1: ; unreferenced
	text "We think something"
	line "caused the cryptic"

	para "patterns to appear"
	line "in the RUINS."

	para "We've focused our"
	line "studies on that."
	done

RuinsOfAlphResearchCenterUnusedText2: ; unreferenced
	text "According to my"
	line "research…"

	para "Those mysterious"
	line "patterns appeared"

	para "when the #COM"
	line "CENTER was built."

	para "It must mean that"
	line "radio waves have"

	para "some sort of a"
	line "link…"
	done

RuinsOfAlphResearchCenterScientist2Text_GotAllUnown:
	text "Why did those"
	line "ancient patterns"

	para "appear on the wall"
	line "now?"

	para "The mystery"
	line "deepens…"
	done

RuinsOfAlphResearchCenterComputerText:
	text "RUINS OF ALPH"

	para "Exploration"
	line "Year 10"
	done

RuinsOfAlphResearchCenterComputerText_GotAllUnown:
	text "Mystery #MON"
	line "Name: UNOWN"

	para "A total of {d:NUM_UNOWN}"
	line "kinds found."
	done

RuinsOfAlphResearchCenterPrinterText_DoesntWork:
	text "This doesn't seem"
	line "to work yet."
	done

RuinsOfAlphResearchCenterUnownPrinterText:
	text "UNOWN may be"
	line "printed out."
	done

RuinsOfAlphResearchCenterProfSilktreePhotoText:
	text "It's a photo of"
	line "the RESEARCH"

	para "CENTER'S founder,"
	line "PROF.SILKTREE."
	done

RuinsOfAlphResearchCenterAcademicBooksText:
	text "There are many"
	line "academic books."

	para "Ancient Ruins…"
	line "Mysteries of the"
	cont "Ancients…"
	done

RuinsOfAlphResearchCenterUnkiBookText:
	text "There seems to"
	line "be a few books"
	cont "here that catch"
	cont "your attention."

	para "All of them are"
	line "titled:"

	para "'The Legendary"
	line "Unown King'"

	para "Read?"
	done

RuinsOfAlphResearchCenter_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  2,  7, RUINS_OF_ALPH_OUTSIDE, 6
	warp_event  3,  7, RUINS_OF_ALPH_OUTSIDE, 6

	def_coord_events

	def_bg_events
	bg_event  6,  5, BGEVENT_READ, RuinsOfAlphResearchCenterBookshelf
	bg_event  3,  4, BGEVENT_READ, RuinsOfAlphResearchCenterComputer
	bg_event  7,  1, BGEVENT_READ, RuinsOfAlphResearchCenterPrinter

	def_object_events
	object_event  4,  5, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, RuinsOfAlphResearchCenterScientist1Script, EVENT_UNOWNKING_AWAKENING
	object_event  5,  2, SPRITE_SCIENTIST, SPRITEMOVEDATA_WANDER, 2, 1, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, RuinsOfAlphResearchCenterScientist2Script, EVENT_UNOWNKING_AWAKENING
	object_event  2,  5, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, RuinsOfAlphResearchCenterScientist3Script, EVENT_RUINS_OF_ALPH_RESEARCH_CENTER_SCIENTIST
	object_event  0,  1, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, RuinsOfAlphResearchCenterFossilRevivalScript, EVENT_UNOWNKING_AWAKENING
