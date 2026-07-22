extends Control

@export var start_comic_key: String = ""

func _ready() -> void:
	SoundManager.play_bgm("Story")

func _on_play_button_pressed() -> void:
	GameManager.handle_next_scene_key(start_comic_key)
