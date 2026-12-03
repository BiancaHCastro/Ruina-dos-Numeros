
extends Node

# ==================================================
# REFERÊNCIAS DOS ÁUDIOS
# ==================================================

const MUSICA_FASE = "res://assets/audio/The Icy Cave.mp3"
const SOM_PORTA = "res://assets/audio/dragon-studio-opening-door-450444.mp3"
const SOM_ERRO = "res://assets/audio/error-wrong.mp3"
const SOM_ACERTO = "res://assets/audio/right_answer.wav"
const SOM_PUZZLE = "res://assets/audio/VITORIA FINAL emand_edroff-victory-bell-success-fanfare-576275.mp3"

# ==================================================
# REPRODUTORES DE ÁUDIO
# ==================================================

var musica: AudioStreamPlayer
var efeitos: AudioStreamPlayer


func _ready():
	musica = AudioStreamPlayer.new()
	musica.name = "Musica"
	add_child(musica)

	efeitos = AudioStreamPlayer.new()
	efeitos.name = "Efeitos"
	add_child(efeitos)


# ==================================================
# CONTROLE DE MÚSICA
# ==================================================

func tocar_musica(caminho: String):
	var audio = load(caminho) as AudioStream

	if audio == null:
		push_warning("Não foi possível carregar a música: " + caminho)
		return

	musica.stream = audio
	musica.play()


func parar_musica():
	musica.stop()


func parar_musica_ambiente():
	get_tree().call_group("musica_ambiente", "stop")


# ==================================================
# CONTROLE DE EFEITOS SONOROS
# ==================================================

func tocar_efeito(caminho: String, volume_db: float = 0.0):
	var audio = load(caminho) as AudioStream

	if audio == null:
		push_warning("Não foi possível carregar o efeito: " + caminho)
		return

	efeitos.volume_db = volume_db
	efeitos.stream = audio
	efeitos.play()


# ==================================================
# EFEITOS PRÉ-CONFIGURADOS
# ==================================================

func tocar_porta():
	tocar_efeito(SOM_PORTA)


func tocar_puzzle():
	parar_musica_ambiente()
	tocar_efeito(SOM_PUZZLE)


func tocar_acerto():
	tocar_efeito(SOM_ACERTO)


func tocar_erro():
	tocar_efeito(SOM_ERRO, -12.0)
