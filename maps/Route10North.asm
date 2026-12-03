object_const_def
const ROUTE10NORTH_ZAPDOS

Route10North_MapScripts:
	def_scene_scripts

	def_callbacks

Route10NorthZapdosScript:
	faceplayer
	opentext
	writetext ZapdosText
	cry ZAPDOS
	pause 15
	closetext
	setevent EVENT_ZAPDOS_ENCOUNTER_STARTED
	loadwildmon ZAPDOS, 65
	loadvar VAR_BATTLETYPE, BATTLETYPE_CELEBI
	startbattle
	disappear ROUTE10NORTH_ZAPDOS
	setevent EVENT_ZAPDOS_HIDDEN
	reloadmapafterbattle
	setval ZAPDOS
	special MonCheck
	iffalse .DidntCatchZapdos
	setevent EVENT_ZAPDOS_CAUGHT
.DidntCatchZapdos:
	end

PowerPlantSign:
	jumptext PowerPlantSignText

Route10PokecenterSign:
	jumpstd PokecenterSignScript

PowerPlantSignText:
	text "KANTO POWER PLANT"
	done

ZapdosText:
	text "Gyaoo!"
	done

Route10North_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 11,  1, ROUTE_10_POKECENTER_1F, 1
	warp_event  3,  9, POWER_PLANT, 1

	def_coord_events

	def_bg_events
	bg_event  5, 11, BGEVENT_READ, PowerPlantSign
	bg_event 12,  1, BGEVENT_READ, Route10PokecenterSign

	def_object_events
    object_event  2, 10, SPRITE_BIRD, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, Route10NorthZapdosScript, EVENT_ZAPDOS_HIDDEN