
extends Area2D


# ==========================================
# CONFIGURAÇÕES DO LIVRO
# ==========================================

# Número que identifica este livro.
@export var numero_livro: int = 16


# ==========================================
# VARIÁVEIS DE CONTROLE
# ==========================================

# Indica se o jogador está próximo do livro.
var jogador_perto: bool = false

# Indica se o livro já foi coletado.
var coletado: bool = false


# ==========================================
# REFERÊNCIAS À INTERFACE
# ==========================================

# Label utilizada para exibir as mensagens de interação.
@onready var mensagem: Label = $MensagemLabel


# ==========================================
# INICIALIZAÇÃO DO LIVRO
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

# Executada quando um corpo entra na área do livro.
func _on_body_entered(body: Node2D) -> void:

	# Verifica se o corpo detectado é o jogador
	# e se o livro ainda não foi coletado.
	if body.name == "Jogador" and not coletado:

		jogador_perto = true

		# Verifica se o jogador está livre para pegar o livro.
		if DadosJogo.livro_carregado == -1:
			mensagem.text = "E - Pegar livro " + str(numero_livro)
		else:
			mensagem.text = "Você já está carregando um livro!"

		mensagem.visible = true


# Executada quando um corpo sai da área do livro.
func _on_body_exited(body: Node2D) -> void:

	if body.name == "Jogador":
		jogador_perto = false

		# Esconde a mensagem ao sair da área.
		mensagem.visible = false


# ==========================================
# CONTROLE DA INTERAÇÃO
# ==========================================

func _process(_delta: float) -> void:

	# Verifica se o jogador está próximo,
	# se o livro ainda não foi coletado e se pressionou E.
	if jogador_perto and not coletado:

		if Input.is_action_just_pressed("interagir"):
			_coletar_livro()


# ==========================================
# COLETA DO LIVRO
# ==========================================

func _coletar_livro() -> void:

	# Solicita ao gerenciador global a coleta do livro.
	if DadosJogo.pegar_livro(numero_livro):

		# Atualiza o estado do livro.
		coletado = true

		# Exibe a confirmação da coleta.
		mensagem.text = "Livro " + str(numero_livro) + " coletado!"

		# Registra a coleta no console.
		print("Livro ", numero_livro, " coletado!")

		# Remove o objeto da cena.
		queue_free()

	else:

		# Informa que o jogador já está carregando outro livro.
		mensagem.text = "Você já está carregando um livro!"
