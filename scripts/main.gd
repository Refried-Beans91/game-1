extends Control

@export var max_aspect : float = 0.75

@onready var aspect_ratio_container: AspectRatioContainer = $AspectRatioContainer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	set_aspect()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

func set_aspect():
	var vp_rect = get_viewport_rect()
	var aspect = vp_rect.size.x / vp_rect.size.y
	
	aspect = min(max_aspect,aspect) #dont let aspect get to wide
	
	aspect_ratio_container.ratio = aspect


func _on_resized() -> void:
	if is_node_ready():
		set_aspect()


func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/blackjack_main.tscn")
