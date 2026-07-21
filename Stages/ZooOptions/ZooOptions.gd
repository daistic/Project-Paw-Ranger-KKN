extends Control

@onready var good_button: GameButton = $VBoxContainer/GoodButton
@onready var bad_button: GameButton = $VBoxContainer/BadButton

func _on_good_button_pressed() -> void:
	GameManager.handle_next_scene_key("comic:good ending")

func _on_bad_button_pressed() -> void:
	GameManager.handle_next_scene_key("comic:bad ending")
