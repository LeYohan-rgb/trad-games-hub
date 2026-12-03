extends VBoxContainer

@onready var choose_game_mode_lbl = $Control2/Panel/Label
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	choose_game_mode_lbl.text = "Choose a game mode for " + Global.game_names[Global.playing_game] + "."


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_mult_btn_pressed() -> void:
	Global.game_mode = 0
	get_tree().change_scene_to_file("res://Scenes/hosting_room.tscn")
	


func _on_bot_btn_pressed() -> void:
	
	Global.game_mode = 1
	#GO TO ADJIBOTO BOT
	if Global.playing_game == 1:
		get_tree().change_scene_to_file("res://Scenes/adjiboto_room.tscn")
	if Global.playing_game == 2:
		get_tree().change_scene_to_file("res://Scenes/bul_room.tscn")
	if Global.playing_game == 3:
		get_tree().change_scene_to_file("res://Scenes/romavoa_room.tscn")
		
func _on_go_back_btn_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/game_selector.tscn")
