extends Area2D

@export var light: PointLight2D

var is_staying: bool = false
var is_turned: bool = false

func _unhandled_input(event: InputEvent) -> void:
	if is_staying and event.is_action_pressed("ui_accept"):
		is_turned = !is_turned
		
		if light:
			light.enabled = is_turned
		
		if is_turned:
			print("Me prendí")
		else:
			print("Me apagué")

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		is_staying = true

func _on_body_exited(body: Node2D) -> void:
	if body.is_in_group("player"):
		is_staying = false
