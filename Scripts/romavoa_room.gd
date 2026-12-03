extends VBoxContainer

@onready var my_plr_lbl = $my_player_panel/HBoxContainer/my_plr_lbl
@onready var opp_plr_lbl = $opp_player_panel/HBoxContainer/opp_plr_lbl
@onready var message_lbl = $message_container/message_panel/message_label

var replay_agreement : Array = [false, false]
var plr_disconnected_index : int = 0
var opp_player_disconnected : bool = false
var game_paused : bool = false

var game_state : Dictionary = {
	1: [0, "none"],
	2: [0, "none"],
	3: [0, "none"],
	4: [0, "none"],
	5: [0, "none"],
	6: [0, "none"],
	7: [0, "none"],
	8: [0, "none"],
	9: [0, "none"],
	10: [0, "none"],
	11: [0, "none"],
	12: [0, "none"],
	13: [0, "none"],
	14: [0, "none"],
	15: [0, "none"],
	16: [0, "none"],
	17: [0, "none"],
	18: [0, "none"],
	19: [0, "none"],
	20: [0, "none"],
	21: [0, "none"],
	22: [0, "none"],
	23: [0, "none"],
	24: [0, "none"],
	25: [0, "none"],
	26: [0, "none"],
	27: [0, "none"],
	28: [0, "none"],
	29: [0, "none"],
	30: [0, "none"],
	31: [0, "none"],
	32: [0, "none"],
	33: [0, "none"],
	34: [0, "none"],
	35: [0, "none"],
	36: [0, "none"],
	37: [0, "none"],
	38: [0, "none"],
	39: [0, "none"],
	40: [0, "none"],
	41: [0, "none"],
	42: [0, "none"],
	43: [0, "none"],
	44: [0, "none"],
	45: [0, "none"], 
	46: [0, "none"], 
	47: [1, "client"], #client 1st spawn
	48: [1, "client"], #client 2nd spawn
	49: [1, "host"], #host 1st spawn
	50: [1, "host"], #host 2nd spawn
	51: [0, "none"], #client leftover 
	52: [0, "none"], #client leftover 2
	53: [0, "none"], #host leftover 
	54: [0, "none"], #host left over 2
}

