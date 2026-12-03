; Mt. Moon, round 1: same layout and warps as Crystal's, minus the Silver (RIVAL2, L>=15)
; ambush, which has no Gen 1 equivalent here (Yellow's Mt. Moon trainers are not built yet).
	object_const_def

MountMoonEra1_MapScripts:
	def_scene_scripts
	scene_script MountMoonEra1NoopScene
	scene_script MountMoonEra1NoopScene

	def_callbacks

MountMoonEra1NoopScene:
	end

MountMoonEra1_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  3,  3, ROUTE_3, 1
	warp_event 15, 15, ROUTE_4, 1
	warp_event 13,  3, MOUNT_MOON, 7
	warp_event 15, 11, MOUNT_MOON, 8
	warp_event 25,  5, MOUNT_MOON_SQUARE, 1
	warp_event 25, 15, MOUNT_MOON_SQUARE, 2
	warp_event 25,  3, MOUNT_MOON, 3
	warp_event 25, 13, MOUNT_MOON, 4

	def_coord_events

	def_bg_events

	def_object_events
