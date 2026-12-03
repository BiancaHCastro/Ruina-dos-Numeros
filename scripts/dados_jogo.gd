
extends Node

# ==================================================
# MÓDULO: DADOS GERAIS DO JOGO
# Responsável por armazenar informações compartilhadas
# entre as diferentes cenas do jogo.
# ==================================================

# Pontuação e desempenho do jogador.
var pontuacao: int = 0
var questoes_respondidas: int = 0
var acertos: int = 0

# Guarda a posição do jogador ao trocar de cena.
var posicao_jogador: Vector2 = Vector2.ZERO


# ==================================================
# MÓDULO: PROGRESSO DAS FASES
# Controla o desbloqueio e a conclusão dos desafios.
# ==================================================

var porta_quiz_desbloqueada: bool = false
var desafio_pa_resolvido: bool = false

# Identifica qual fase está utilizando o quiz.
var fase_quiz_atual: int = 1

# Registra a conclusão dos quizzes de cada fase.
var quiz_fase1_concluido: bool = false
var quiz_fase2_concluido: bool = false


# ==================================================
# MÓDULO: TUTORIAL
# Controla se o tutorial inicial já foi apresentado.
# ==================================================

var tutorial_exibido: bool = false


# ==================================================
# MÓDULO: PUZZLE DOS LIVROS - FASE 2
# Controla o transporte e a organização dos livros.
# ==================================================

# -1 significa que o jogador não está carregando um livro.
var livro_carregado: int = -1

# Armazena os números dos livros colocados nas estantes.
var livros_colocados: Array[int] = []

# Indica se o desafio de organização dos livros foi concluído.
var puzzle_livros_resolvido: bool = false


# ==================================================
# FUNÇÕES: GERENCIAMENTO DA PARTIDA
# ==================================================

# Reinicia todos os dados ao iniciar uma nova partida.
func iniciar_partida() -> void:
	pontuacao = 0
	questoes_respondidas = 0
	acertos = 0

	posicao_jogador = Vector2.ZERO

	porta_quiz_desbloqueada = false
	desafio_pa_resolvido = false

	fase_quiz_atual = 1
	quiz_fase1_concluido = false
	quiz_fase2_concluido = false

	tutorial_exibido = false

	livro_carregado = -1
	livros_colocados.clear()
	puzzle_livros_resolvido = false


# ==================================================
# FUNÇÕES: SISTEMA DE QUIZ
# ==================================================

# Zera os dados de desempenho antes de iniciar um quiz.
func iniciar_quiz() -> void:
	pontuacao = 0
	questoes_respondidas = 0
	acertos = 0


# Registra uma resposta e atualiza a pontuação.
# Cada resposta correta acrescenta 10 pontos.
func registrar_resposta(correta: bool) -> void:
	questoes_respondidas += 1

	if correta:
		acertos += 1
		pontuacao += 10


# Registra a conclusão do quiz correspondente à fase.
# O quiz só é considerado concluído se houver pelo menos um acerto.
func registrar_conclusao_quiz(fase: int) -> void:
	if acertos <= 6:
		return

	if fase == 1:
		quiz_fase1_concluido = true
	elif fase == 2:
		quiz_fase2_concluido = true


# Verifica se o jogador já concluiu o quiz de uma fase.
func quiz_concluido(fase: int) -> bool:
	if fase == 1:
		return quiz_fase1_concluido

	if fase == 2:
		return quiz_fase2_concluido

	return false


# ==================================================
# FUNÇÕES: SISTEMA DOS LIVROS
# ==================================================

# Permite pegar um livro caso o jogador não esteja
# carregando outro.
# Retorna true se conseguiu pegar o livro.
func pegar_livro(numero: int) -> bool:
	if livro_carregado != -1:
		return false

	livro_carregado = numero
	return true


# Remove o livro que está sendo carregado pelo jogador.
func guardar_livro() -> void:
	livro_carregado = -1


# Registra um livro colocado em uma estante.
# Evita registrar o mesmo número mais de uma vez.
func registrar_livro_colocado(numero: int) -> void:
	if not livros_colocados.has(numero):
		livros_colocados.append(numero)

	if verificar_livros():
		puzzle_livros_resolvido = true


# Verifica se os três livros necessários foram colocados.
func verificar_livros() -> bool:
	return livros_colocados.size() >= 3
