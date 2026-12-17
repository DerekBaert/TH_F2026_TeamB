extends Node2D

func _on_area_2d_area_entered(_area: Area2D) -> void:
	death_screen()

func death_screen() -> void:
	get_tree().call_deferred("change_scene_to_file", "res://Death_screen.tscn")
