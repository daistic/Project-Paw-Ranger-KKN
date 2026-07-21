extends Node

const INTRO = preload("uid://dy875o173nvew")
const COMIC_ENTRY = preload("uid://dma2xa2vhpt7m")
const PUZZLE_ENTRY = preload("uid://daggm4ioimut0")
const ZOO_OPTIONS = preload("uid://dyt2mfvtwx7mj")
const MAIN_MENU = preload("uid://bl2upi75da1co")

var comic_key: String = ""
var puzzle_key: String = ""

func handle_next_scene_key(next_scene_key: String) -> void:
	if next_scene_key.contains("puzzle:"):
		puzzle_key = next_scene_key.get_slice(":", 1)
		go_to_puzzle_scene()
		SoundManager.play_bgm("Puzzle")
	elif next_scene_key.contains("comic:"):
		comic_key = next_scene_key.get_slice(":", 1)
		go_to_comic_scene()
		SoundManager.play_bgm("Story")
	elif next_scene_key == "zoo_options":
		go_to_zoo_options()

func go_to_intro_scene() -> void:
	comic_key = ""
	puzzle_key = ""
	
	get_tree().change_scene_to_packed(INTRO)

func go_to_comic_scene() -> void:
	get_tree().change_scene_to_packed(COMIC_ENTRY)

func go_to_puzzle_scene() -> void:
	get_tree().change_scene_to_packed(PUZZLE_ENTRY)

func go_to_zoo_options() -> void:
	get_tree().change_scene_to_packed(ZOO_OPTIONS)

func go_to_main_menu() -> void:
	get_tree().change_scene_to_packed(MAIN_MENU)
