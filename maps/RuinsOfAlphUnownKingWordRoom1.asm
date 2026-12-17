object_const_def
    const RUINS_OF_ALPH_UNOWNKING_WORD_ROOM1_POKE_BALL1

RuinsOfAlphUnownKingWordRoom1_MapScripts:
	def_scene_scripts

	def_callbacks
	
RuinsOfAlphUnownKingWordRoom1Tile:
	opentext
	writetext FoundCollectedTileText
	waitbutton
	closetext
	pause 10
	reanchormap
	verbosegiveitem PUZZLETILE_A
	iffalse .NoRoom1
	setevent EVENT_TILEPIECE1
	pause 15
	warp RUINS_OF_ALPH_UNOWNKING_CHAMBER, 9, 25
	end

.NoRoom1:
	writetext TileNoRoom1
	waitbutton
	closetext
	end

FoundCollectedTileText:
	text "Beware of the"
	line "hungry beast."

	para "He will not"
	line "spare anyone"
	cont "he meets."
	done

TileNoRoom1:
	text "..."
	done

RuinsOfAlphUnownKingWordRoom1_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  9, 10, RUINS_OF_ALPH_UNOWNKING_CHAMBER, 5
	warp_event 10, 10, RUINS_OF_ALPH_UNOWNKING_CHAMBER, 6
	
	def_coord_events

	def_bg_events

	def_object_events
    object_event  9, 3, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, RuinsOfAlphUnownKingWordRoom1Tile, EVENT_TILEPIECE1