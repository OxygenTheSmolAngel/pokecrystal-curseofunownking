object_const_def
    const RUINS_OF_ALPH_UNOWNKING_WORD_ROOM2_POKE_BALL1

RuinsOfAlphUnownKingWordRoom2_MapScripts:
	def_scene_scripts

	def_callbacks
	
RuinsOfAlphUnownKingWordRoom2Tile:
	opentext
	writetext FoundCollectedTile2Text
	waitbutton
	closetext
	pause 10
	reanchormap
	verbosegiveitem PUZZLETILE_B
	iffalse .NoRoom2
	setevent EVENT_TILEPIECE2
	pause 15
	warp RUINS_OF_ALPH_UNOWNKING_CHAMBER, 9, 25
	end

.NoRoom2:
	writetext TileNoRoom2
	waitbutton
	closetext
	end

FoundCollectedTile2Text:
	text "If this beast"
	line "awakens, he will"
	cont "consume all."

	para "No living being"
	line "will be left"
	cont "alive."
	done

TileNoRoom2:
	text "..."
	done


RuinsOfAlphUnownKingWordRoom2_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  9, 10, RUINS_OF_ALPH_UNOWNKING_CHAMBER, 7
	warp_event 10, 10, RUINS_OF_ALPH_UNOWNKING_CHAMBER, 8
	
	def_coord_events

	def_bg_events

	def_object_events
    object_event  9, 3, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, RuinsOfAlphUnownKingWordRoom2Tile, EVENT_TILEPIECE2