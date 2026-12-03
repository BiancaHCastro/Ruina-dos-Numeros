
extends Area2D


# ==========================================
# CONFIGURAÇÕES DA ESTANTE
# ==========================================

# Número do livro esperado nesta estante.
@export var numero_correto: int = 16

# Sequência de PA apresentada ao jogador.
@export_multiline var sequencia: String = "4, 8, 12, ?"


# ==========================================
# VARIÁVEIS DE CONTROLE
# ==========================================

# Indica se o jogador está próximo da estante.
var jogador_perto: bool = false

# Indica se o livro correto já foi colocado.
var livro_colocado: bool = false


# ==========================================
# REFERÊNCIAS À INTERFACE
# ==========================================

# Label utilizada para apresentar instruções e mensagens.
@onready var mensagem: Label = $MensagemLabel


# ==========================================
# INICIALIZAÇÃO DA ESTANTE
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

# Executada quando o jogador entra na área da estante.
func _on_body_entered(body: Node2D) -> void:

	if body.name == "Jogador":
		jogador_perto = true

		# Exibe uma mensagem conforme o estado da estante.
		if livro_colocado:
			mensagem.text = "Esta estante já está organizada!"
		else:
			mensagem.text = "Sequência: " + sequencia + "\nAperte E para colocar o livro."

		mensagem.visible = true


# Executada quando o jogador sai da área da estante.
func _on_body_exited(body: Node2D) -> void:

	if body.name == "Jogador":
		jogador_perto = false

		# Esconde a mensagem ao se afastar.
		mensagem.visible = false


# ==========================================
# CONTROLE DA INTERAÇÃO
# ==========================================

func _process(_delta: float) -> void:

	# Verifica se o jogador está próximo e pressionou E.
	if jogador_perto and Input.is_action_just_pressed("interagir"):
		_colocar_livro()


# ==========================================
# COLOCAÇÃO E VERIFICAÇÃO DO LIVRO
# ==========================================

func _colocar_livro() -> void:

	# Impede que um livro seja colocado novamente
	# em uma estante já organizada.
	if livro_colocado:
		mensagem.text = "Esta estante já está organizada!"
		return

	# Verifica se o jogador está carregando algum livro.
	if DadosJogo.livro_carregado == -1:
		mensagem.text = "Você precisa carregar um livro!"
		return

	# Compara o livro carregado com o número esperado.
	if DadosJogo.livro_carregado == numero_correto:

		# Registra que o livro correto foi colocado.
		livro_colocado = true
		DadosJogo.registrar_livro_colocado(numero_correto)

		# Atualiza o estado do jogador, deixando-o sem livro.
		DadosJogo.guardar_livro()

		# Exibe a confirmação da colocação.
		mensagem.text = "Livro colocado corretamente!"

		# Registra a ação no console.
		print("Livro ", numero_correto, " colocado!")

		# Verifica se todos os livros foram organizados.
		if DadosJogo.puzzle_livros_resolvido:
			print("Todos os livros foram organizados!")

			# Reproduz o som de conclusão do puzzle.
			AudioManager.tocar_puzzle()

	else:

		# Informa que o livro carregado não corresponde
		# ao número esperado pela estante.
		mensagem.text = "Esse não é o livro correto!"
