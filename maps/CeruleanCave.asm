CeruleanCave_MapScripts:
	def_scene_scripts

	def_callbacks

CeruleanCaveHiddenBerserkGene:
	hiddenitem BERSERK_GENE, EVENT_FOUND_BERSERK_GENE_IN_CERULEAN_CITY

CeruleanCave_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  7, 11, CERULEAN_CITY, 7

	def_coord_events

	def_bg_events
	bg_event  7,  3, BGEVENT_ITEM, CeruleanCaveHiddenBerserkGene

	def_object_events
