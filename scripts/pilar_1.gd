
extends Sprite2D

var jogador_perto: bool = false

@onready var mensagem: Label = $MensagemLabel

func _ready() -> void:
	mensagem.visible = false

func _on_area_interacao_body_entered(body: Node2D) -> void:
	if body.name == "Jogador":
		jogador_perto = true
		mensagem.text = "Aperte E para interagir"
		mensagem.visible = true

func _on_area_interacao_body_exited(body: Node2D) -> void:
	if body.name == "Jogador":
		jogador_perto = false
		mensagem.visible = false

func _process(_delta: float) -> void:
	if jogador_perto and Input.is_action_just_pressed("interagir"):
		mensagem.text = "Parece haver um número gravado neste pilar... 4."
		mensagem.visible = true
