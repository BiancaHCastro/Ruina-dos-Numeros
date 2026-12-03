
extends Area2D

# ==================================================
# MÓDULO: CONFIGURAÇÕES DA PORTA
# ==================================================

# Identifica se a porta pertence à fase 1 ou à fase 2.
@export_range(1, 2) var fase_porta: int = 1

# Define a cena de destino após a aprovação.
@export_file("*.tscn") var cena_destino: String = "res://scenes/fase2.tscn"

# Caminho da cena responsável pelo sistema de perguntas.
const QUIZ_SCENE := "res://scenes/jogo.tscn"

# Indica se o jogador está próximo da porta.
var jogador_perto: bool = false


# ==================================================
# MÓDULO: REFERÊNCIAS DOS NÓS
# ==================================================

@onready var mensagem: Label = $MensagemLabel
@onready var painel_mensagem: Panel = $PainelMensagem

# Área responsável por detectar a aproximação do jogador.
@onready var colisao_interacao: CollisionShape2D = $CollisionShape2D

# Colisão física que impede o jogador de atravessar a porta.
@onready var colisao_fisica: CollisionShape2D = $StaticBody2D/CollisionShape2D

# Sprite utilizado para representar o estado da porta.
@onready var sprite_porta: Sprite2D = $Sprite2D

# Texturas da porta fechada e aberta.
var porta_fechada = preload("res://assets/dungeon/Tiles/tile_0045.png")
var porta_aberta = preload("res://assets/dungeon/Tiles/tile_0033.png")


# ==================================================
# FUNÇÃO: INICIALIZAÇÃO DA PORTA
# ==================================================

func _ready() -> void:
	mensagem.visible = false
	painel_mensagem.visible = false

	colisao_interacao.set_deferred("disabled", false)

	_atualizar_porta()


# ==================================================
# FUNÇÕES: DETECÇÃO DO JOGADOR
# ==================================================

func _on_body_entered(body: Node2D) -> void:
	if body.name == "Jogador":
		jogador_perto = true
		_atualizar_mensagem()


func _on_body_exited(body: Node2D) -> void:
	if body.name == "Jogador":
		jogador_perto = false
		mensagem.visible = false
		painel_mensagem.visible = false


# ==================================================
# FUNÇÃO: ATUALIZAÇÃO DA MENSAGEM
# ==================================================

func _atualizar_mensagem() -> void:
	if DadosJogo.quiz_concluido(fase_porta):
		mensagem.text = "E - Atravessar a porta"
	else:
		mensagem.text = "E - Iniciar desafio"

	mensagem.visible = true
	painel_mensagem.visible = true


# ==================================================
# FUNÇÃO: CONTROLE DA INTERAÇÃO
# ==================================================

func _process(_delta: float) -> void:
	_atualizar_porta()

	# Não permite interação se o jogador estiver distante.
	if not jogador_perto:
		return

	if Input.is_action_just_pressed("interagir"):

		# Se o quiz foi concluído com pelo menos 6 acertos.
		if DadosJogo.quiz_concluido(fase_porta):
			DadosJogo.posicao_jogador = Vector2.ZERO

			# Toca o som antes de trocar de cena.
			AudioManager.tocar_porta()

			get_tree().change_scene_to_file(cena_destino)

		# Caso contrário, inicia o quiz.
		else:
			var jogador = get_tree().current_scene.get_node_or_null("Jogador")

			if jogador == null:
				print("ERRO: Jogador não encontrado!")
				return

			# Salva a posição do jogador.
			DadosJogo.posicao_jogador = jogador.global_position

			# Informa qual fase está utilizando o quiz.
			DadosJogo.fase_quiz_atual = fase_porta

			# Abre a cena do quiz.
			get_tree().change_scene_to_file(QUIZ_SCENE)


# ==================================================
# FUNÇÃO: ATUALIZAÇÃO DO ESTADO DA PORTA
# ==================================================

func _atualizar_porta() -> void:
	var concluido = DadosJogo.quiz_concluido(fase_porta)

	# Mantém a colisão física da porta ativa.
	colisao_fisica.set_deferred("disabled", false)

	$StaticBody2D.set_collision_layer_value(1, true)
	$StaticBody2D.set_collision_mask_value(1, true)

	# Altera a aparência conforme a aprovação.
	sprite_porta.texture = porta_aberta if concluido else porta_fechada

	if jogador_perto:
		_atualizar_mensagem()
