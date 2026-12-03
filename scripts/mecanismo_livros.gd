
extends Area2D


# ==========================================
# VARIÁVEIS DE CONTROLE DO MECANISMO
# ==========================================

# Indica se o jogador está próximo do mecanismo.
var jogador_perto: bool = false

# Indica se a passagem já foi liberada.
var mecanismo_aberto: bool = false


# ==========================================
# REFERÊNCIAS AOS ELEMENTOS DA CENA
# ==========================================

# Label utilizada para apresentar mensagens ao jogador.
@onready var mensagem: Label = $MensagemLabel

# Referência à camada de espinhos que bloqueia a passagem.
@onready var espinhos: TileMapLayer = get_node("../../EspinhosLayer")


# ==========================================
# INICIALIZAÇÃO DO MECANISMO
# ==========================================

func _ready() -> void:

	# Esconde a mensagem inicialmente.
	mensagem.visible = false

	# Conecta os sinais de entrada e saída da área.
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)


# ==========================================
# DETECÇÃO DO JOGADOR
# ==========================================

# Executada quando um corpo entra na área do mecanismo.
func _on_body_entered(body: Node2D) -> void:

	if body.name == "Jogador":
		jogador_perto = true

		# Atualiza a mensagem conforme o estado do mecanismo.
		_atualizar_mensagem()


# Executada quando um corpo sai da área do mecanismo.
func _on_body_exited(body: Node2D) -> void:

	if body.name == "Jogador":
		jogador_perto = false

		# Esconde a mensagem quando o jogador se afasta.
		mensagem.visible = false


# ==========================================
# VERIFICAÇÃO DO ESTADO DO MECANISMO
# ==========================================

func _process(_delta: float) -> void:

	# Verifica se o quebra-cabeça dos livros foi concluído
	# e se a passagem ainda não foi liberada.
	if DadosJogo.puzzle_livros_resolvido and not mecanismo_aberto:
		_abrir_mecanismo()


# ==========================================
# ATUALIZAÇÃO DAS MENSAGENS
# ==========================================

func _atualizar_mensagem() -> void:

	# Define a mensagem de acordo com o estado atual.
	if mecanismo_aberto:
		mensagem.text = "A passagem foi liberada!"

	elif DadosJogo.puzzle_livros_resolvido:
		mensagem.text = "Aperte E para liberar a passagem."

	else:
		mensagem.text = "Os três livros precisam ser organizados."

	# A mensagem só fica visível quando o jogador está próximo.
	mensagem.visible = jogador_perto


# ==========================================
# ABERTURA DO MECANISMO
# ==========================================

func _abrir_mecanismo() -> void:

	# Registra que o mecanismo foi aberto.
	mecanismo_aberto = true

	# Remove todos os espinhos da camada,
	# liberando a passagem para o jogador.
	espinhos.clear()

	# Registra mensagens no console para acompanhamento.
	print("Todos os livros foram organizados!")
	print("Passagem liberada!")

	# Atualiza a mensagem caso o jogador esteja próximo.
	if jogador_perto:
		_atualizar_mensagem()
