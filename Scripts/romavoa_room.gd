extends VBoxContainer

@onready var my_plr_lbl = $my_player_panel/my_plr_lbl
@onready var opp_plr_lbl = $opp_player_panel/opp_plr_lbl
@onready var message_lbl = $Control/message_control/message_panel/message_lbl
@onready var player_choser = $Control/Control3/player_choser_container
@onready var host_choser = $Control/Control3/player_choser_container/host_choser
@onready var randomize_choser = $Control/Control3/player_choser_container/randomize_choser
@onready var client_choser = $Control/Control3/player_choser_container/client_choser
@onready var roll_btn = $Control/Control3/roll_btn
@onready var host_roll_lbl = $Control/dice_control/dice_container/host_roll_lbl
@onready var client_roll_lbl = $Control/dice_control/dice_container/client_roll_lbl
@onready var turn_lbl = $opp_player_panel/turn_panel/Label

var replay_agreement : Array = [false, false]
var plr_disconnected_index : int = 0
var opp_player_disconnected : bool = false
var game_paused : bool = false
var first_player : int = 0
var game_started : bool = false
var rolled_on_their_turn : bool = false

var dice_names_dictionary : Dictionary = {
	1: "star",
	2: "ring",
	3: "x",
	4: "arrow"
}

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
	"game_turn": 1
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

@onready var dice_nodes : Dictionary = {
	1: $Control/dice_control/dice_container/star_dice,
	2: $Control/dice_control/dice_container/ring_dice,
	3: $Control/dice_control/dice_container/x_dice,
	4: $Control/dice_control/dice_container/arrow_dice
}

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	reset_all_variables()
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
	first_player = 0
	game_started = false
	rolled_on_their_turn = false
	
	#NODE MANAGEMENT
	player_choser.hide()
	roll_btn.hide()
	
	#LABEL MANAGEMENT
	host_roll_lbl.text = ""
	client_roll_lbl.text = ""
	turn_lbl.text = "TURN 1"
	
	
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
	
	if Global.game_mode == 1:
		pass
		
	#SET UP PLAYERS NAMES
	my_plr_lbl.text = return_player_name_string(return_player_role_string())
	opp_plr_lbl.text = return_player_name_string(return_player_role_string(true))
	
	if multiplayer.is_server():
		player_choser.show()
		message_lbl.text = "Who makes the first move?"
		host_choser.text = return_player_name_string("host")
		client_choser.text = return_player_name_string("client")
	else:
		player_choser.hide()
		message_lbl.text = "Waiting for the host to select the first player..."
	
#FUNDAMENTAL RETURN FUNCTIONS

func return_is_it_your_turn_bool() -> bool:
	#odd is for first player. even for 2nd
	if multiplayer.is_server():#is host
		if first_player == 0: #host is first player
			if game_state["game_turn"] % 2 == 1:
				return true #if turn odd, YES
			else:
				return false #if turn even, NO
		else: #host is 2nd player
			if game_state["game_turn"] % 2 == 1:
				return false #if turn odd, NO
			else:
				return true #if turn even, YES
	else:
		if first_player == 0: #client is 2nd player
			if game_state["game_turn"] % 2 == 1:
				return false #if turn odd, NO
			else:
				return true #if turn even, YES
		else: #client is 1st player
			if game_state["game_turn"] % 2 == 1:
				return true #if turn odd, YES
			else:
				return false #if turn even, NO
	return true

func return_whose_turn_is_it_str() -> String:
	if first_player == 0: #host is first player
		if game_state["game_turn"] % 2 == 0: #odd,
			return "client"
		else:
			return "host"
	else:
		if game_state["game_turn"] % 2 == 0:
			return "host"
		else:
			return "client"

func return_player_role_string(opposite_operator = false) -> String: #FUNDAMENTAL RETURN FUNCTIONS
	if multiplayer.is_server():
		if opposite_operator:
			return "client"
		else:
			return "host"
	else:
		if opposite_operator:
			return "host"
		else:
			return "client"
		
