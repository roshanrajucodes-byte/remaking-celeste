extends Area2D
@onready var player: CharacterBody2D = $"../CharacterBody2D"
@onready var area_2d: Area2D = $"../Area2D"


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_body_entered(body: Node2D) -> void:
	player.position = area_2d.position
