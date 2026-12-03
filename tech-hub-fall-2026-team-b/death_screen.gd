extends Control

func _on_button_pressed() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file("res://mainScene.tscn")
	Global.canPlay = true

func _on_button_2_pressed() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file("res://main_menu.tscn")
	Global.canPlay = true
