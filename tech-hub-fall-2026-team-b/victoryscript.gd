extends Control

func on_run_it_back_pressed() -> void:
	get_tree().change_scene_to_file("res://mainScene.tscn")


func _on_back_to_menu_pressed() -> void:
	get_tree().change_scene_to_file("res://main_menu.tscn")
