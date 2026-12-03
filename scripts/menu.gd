
extends Control

const FASE1_SCENE := "res://scenes/fase.tscn"


func _ready() -> void:
	$JogarButton.pressed.connect(_jogar)


func _jogar() -> void:
	get_tree().change_scene_to_file(FASE1_SCENE)
