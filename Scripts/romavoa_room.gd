extends VBoxContainer

@onready var my_plr_lbl = $my_player_panel/HBoxContainer/my_plr_lbl
@onready var opp_plr_lbl = $opp_player_panel/HBoxContainer/opp_plr_lbl
@onready var message_lbl = $message_container/message_panel/message_label

var replay_agreement : Array = [false, false]
var plr_disconnected_index : int = 0
var opp_player_disconnected : bool = false
var game_paused : bool = false

var game_state : Dictionary = {
	1: 0,
	2: 0,
	3: 0,
	4: 0,
	5: 0,
	6: 0,
	7: 0,
	8: 0,
	9: 0,
	10: 0,
	11: 0,
	12: 0,
	13: 0,
	14: 0,
	15: 0,
	16: 0,
	17: 0,
	18: 0,
	19: 0,
	20: 0,
	21: 0,
	22: 0,
	23: 0,
	24: 0,
	25: 0,
	26: 0,
	27: 0,
	28: 0,
	29: 0,
	30: 0,
	31: 0,
	32: 0,
	33: 0,
	34: 0,
	35: 0,
	36: 0,
	37: 0,
	38: 0,
	39: 0,
	40: 0,
	41: 0,
	42: 0,
	43: 0,
	44: 0,
	45: 0,
	46: 0,
	47: 0,
	48: 0,
	49: 0,
	50: 0,
}

var holes_nodes : Dictionary = {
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
	
func set_up_the_board(game_state) -> void:
	pass
