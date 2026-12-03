
extends Control

# ==========================================
# CONFIGURAÇÕES GERAIS
# ==========================================

const RESULTADO_SCENE := "res://scenes/resultado.tscn"

const COR_CORRETA := Color("#287A4B")
const COR_INCORRETA := Color("#A83240")
const COR_TEXTO := Color("#FFFFFF")

const ACERTOS_MINIMOS := 6


# ==========================================
# REFERÊNCIAS AOS ELEMENTOS DA INTERFACE
# ==========================================

@onready var progresso_label: Label = $CenterContainer/VBoxContainer/ProgressoLabel
@onready var pergunta_label: Label = $CenterContainer/VBoxContainer/PainelPerguntas/PerguntaLabel
@onready var feedback_label: Label = $CenterContainer/VBoxContainer/FeedbackLabel
@onready var proxima_button: Button = $CenterContainer/VBoxContainer/ProximaButton

@onready var botoes: Array[Button] = [
	$CenterContainer/VBoxContainer/Alternativas/OpcaoA,
	$CenterContainer/VBoxContainer/Alternativas/OpcaoB,
	$CenterContainer/VBoxContainer/Alternativas/OpcaoC,
	$CenterContainer/VBoxContainer/Alternativas/OpcaoD
]


# ==========================================
# VARIÁVEIS DE CONTROLE DO QUIZ
# ==========================================

var indice_pergunta: int = 0
var respondida: bool = false

var estilos_originais: Array[Dictionary] = []
var perguntas: Array[Dictionary] = []


# ==========================================
# BANCO DE PERGUNTAS - FASE 1
# ==========================================

var perguntas_fase1: Array[Dictionary] = [
	{
		"pergunta": "3, 7, 11, 15, ... Qual e o proximo termo?",
		"opcoes": ["19", "18", "20", "21"],
		"correta": 0,
		"explicacao": "A razao e 4. Logo, 15 + 4 = 19."
	},
	{
		"pergunta": "10, 15, 20, 25, ... Qual e o proximo termo?",
		"opcoes": ["35", "30", "28", "27"],
		"correta": 1,
		"explicacao": "A razao e 5. Logo, 25 + 5 = 30."
	},
	{
		"pergunta": "Se a1 = 2 e r = 3, quanto vale a8?",
		"opcoes": ["20", "21", "23", "26"],
		"correta": 2,
		"explicacao": "a8 = 2 + (8 - 1) * 3 = 23."
	},
	{
		"pergunta": "5, 8, 11, 14, ... Qual e o sexto termo?",
		"opcoes": ["17", "20", "21", "23"],
		"correta": 1,
		"explicacao": "a6 = 5 + (6 - 1) * 3 = 20."
	},
	{
		"pergunta": "20, 17, 14, 11, ... Qual e o proximo termo?",
		"opcoes": ["7", "8", "9", "10"],
		"correta": 1,
		"explicacao": "A razao e -3. Logo, 11 - 3 = 8."
	},
	{
		"pergunta": "Se a1 = 4 e r = 2, quanto vale a10?",
		"opcoes": ["20", "22", "24", "26"],
		"correta": 1,
		"explicacao": "a10 = 4 + (10 - 1) * 2 = 22."
	},
	{
		"pergunta": "Se a1 = 7 e r = 5, quanto vale a4?",
		"opcoes": ["17", "22", "27", "32"],
		"correta": 1,
		"explicacao": "a4 = 7 + (4 - 1) * 5 = 22."
	},
	{
		"pergunta": "Na PA 2, 6, 10, 14, ... qual e a razao?",
		"opcoes": ["2", "3", "4", "6"],
		"correta": 2,
		"explicacao": "A diferenca entre termos consecutivos e 4."
	},
	{
		"pergunta": "Se a1 = 12 e r = -3, quanto vale a5?",
		"opcoes": ["0", "-3", "3", "-1"],
		"correta": 0,
		"explicacao": "a5 = 12 + (5 - 1) * (-3) = 0."
	},
	{
		"pergunta": "Qual e a soma dos termos 2, 4, 6, 8 e 10?",
		"opcoes": ["20", "25", "30", "35"],
		"correta": 2,
		"explicacao": "S = 2 + 4 + 6 + 8 + 10 = 30."
	}
]


# ==========================================
# BANCO DE PERGUNTAS - FASE 2
# ==========================================

