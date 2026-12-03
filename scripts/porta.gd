
extends Area2D


# ==========================================
# VARIÁVEIS DE CONTROLE DA PORTA
# ==========================================

# Indica se o jogador está próximo o suficiente para interagir.
var jogador_perto: bool = false

# Indica se a porta já foi aberta.
var porta_aberta: bool = false


# ==========================================
# REFERÊNCIAS AOS ELEMENTOS DA CENA
# ==========================================

# Elementos utilizados para exibir a mensagem de interação.
@onready var mensagem: Label = $MensagemLabel
@onready var painel_mensagem: Panel = $PainelMensagem

# Elementos responsáveis pela animação e pelas colisões.
@onready var animacao: AnimatedSprite2D = $AnimatedSprite2D
@onready var colisao_porta: CollisionShape2D = $CollisionShape2D
@onready var colisao_fisica: CollisionShape2D = $StaticBody2D/CollisionShape2D


# ==========================================
# INICIALIZAÇÃO DA PORTA
# ==========================================

func _ready() -> void:

	# Esconde a mensagem de interação inicialmente.
	mensagem.visible = false
	painel_mensagem.visible = false

	# Caso a porta já esteja aberta ao iniciar a cena,
	# desativa a área de interação.
	if porta_aberta:
		colisao_porta.set_deferred("disabled", true)


# ==========================================
# DETECÇÃO DO JOGADOR
# ==========================================

# Executada quando um corpo entra na área da porta.
func _on_body_entered(body: Node2D) -> void:

	# Verifica se o corpo é o jogador e se a porta está fechada.
	if body.name == "Jogador" and not porta_aberta:

		jogador_perto = true

		# Exibe a instrução para abrir a porta.
		mensagem.text = "Pressione E para abrir"
		mensagem.visible = true
		painel_mensagem.visible = true


# Executada quando um corpo sai da área da porta.
func _on_body_exited(body: Node2D) -> void:

	if body.name == "Jogador":

		# Atualiza o estado de proximidade.
		jogador_perto = false

		# Esconde a mensagem de interação.
		mensagem.visible = false
		painel_mensagem.visible = false


# ==========================================
# VERIFICAÇÃO DA INTERAÇÃO
# ==========================================

func _process(_delta: float) -> void:

	# Verifica se o jogador está próximo
	# e se a porta ainda está fechada.
	if jogador_perto and not porta_aberta:

		# Verifica se o jogador pressionou a tecla de interação.
		if Input.is_action_just_pressed("interagir"):
			_abrir_porta()


# ==========================================
# ABERTURA DA PORTA
# ==========================================

func _abrir_porta() -> void:

	# Atualiza o estado da porta.
	porta_aberta = true


	# Toca som da porta abrindo
	AudioManager.tocar_porta()

	# Esconde a mensagem de interação.
	mensagem.visible = false
	painel_mensagem.visible = false

	# Desativa a colisão física para permitir a passagem.
	colisao_fisica.set_deferred("disabled", true)

	# Executa a animação de abertura.
	animacao.play("abrir")
