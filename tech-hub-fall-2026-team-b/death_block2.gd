extends Node2D

@onready var death_screen = $"."

func _on_area_2d_body_entered(_body: Node2D) -> void:
	Global.canPlay = false
	$"../Control2/DeathScreen".visible = true
	get_tree().paused = !get_tree().paused
