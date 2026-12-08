extends Node2D

@onready var death_screen = get_tree().get_nodes_in_group("DeathScreen")

#func _ready() -> void:
	#death_screen = get_node("root/Control2/DeathScreen")

func _on_area_2d_body_entered(_body: Node2D) -> void:
	Global.canPlay = false
	$"../Control2/DeathScreen".visible = true
	get_tree().paused = !get_tree().paused


func _on_body_entered(_body: Node2D) -> void:
	Global.canPlay = false
	death_screen[0].visible = true
	get_tree().paused = !get_tree().paused
