
extends Control

const MENU_SCENE := "res://scenes/menu.tscn"

@onready var pontuacao_label: Label = $CenterContainer/VBoxContainer/PontuacaoLabel
@onready var acertos_label: Label = $CenterContainer/VBoxContainer/AcertosLabel
@onready var questoes_label: Label = $CenterContainer/VBoxContainer/QuestoesLabel

@onready var jogar_novamente_button: Button = $CenterContainer/VBoxContainer/JogarNovamenteButton
@onready var sair_button: Button = $CenterContainer/VBoxContainer/SairButton


func _ready() -> void:
	pontuacao_label.text = "Pontuação final: %d pontos" % DadosJogo.pontuacao
	acertos_label.text = "Acertos: %d" % DadosJogo.acertos
	questoes_label.text = "Questões respondidas: %d" % DadosJogo.questoes_respondidas

	jogar_novamente_button.pressed.connect(_jogar_novamente)
	sair_button.pressed.connect(_sair)


func _jogar_novamente() -> void:
	DadosJogo.iniciar_partida()
	get_tree().change_scene_to_file(MENU_SCENE)


func _sair() -> void:
	get_tree().quit()
