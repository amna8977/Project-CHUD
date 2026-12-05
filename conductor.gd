extends AudioStreamPlayer2D

@export var bpm := 120.0
var beat := 0.0


func _ready() -> void:
	play()


func _process(_delta: float) -> void:
	if playing:
		var time = get_playback_position() + AudioServer.get_time_since_last_mix()
		time -= AudioServer.get_output_latency()
		beat = time * bpm / 60.0
