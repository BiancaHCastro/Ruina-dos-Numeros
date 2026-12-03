
extends CanvasLayer


# ==========================================
# REFERÊNCIAS AOS ELEMENTOS DA INTERFACE
# ==========================================

# Fundo escuro que destaca a janela do tutorial.
@onready var fundo: ColorRect = $FundoEscuro

# Painel que contém as instruções do tutorial.
@onready var painel: PanelContainer = $PainelTutorial

# Botão utilizado para iniciar o jogo.
@onready var botao_comecar: Button = $PainelTutorial/Conteudo/BotaoComecar


# ==========================================
# REFERÊNCIA AO JOGADOR
# ==========================================

# Armazena a referência ao personagem para
# controlar sua movimentação durante o tutorial.
var jogador: CharacterBody2D


# ==========================================
# INICIALIZAÇÃO DO TUTORIAL
# ==========================================

func _ready() -> void:

	# Procura o nó Jogador na cena principal.
	jogador = get_parent().get_node_or_null("Jogador")

	# Verifica se o jogador foi encontrado.
	if jogador == null:
		push_error("Não foi possível encontrar o nó Jogador!")
		return

	# Conecta o botão à função que inicia o jogo.
	botao_comecar.pressed.connect(_comecar_jogo)

	# Verifica se o tutorial já foi exibido anteriormente.
	if DadosJogo.tutorial_exibido:

		# Se já foi exibido, mantém a interface escondida.
		fundo.visible = false
		painel.visible = false

		# Libera a movimentação do jogador.
		jogador.movimento_liberado = true

	else:

		# Se for a primeira vez, exibe o tutorial.
		fundo.visible = true
		painel.visible = true

		# Impede a movimentação até o jogador iniciar.
		jogador.movimento_liberado = false


# ==========================================
# INÍCIO DO JOGO
# ==========================================

func _comecar_jogo() -> void:

	# Esconde os elementos da interface do tutorial.
	fundo.visible = false
	painel.visible = false

	# Registra no sistema global que o tutorial
	# já foi apresentado ao jogador.
	DadosJogo.tutorial_exibido = true

	# Libera a movimentação do personagem.
	if jogador != null:
		jogador.movimento_liberado = true