@onready var holes_nodes : Dictionary = {
	1: $Control/romavoa_board_container/GridContainer/VBoxContainer21/hole_1,
	2: $Control/romavoa_board_container/GridContainer/VBoxContainer20/hole_2,
	3: $Control/romavoa_board_container/GridContainer/VBoxContainer19/hole_3,
	4: $Control/romavoa_board_container/GridContainer/VBoxContainer18/hole_4,
	5: $Control/romavoa_board_container/GridContainer/VBoxContainer17/hole_5,
	6: $Control/romavoa_board_container/GridContainer/VBoxContainer16/hole_6,
	7: $Control/romavoa_board_container/GridContainer/VBoxContainer15/hole_7,
	8: $Control/romavoa_board_container/GridContainer/VBoxContainer14/hole_8,
	9: $Control/romavoa_board_container/GridContainer/VBoxContainer13/hole_9,
	10: $Control/romavoa_board_container/GridContainer/VBoxContainer12/hole_10,
	11: $Control/romavoa_board_container/GridContainer/VBoxContainer10/hole_11,
	12: $Control/romavoa_board_container/GridContainer/VBoxContainer9/hole_12,
	13: $Control/romavoa_board_container/GridContainer/VBoxContainer8/hole_13,
	14: $Control/romavoa_board_container/GridContainer/VBoxContainer7/hole_14,
	15: $Control/romavoa_board_container/GridContainer/VBoxContainer6/hole_15,
	16: $Control/romavoa_board_container/GridContainer/VBoxContainer6/hole_16,
	17: $Control/romavoa_board_container/GridContainer/VBoxContainer6/hole_17,
	18: $Control/romavoa_board_container/GridContainer/VBoxContainer6/hole_18,
	19: $Control/romavoa_board_container/GridContainer/VBoxContainer6/hole_19,
	20: $Control/romavoa_board_container/GridContainer/VBoxContainer6/hole_20,
	21: $Control/romavoa_board_container/GridContainer/VBoxContainer6/hole_21,
	22: $Control/romavoa_board_container/GridContainer/VBoxContainer6/hole_22,
	23: $Control/romavoa_board_container/GridContainer/VBoxContainer6/hole_23,
	24: $Control/romavoa_board_container/GridContainer/VBoxContainer6/hole_24,
	25: $Control/romavoa_board_container/GridContainer/VBoxContainer7/hole_25,
	26: $Control/romavoa_board_container/GridContainer/VBoxContainer8/hole_26,
	27: $Control/romavoa_board_container/GridContainer/VBoxContainer9/hole_27,
	28: $Control/romavoa_board_container/GridContainer/VBoxContainer10/hole_28,
	29: $Control/romavoa_board_container/GridContainer/VBoxContainer12/hole_29,
	30: $Control/romavoa_board_container/GridContainer/VBoxContainer13/hole_30,
	31: $Control/romavoa_board_container/GridContainer/VBoxContainer14/hole_31,
	32: $Control/romavoa_board_container/GridContainer/VBoxContainer15/hole_32,
	33: $Control/romavoa_board_container/GridContainer/VBoxContainer16/hole_33,
	34: $Control/romavoa_board_container/GridContainer/VBoxContainer16/hole_34,
	35: $Control/romavoa_board_container/GridContainer/VBoxContainer16/hole_35,
	36: $Control/romavoa_board_container/GridContainer/VBoxContainer16/hole_36,
	37: $Control/romavoa_board_container/GridContainer/VBoxContainer16/hole_37,
	38: $Control/romavoa_board_container/GridContainer/VBoxContainer16/hole_38,
	39: $Control/romavoa_board_container/GridContainer/VBoxContainer16/hole_39,
	40: $Control/romavoa_board_container/GridContainer/VBoxContainer16/hole_40,
	41: $Control/romavoa_board_container/GridContainer/VBoxContainer16/hole_41,
	42: $Control/romavoa_board_container/GridContainer/VBoxContainer/hole_42,
	43: $Control/romavoa_board_container/GridContainer/VBoxContainer2/hole_43,
	44: $Control/romavoa_board_container/GridContainer/VBoxContainer3/hole_44,
	45: $Control/romavoa_board_container/GridContainer/VBoxContainer4/hole_45,
	46: $Control/romavoa_board_container/GridContainer/VBoxContainer5/hole_46,
	47: $Control/romavoa_board_container/GridContainer/VBoxContainer21/hole_47,
	48: $Control/romavoa_board_container/GridContainer/VBoxContainer21/hole_48,
	49: $Control/romavoa_board_container/GridContainer/VBoxContainer/hole_49,
	50: $Control/romavoa_board_container/GridContainer/VBoxContainer/hole_50,
	51: $Control/romavoa_board_container/GridContainer/VBoxContainer21/hole_51,
	52: $Control/romavoa_board_container/GridContainer/VBoxContainer21/hole_52,
	53: $Control/romavoa_board_container/GridContainer/VBoxContainer/hole_53,
	54: $Control/romavoa_board_container/GridContainer/VBoxContainer/hole_54
}

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	set_up()
	
	if Global.game_mode == 0:
		multiplayer.peer_disconnected.connect(_on_peer_disconnected)
		multiplayer.server_disconnected.connect(_on_server_disconnected)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func reset_all_variables() -> void:
	replay_agreement = [false, false]
	opp_player_disconnected = false
	plr_disconnected_index = 0
	game_paused = false
	
	
func _on_peer_disconnected(id : int) -> void:
	replay_agreement[1] = false
	plr_disconnected_index = 1
	opp_player_disconnected = true

func _on_server_disconnected() -> void:
	replay_agreement[0] = false
	plr_disconnected_index = 0
	opp_player_disconnected = true
	
func set_up():
	game_paused = true
	set_up_the_board(game_state)
	
func set_up_the_board(state : Dictionary) -> void:
	for i in range(1,55):
		if i <= 46:
			if state[i][0] == 0:
				holes_nodes[i].icon = load("res://Graphics/romavoa_game/emtpy_hole.png")
			elif state[i][0] == 1:
				holes_nodes[i].icon = load("res://Graphics/romavoa_game/" + state[i][1] + "_piece.png")
			else:
				holes_nodes[i].icon = load("res://Graphics/romavoa_game/" + state[i][1] + "_piece_2.png")
		else:
			if state[i][0] == 0:
				holes_nodes[i].icon = load("res://Graphics/romavoa_game/no_hole.png")
			else:
				holes_nodes[i].icon = load("res://Graphics/romavoa_game/" + state[i][1] + "_piece.png")
