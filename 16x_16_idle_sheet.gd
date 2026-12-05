extends AnimatedSprite2D

func _ready() -> void:
	play('idle')
	animation_finished.connect(_on_animation_finished)

func play_attack() -> void:
	play("attack")

func play_jump() -> void:
	play("jump")

func _on_animation_finished() -> void:
	if animation == "attack" or animation == "jump":
		play("idle")
