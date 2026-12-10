extends Control

var custom_font = get("custom_font/font")

func _on_start_pressed() -> void:
	get_tree().change_scene_to_file("res://mainScene.tscn")


func _on_settings_pressed() -> void:
	get_tree().change_scene_to_file("res://Settings.tscn")


func _on_credits_pressed() -> void:
	get_tree().change_scene_to_file("res://Credits.tscn")


func _on_button_4_pressed() -> void:
	get_tree().quit()


func _on_button_mouse_entered() -> void:
	$Button/AnimationPlayer.play("mouse hovered")
func _on_button_mouse_exited() -> void:
	$Button/AnimationPlayer.play("mouse exited")


func _on_button_2_mouse_entered() -> void:
	$Button2/AnimationPlayer.play("mouse hovered")
func _on_button_2_mouse_exited() -> void:
	$Button2/AnimationPlayer.play("mouse exited")


func _on_button_3_mouse_entered() -> void:
	$Button3/AnimationPlayer.play("mouse hovered")
func _on_button_3_mouse_exited() -> void:
	$Button3/AnimationPlayer.play("mouse exited")


func _on_button_4_mouse_entered() -> void:
	$Button4/AnimationPlayer.play("mouse hovered")
	custom_font.outline_color = Color.DARK_RED
func _on_button_4_mouse_exited() -> void:
	$Button4/AnimationPlayer.play("mouse exited")
	