var perguntas_fase2: Array[Dictionary] = [
	{
		"pergunta": "4, 9, 14, 19, ... Qual e o proximo termo?",
		"opcoes": ["23", "24", "25", "29"],
		"correta": 1,
		"explicacao": "A razao e 5. Logo, 19 + 5 = 24."
	},
	{
		"pergunta": "Se a1 = 6 e r = 4, quanto vale a7?",
		"opcoes": ["26", "28", "30", "34"],
		"correta": 2,
		"explicacao": "a7 = 6 + (7 - 1) * 4 = 30."
	},
	{
		"pergunta": "30, 25, 20, 15, ... Qual e o proximo termo?",
		"opcoes": ["5", "10", "12", "15"],
		"correta": 1,
		"explicacao": "A razao e -5. Logo, 15 - 5 = 10."
	},
	{
		"pergunta": "Em uma PA, a1 = 5 e a3 = 13. Qual e a razao?",
		"opcoes": ["3", "4", "5", "6"],
		"correta": 1,
		"explicacao": "13 = 5 + 2r. Portanto, r = 4."
	},
	{
		"pergunta": "Qual e a soma dos cinco primeiros termos da PA 3, 6, 9, 12, 15?",
		"opcoes": ["40", "42", "45", "48"],
		"correta": 2,
		"explicacao": "S = 3 + 6 + 9 + 12 + 15 = 45."
	},
	{
		"pergunta": "Se a1 = 2 e r = 5, quanto vale a6?",
		"opcoes": ["22", "25", "27", "32"],
		"correta": 2,
		"explicacao": "a6 = 2 + (6 - 1) * 5 = 27."
	},
	{
		"pergunta": "Na PA 7, 11, 15, 19, ... qual e o decimo termo?",
		"opcoes": ["39", "41", "43", "45"],
		"correta": 2,
		"explicacao": "a10 = 7 + (10 - 1) * 4 = 43."
	},
	{
		"pergunta": "Se a1 = 50 e r = -6, quanto vale a5?",
		"opcoes": ["24", "26", "28", "32"],
		"correta": 1,
		"explicacao": "a5 = 50 + (5 - 1) * (-6) = 26."
	},
	{
		"pergunta": "Na PA 2, 5, 8, 11, ... em qual posicao aparece o numero 29?",
		"opcoes": ["8a", "9a", "10a", "11a"],
		"correta": 2,
		"explicacao": "29 = 2 + (n - 1) * 3. Portanto, n = 10."
	},
	{
		"pergunta": "Qual e a soma dos quatro primeiros termos da PA 5, 8, 11, 14?",
		"opcoes": ["32", "35", "38", "41"],
		"correta": 2,
		"explicacao": "S = 5 + 8 + 11 + 14 = 38."
	}
]


# ==========================================
# INICIALIZAÇÃO DO QUIZ
# ==========================================

func _ready() -> void:

	if DadosJogo.fase_quiz_atual == 2:
		perguntas = perguntas_fase2.duplicate(true)
	else:
		perguntas = perguntas_fase1.duplicate(true)

	perguntas.shuffle()

	DadosJogo.iniciar_quiz()

	for botao in botoes:
		var estilo_normal = botao.get_theme_stylebox("normal")
		var estilo_hover = botao.get_theme_stylebox("hover")
		var estilo_pressed = botao.get_theme_stylebox("pressed")
		var estilo_disabled = botao.get_theme_stylebox("disabled")

		estilos_originais.append({
			"normal": estilo_normal.duplicate() if estilo_normal != null else StyleBoxFlat.new(),
			"hover": estilo_hover.duplicate() if estilo_hover != null else StyleBoxFlat.new(),
			"pressed": estilo_pressed.duplicate() if estilo_pressed != null else StyleBoxFlat.new(),
			"disabled": estilo_disabled.duplicate() if estilo_disabled != null else StyleBoxFlat.new()
		})

	for i in range(botoes.size()):
		botoes[i].pressed.connect(_verificar_resposta.bind(i))

	proxima_button.pressed.connect(_avancar)

	_mostrar_pergunta()


# ==========================================
# PERSONALIZAÇÃO VISUAL DOS BOTÕES
# ==========================================

