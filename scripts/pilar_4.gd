
extends Sprite2D


# ==========================================
# VARIÁVEIS DE CONTROLE DO PILAR
# ==========================================

# Indica se o jogador está próximo do pilar.
var jogador_perto: bool = false

# Indica se o desafio deste pilar já foi resolvido.
var desafio_resolvido: bool = false


# ==========================================
# REFERÊNCIAS AOS ELEMENTOS DA INTERFACE
# ==========================================

# Mensagem utilizada para orientar o jogador.
@onready var mensagem: Label = $MensagemLabel

# Label que exibe o número que falta na sequência.
@onready var numero_faltante: Label = $NumeroFaltante

# Campo utilizado para digitar a resposta.
@onready var resposta_input: LineEdit = $RespostaInput


# ==========================================
# INICIALIZAÇÃO DO PILAR
# ==========================================

func _ready() -> void:

	# Esconde a mensagem e o campo de resposta inicialmente.
	mensagem.visible = false
	resposta_input.visible = false

	# Verifica se o desafio já foi resolvido anteriormente.
	if DadosJogo.desafio_pa_resolvido:

		# Atualiza o estado local do pilar.
		desafio_resolvido = true

		# Exibe o número correto na sequência.
		numero_faltante.text = "13"

		# Remove os espinhos caso o desafio já esteja concluído.
		_remover_espinhos()

	else:

		# Exibe uma interrogação enquanto o desafio não for resolvido.
		numero_faltante.text = "?"


# ==========================================
# DETECÇÃO DO JOGADOR
# ==========================================

# Executada quando o jogador entra na área de interação.
func _on_area_interacao_body_entered(body: Node2D) -> void:

	if body.name == "Jogador":
		jogador_perto = true

		# Exibe uma mensagem de acordo com o estado do desafio.
		if desafio_resolvido:
			mensagem.text = "O pilar foi completado!"
		else:
			mensagem.text = "Aperte E para interagir"

		mensagem.visible = true


# Executada quando o jogador sai da área de interação.
func _on_area_interacao_body_exited(body: Node2D) -> void:

	if body.name == "Jogador":
		jogador_perto = false

		# Esconde os elementos de interação.
		mensagem.visible = false
		resposta_input.visible = false


# ==========================================
# CONTROLE DA INTERAÇÃO
# ==========================================

func _process(_delta: float) -> void:

	# Impede interações quando o jogador está distante.
	if not jogador_perto:
		return

	# Verifica se o jogador pressionou a tecla de interação.
	if Input.is_action_just_pressed("interagir"):

		# Caso o desafio já esteja resolvido, apenas exibe a mensagem.
		if desafio_resolvido:
			mensagem.text = "O pilar foi completado!"
			mensagem.visible = true




		else:
			# Apresenta a mensagem do enigma.
			mensagem.text = "Parece que falta alguma coisa neste pilar..."
			mensagem.visible = true

			# Mostra o campo de resposta e prepara a digitação.
			resposta_input.visible = true
			resposta_input.clear()
			resposta_input.grab_focus()

	# Verifica se o jogador pressionou Enter enquanto
	# o campo de resposta está visível.
	if resposta_input.visible and Input.is_action_just_pressed("ui_accept"):
		_verificar_resposta()


# ==========================================
# VERIFICAÇÃO DA RESPOSTA
# ==========================================

func _verificar_resposta() -> void:

	# Compara o texto digitado com o número esperado.
	# strip_edges() remove espaços no início e no final.
	if resposta_input.text.strip_edges() == "13":

		# Marca o desafio como resolvido.
		desafio_resolvido = true
		DadosJogo.desafio_pa_resolvido = true

		# Atualiza o número exibido no pilar.
		numero_faltante.text = "13"

		# Informa que a resposta está correta.
		mensagem.text = "O número se encaixa! O pilar foi completado."

		# Esconde o campo de resposta.
		resposta_input.visible = false

		# Remove os espinhos para liberar a passagem.
		_remover_espinhos()

		# Toca som de conclusão do puzzle
		AudioManager.tocar_puzzle()

	else:

		# Informa que a resposta está incorreta.
		mensagem.text = "Não parece correto. Observe os outros pilares."

		# Limpa o campo para permitir uma nova tentativa.
		resposta_input.clear()
		resposta_input.grab_focus()


# ==========================================
# REMOÇÃO DOS ESPINHOS
# ==========================================

func _remover_espinhos() -> void:

	# Procura a camada de espinhos na estrutura da cena.
	var espinhos = get_node_or_null("../../EspinhosLayer")

	# Verifica se a camada foi encontrada.
	if espinhos != null:

		# Remove os três espinhos pelas suas coordenadas.
		espinhos.erase_cell(Vector2i(-1, -16))
		espinhos.erase_cell(Vector2i(0, -15))
		espinhos.erase_cell(Vector2i(1, -16))

	else:

		# Emite um aviso caso a camada não exista.
		push_warning("EspinhosLayer não encontrado!")