func return_player_name_string(host_or_client : String) -> String: #FUNDAMENTAL RETURN FUNCTIONS
	if host_or_client == "host":
		return Global.players[0]
	else:
		return Global.players[1]
	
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


func _on_first_player_choser_pressed(selection_mode: int) -> void:
	#0 is host, 1 is randomize, 2 is client
	
	#CHECK IF DISCONNECTED FOR SOME REASON
	if opp_player_disconnected:
		return
			
	if selection_mode == 0:
		if Global.game_mode == 1:
			pass
			
		set_up_multiplayer_first_turn.rpc(0, true)
	elif selection_mode == 1:
		if Global.game_mode == 1:
			pass
			
		var randomize_player_choser = [0, 1]
		randomize_player_choser.shuffle()
			
		set_up_multiplayer_first_turn.rpc(randomize_player_choser[0], false)
	else:
		if Global.game_mode == 1:
			pass
			
		set_up_multiplayer_first_turn.rpc(1, true)

@rpc("any_peer", "call_local", "reliable")
func set_up_multiplayer_first_turn(whose_turn : int, was_manual : bool) -> void:
	player_choser.hide()
	first_player = whose_turn
	if was_manual:
		message_lbl.text = Global.players[whose_turn] + " was chosen as the first player manually!"
		await get_tree().create_timer(2.0).timeout
		game_paused = false
	else:
		message_lbl.text = Global.players[whose_turn] + " was chosen as the first player randomly!"
		await get_tree().create_timer(2.0).timeout
		game_paused = false
	message_lbl.text = "It's " + Global.players[whose_turn] + "'s turn!"
	if return_is_it_your_turn_bool():
		roll_btn.show()
	
	game_started = true


func _on_roll_btn_pressed() -> void:
	if not return_is_it_your_turn_bool():
		return
		
	if game_paused == true:
		return
		
	if opp_player_disconnected:
		return
		
	roll_dice.rpc(return_roll_array(), return_whose_turn_is_it_str())
	roll_btn.hide()

func return_roll_array() -> Array:
	var placeholder_array = [0, 0, 0, 0]
	for i in range(4):
		placeholder_array[i] = randi_range(0, 1)
		
	return placeholder_array
	
func set_up_roll_dice_sprites(rolled_array : Array) -> void:
	var dice_name_dic 
	for i in range(4):
		if rolled_array[i] == 0:
			dice_nodes[i+1].icon = load("res://Graphics/romavoa_game/empty_dice.png")
		else:
			dice_nodes[i+1].icon = load("res://Graphics/romavoa_game/" + dice_names_dictionary[i+1] + "_dice.png")

func set_up_roll_dice_score(rolled_array : Array) -> int:
	var num_of_dice_up = 0
	for i in range(4):
		if rolled_array[i] == 1:
			num_of_dice_up += 1
			
	if num_of_dice_up == 4:
		return 5
	elif num_of_dice_up == 3:
		return 3
	elif num_of_dice_up == 2:
		return 2
	elif num_of_dice_up == 1:
		if rolled_array[0] == 1: #STAR
			return 4
		elif rolled_array[1] == 1:#RING
			return 6
		elif rolled_array[2] == 1:#X ----- MISSING THE CHOOSE MECHANIC OF 1 OR 14
			return 14
		else: #ARROW
			return 15
	else:
		return 10
	
@rpc("any_peer", "call_local", "reliable")
func roll_dice(rolled_array : Array, player_who_rolled : String) -> void:
	game_paused = true
	set_up_roll_dice_sprites(rolled_array)
	
	var score_rolled : int = set_up_roll_dice_score(rolled_array)
	if player_who_rolled == "host":
		host_roll_lbl.text = str(score_rolled)
	else:
		client_roll_lbl.text = str(score_rolled)
	
	message_lbl.text = return_player_name_string(return_whose_turn_is_it_str()) + " rolled a " + str(score_rolled) + "!"
	await get_tree().create_timer(2.0).timeout
	
	if return_is_it_your_turn_bool():
		rolled_on_their_turn = true
	
	message_lbl.text = "It's " + return_player_name_string(return_whose_turn_is_it_str()) + "'s turn!"
	game_paused = false