func _aplicar_cor(botao: Button, cor: Color) -> void:
	var estilo := StyleBoxFlat.new()

	estilo.bg_color = cor
	estilo.set_corner_radius_all(0)
	estilo.set_border_width_all(2)
	estilo.border_color = cor.lightened(0.35)

	botao.add_theme_stylebox_override("normal", estilo)
	botao.add_theme_stylebox_override("hover", estilo)
	botao.add_theme_stylebox_override("pressed", estilo)
	botao.add_theme_stylebox_override("disabled", estilo)

	botao.add_theme_color_override("font_color", COR_TEXTO)
	botao.add_theme_color_override("font_hover_color", COR_TEXTO)
	botao.add_theme_color_override("font_pressed_color", COR_TEXTO)
	botao.add_theme_color_override("font_disabled_color", COR_TEXTO)


func _restaurar_estilos() -> void:
	for i in range(botoes.size()):
		var botao: Button = botoes[i]
		var estilos: Dictionary = estilos_originais[i]

		botao.add_theme_stylebox_override("normal", estilos["normal"])
		botao.add_theme_stylebox_override("hover", estilos["hover"])
		botao.add_theme_stylebox_override("pressed", estilos["pressed"])
		botao.add_theme_stylebox_override("disabled", estilos["disabled"])

		botao.remove_theme_color_override("font_color")
		botao.remove_theme_color_override("font_hover_color")
		botao.remove_theme_color_override("font_pressed_color")
		botao.remove_theme_color_override("font_disabled_color")


# ==========================================
# EXIBIÇÃO DAS PERGUNTAS
# ==========================================

func _mostrar_pergunta() -> void:

	if indice_pergunta >= perguntas.size():

		# Registra a conclusão somente se houver pelo menos 6 acertos.
		DadosJogo.registrar_conclusao_quiz(DadosJogo.fase_quiz_atual)

		# Atualiza a aprovação.
		DadosJogo.porta_quiz_desbloqueada = DadosJogo.acertos >= ACERTOS_MINIMOS

		# Exibe a tela de resultado.
		get_tree().change_scene_to_file(RESULTADO_SCENE)
		return

	respondida = false
	feedback_label.text = ""
	feedback_label.remove_theme_color_override("font_color")

	_restaurar_estilos()

	var dados: Dictionary = perguntas[indice_pergunta]

	progresso_label.text = "Questao %d de %d" % [
		indice_pergunta + 1,
		perguntas.size()
	]

	pergunta_label.text = dados["pergunta"]

	# Embaralha as alternativas.
	var opcoes_embaralhadas: Array = dados["opcoes"].duplicate()
	opcoes_embaralhadas.shuffle()

	var resposta_correta: String = dados["opcoes"][int(dados["correta"])]
	var novo_indice_correto: int = opcoes_embaralhadas.find(resposta_correta)

	dados["correta"] = novo_indice_correto

	for i in range(botoes.size()):
		botoes[i].text = opcoes_embaralhadas[i]
		botoes[i].disabled = false

	proxima_button.disabled = true
	proxima_button.text = "Proxima questao"


# ==========================================
# VERIFICAÇÃO DAS RESPOSTAS
# ==========================================

func _verificar_resposta(indice_opcao: int) -> void:

	if respondida:
		return

	respondida = true

	var dados: Dictionary = perguntas[indice_pergunta]
	var indice_correto: int = int(dados["correta"])
	var correta: bool = indice_opcao == indice_correto

	DadosJogo.registrar_resposta(correta)

	_aplicar_cor(botoes[indice_correto], COR_CORRETA)

	if not correta:
		_aplicar_cor(botoes[indice_opcao], COR_INCORRETA)

	if correta:
		AudioManager.tocar_acerto()
		feedback_label.text = "✓ RESPOSTA CORRETA! +10 PONTOS\n\n" + dados["explicacao"]
		feedback_label.add_theme_color_override("font_color", Color("#55E889"))
	else:
		AudioManager.tocar_erro()
		feedback_label.text = "✗ RESPOSTA INCORRETA!\n\n" + dados["explicacao"]
		feedback_label.add_theme_color_override("font_color", Color("#FF6978"))

	for botao in botoes:
		botao.disabled = true

	if indice_pergunta == perguntas.size() - 1:
		proxima_button.text = "Ver resultado"
	else:
		proxima_button.text = "Proxima questao"

	proxima_button.disabled = false


# ==========================================
# AVANÇO ENTRE AS PERGUNTAS
# ==========================================

func _avancar() -> void:

	if not respondida:
		return

	indice_pergunta += 1

	_mostrar_pergunta()
