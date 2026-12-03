
extends CharacterBody2D

# ==================================================
# MÓDULO: CONFIGURAÇÕES DO JOGADOR
# ==================================================

# Define a velocidade de movimentação do personagem.
@export var velocidade: float = 120.0

# Controla se o jogador está autorizado a se movimentar.
# É utilizado pelo tutorial para bloquear o personagem.
var movimento_liberado: bool = false


# ==================================================
# MÓDULO: REFERÊNCIAS VISUAIS
# ==================================================

# Sprite que representa o livro carregado pelo jogador.
@onready var livro_carregado_sprite: Sprite2D = get_node_or_null("LivroCarregado")

# Label que mostra o número do livro carregado.
@onready var numero_livro_label: Label = get_node_or_null("NumeroLivroLabel")


# ==================================================
# FUNÇÃO: INICIALIZAÇÃO DO JOGADOR
# ==================================================

func _ready() -> void:
	# Restaura a posição salva ao retornar de outra cena.
	if DadosJogo.posicao_jogador != Vector2.ZERO:
		global_position = DadosJogo.posicao_jogador

	# Esconde inicialmente os elementos visuais do livro.
	if livro_carregado_sprite != null:
		livro_carregado_sprite.visible = false

	if numero_livro_label != null:
		numero_livro_label.visible = false


# ==================================================
# FUNÇÃO: ATUALIZAÇÃO VISUAL
# ==================================================

func _process(_delta: float) -> void:
	# Verifica se existe algum livro sendo carregado.
	var carregando_livro = DadosJogo.livro_carregado != -1

	# Mostra ou esconde o sprite do livro.
	if livro_carregado_sprite != null:
		livro_carregado_sprite.visible = carregando_livro

	# Mostra ou esconde o número do livro.
	if numero_livro_label != null:
		numero_livro_label.visible = carregando_livro

		# Atualiza o texto com o número do livro carregado.
		if carregando_livro:
			numero_livro_label.text = str(DadosJogo.livro_carregado)


# ==================================================
# FUNÇÃO: MOVIMENTAÇÃO DO JOGADOR
# ==================================================

func _physics_process(_delta: float) -> void:
	# Impede a movimentação enquanto ela estiver bloqueada.
	if not movimento_liberado:
		velocity = Vector2.ZERO
		move_and_slide()
		return

	# Captura a direção pressionada pelo jogador.
	var direcao = Input.get_vector(
		"ui_left",
		"ui_right",
		"ui_up",
		"ui_down"
	)

	# Aplica a velocidade na direção escolhida.
	velocity = direcao * velocidade

	# Executa a movimentação considerando as colisões.
	move_and_slide()
