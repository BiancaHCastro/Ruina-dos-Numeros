
extends Control


# ==========================================
# CONFIGURAÇÕES E CAMINHOS DAS CENAS
# ==========================================

const MENU_SCENE := "res://scenes/menu.tscn"
const JOGO_SCENE := "res://scenes/jogo.tscn"

const TOTAL_QUESTOES := 10
const ACERTOS_MINIMOS := 6

const FASE1_SCENE := "res://scenes/fase.tscn"
const FASE2_SCENE := "res://scenes/fase2.tscn"
const FINAL_SCENE := "res://scenes/final.tscn"


# ==========================================
# REFERÊNCIAS AOS ELEMENTOS DA INTERFACE
# ==========================================

@onready var pontuacao_label: Label = $CenterContainer/VBoxContainer/PainelPontuacao/PontuacaoLabel
@onready var jogar_novamente_button: Button = $CenterContainer/VBoxContainer/JogarNovamenteButton
@onready var menu_button: Button = $CenterContainer/VBoxContainer/MenuButton


# ==========================================
# INICIALIZAÇÃO DA TELA DE RESULTADO
# ==========================================

func _ready() -> void:

	var pontuacao: int = DadosJogo.pontuacao
	var acertos: int = DadosJogo.acertos
	var respondidas: int = DadosJogo.questoes_respondidas

	var erros: int = respondidas - acertos

	var aprovado: bool = acertos >= ACERTOS_MINIMOS

	var mensagem: String

	if not aprovado:
		mensagem = "Voce precisa de pelo menos 6 acertos para avancar.\nTente novamente!"

	elif acertos == TOTAL_QUESTOES:
		mensagem = "Perfeito! Voce dominou as PAs!"

	elif acertos >= 7:
		mensagem = "Muito bem! Voce esta no caminho certo!"

	else:
		mensagem = "Boa jornada! Voce conseguiu avancar!"

	# Identifica a fase do quiz.
	var titulo: String

	if DadosJogo.fase_quiz_atual == 1:
		titulo = "RESULTADO - FASE 1"
	else:
		titulo = "RESULTADO - FASE 2"

	# Monta o texto do resultado.
	pontuacao_label.text = (
		titulo + "\n\n"
		+ "PONTUACAO FINAL\n"
		+ "%d / 100 pontos\n\n"
		+ "Acertos: %d\n"
		+ "Erros: %d\n"
		+ "Questoes respondidas: %d de %d\n\n"
		+ "%s"
	) % [
		pontuacao,
		acertos,
		erros,
		respondidas,
		TOTAL_QUESTOES,
		mensagem
	]

	# Conecta os botões.
	jogar_novamente_button.pressed.connect(_jogar_novamente)
	menu_button.pressed.connect(_voltar_menu)


# ==========================================
# REINICIAR QUIZ
# ==========================================

func _jogar_novamente() -> void:
	get_tree().change_scene_to_file(JOGO_SCENE)


# ==========================================
# VOLTAR AO MENU
# ==========================================

func _voltar_menu() -> void:
	get_tree().change_scene_to_file(MENU_SCENE)


# ==========================================
# VOLTAR À EXPLORAÇÃO / AVANÇAR
# ==========================================

func _on_voltar_exploracao_button_pressed() -> void:

	if DadosJogo.fase_quiz_atual == 1:
		get_tree().change_scene_to_file(FASE1_SCENE)

	elif DadosJogo.fase_quiz_atual == 2:

		if DadosJogo.quiz_concluido(2):
			get_tree().change_scene_to_file(FINAL_SCENE)
		else:
			get_tree().change_scene_to_file(FASE2_SCENE)
