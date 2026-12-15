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
@onready var choser_1 = $Control/Control3/x_dice_choser/choser_1
@onready var choser_14 = $Control/Control3/x_dice_choser/choser_14
@onready var choser_forward = $Control/Control3/x_dice_choser/choser_forward
@onready var choser_backward = $Control/Control3/x_dice_choser/choser_backward
@onready var winning_plr_lbl = $opp_player_panel/CanvasLayer/winning_panel/Panel/winning_plr_lbl
@onready var entire_screen = $CanvasLayer/ColorRect
@onready var winning_panel = $opp_player_panel/CanvasLayer/winning_panel
@onready var pause_btn = $my_player_panel/pause_btn
@onready var pause_panel = $opp_player_panel/CanvasLayer/pause_panel
@onready var quit_game_btn = $opp_player_panel/CanvasLayer/winning_panel/HBoxContainer/quit_game_btn
@onready var play_again_btn = $opp_player_panel/CanvasLayer/winning_panel/HBoxContainer/play_again_btn
@onready var disconnected_lbl = $opp_player_panel/disconnected_lbl

const modulate_color_host_label = "e8dc0e"
const modulate_color_client_label = "00f3fd"
const entire_screen_fade_out = 0.25

var replay_agreement : Array = [false, false]
var is_pausing_game = false
var plr_disconnected_index : int = 0
var opp_player_disconnected : bool = false
var game_paused : bool = false
var first_player : int = 0
var game_started : bool = false
var rolled_on_their_turn : bool = false
var rolled_dice : int = 0
var forward_or_backward_choser_hole : int = 0
var host_returned_pieces : int = 0
var client_returned_pieces : int = 0
var going_to_replay = false

	
var host_hole_movement_path : Array = [
	50, 42, 43, 44, 45, 46, 24, 25, 26, 27, 28, 29, 30,
	31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 6, 7, 8,
	9, 10, 11, 12, 13, 14, 
	#THE ZONE (starts at index 33)
	15, 16, 17, 18, 19, 20, 21, 22,
	23, 24, 46, 45, 44, 43, 42, 50
]

var client_hole_movement_path : Array = [ #48 is final index -> 49 length
	47, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15,
	16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29,
	30, 31, 32, 
	#THE ZONE (starts at index 33)
	33, 34, 35, 36, 37, 38, 39, 40, 41, 6, 5, 4, 3, 2,
	1, 47
]

var dice_names_dictionary : Dictionary = {
	1: "star",
	2: "ring",
	3: "x",
	4: "arrow"
}

var game_state : Dictionary = { #true is moving forwards, false is returning
	1: [0, ["none", "none"], [true, true]],
	2: [0, ["none", "none"], [true, true]],
	3: [0, ["none", "none"], [true, true]],
	4: [0, ["none", "none"], [true, true]],
	5: [0, ["none", "none"], [true, true]],
	6: [0, ["none", "none"], [true, true]],
	7: [0, ["none", "none"], [true, true]],
	8: [0, ["none", "none"], [true, true]],
	9: [0, ["none", "none"], [true, true]],
	10: [0, ["none", "none"], [true, true]],
	11: [0, ["none", "none"], [true, true]],
	12: [0, ["none", "none"], [true, true]],
	13: [0, ["none", "none"], [true, true]],
	14: [0, ["none", "none"], [true, true]],
	15: [0, ["none", "none"], [true, true]],
	16: [0, ["none", "none"], [true, true]],
	17: [0, ["none", "none"], [true, true]],
	18: [0, ["none", "none"], [true, true]],
	19: [0, ["none", "none"], [true, true]],
	20: [0, ["none", "none"], [true, true]],
	21: [0, ["none", "none"], [true, true]],
	22: [0, ["none", "none"], [true, true]],
	23: [0, ["none", "none"], [true, true]],
	24: [0, ["none", "none"], [true, true]],
	25: [0, ["none", "none"], [true, true]],
	26: [0, ["none", "none"], [true, true]],
	27: [0, ["none", "none"], [true, true]],
	28: [0, ["none", "none"], [true, true]],
	29: [0, ["none", "none"], [true, true]],
	30: [0, ["none", "none"], [true, true]],
	31: [0, ["none", "none"], [true, true]],
	32: [0, ["none", "none"], [true, true]],
	33: [0, ["none", "none"], [true, true]],
	34: [0, ["none", "none"], [true, true]],
	35: [0, ["none", "none"], [true, true]],
	36: [0, ["none", "none"], [true, true]],
	37: [0, ["none", "none"], [true, true]],
	38: [0, ["none", "none"], [true, true]],
	39: [0, ["none", "none"], [true, true]],
	40: [0, ["none", "none"], [true, true]],
	41: [0, ["none", "none"], [true, true]],
	42: [0, ["none", "none"], [true, true]],
	43: [0, ["none", "none"], [true, true]],
	44: [0, ["none", "none"], [true, true]],
	45: [0, ["none", "none"], [true, true]], 
	46: [0, ["none", "none"], [true, true]], 
	47: [1, ["client", "none"], [true, true]], #client 1st spawn
	48: [1, ["client", "none"], [true, true]], #client 2nd spawn
	49: [1, ["host", "none"], [true, true]], #host 1st spawn
	50: [1, ["host", "none"], [true, true]], #host 2nd spawn
	51: [0, ["none", "none"], [true, true]], #client leftover 
	52: [0, ["none", "none"], [true, true]], #client leftover 2
	53: [0, ["none", "none"], [true, true]], #host leftover 
	54: [0, ["none", "none"], [true, true]], #host left over 2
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
	is_pausing_game = false
	forward_or_backward_choser_hole = 0
	replay_agreement = [false, false]
	opp_player_disconnected = false
	plr_disconnected_index = 0
	game_paused = false
	first_player = 0
	game_started = false
	rolled_on_their_turn = false
	rolled_dice = 0
	host_returned_pieces = 0
	client_returned_pieces = 0
	going_to_replay = false
	
	#NODE MANAGEMENT
	player_choser.hide()
	roll_btn.hide()
	choser_1.hide()
	choser_14.hide()
	choser_backward.hide()
	choser_forward.hide()
	winning_panel.hide()
	entire_screen.hide()
	pause_panel.hide()
	quit_game_btn.show()
	play_again_btn.show()
	disconnected_lbl.show()
	entire_screen.modulate.a = entire_screen_fade_out
	pause_btn.icon = load("res://Graphics/general_icons/pause_icon.png")
	
	#LABEL MANAGEMENT
	disconnected_lbl.text = ""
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
	
	for i in range(1,51):
		holes_nodes[i].pressed.connect(pressed_hole_in_board.bind(i))
		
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
		
func return_player_name_string(host_or_client : String, opposite : bool = false) -> String: #FUNDAMENTAL RETURN FUNCTIONS
	if host_or_client == "host":
		if opposite:
			return Global.players[1]
		else:
			return Global.players[0]
	else:
		if opposite:
			return Global.players[0]
		else:
			return Global.players[1]
	
func set_up_the_board(state : Dictionary) -> void:
	for i in range(1,55):
		if i <= 46:
			if state[i][0] == 0:
				holes_nodes[i].icon = load("res://Graphics/romavoa_game/emtpy_hole.png")
			elif state[i][0] == 1:
				holes_nodes[i].icon = load("res://Graphics/romavoa_game/" + state[i][1][0] + "_piece.png")
			else:
				holes_nodes[i].icon = load("res://Graphics/romavoa_game/" + state[i][1][0] + "_piece_2.png")
		else:
			if state[i][0] == 0:
				holes_nodes[i].icon = load("res://Graphics/romavoa_game/no_hole.png")
			else:
				holes_nodes[i].icon = load("res://Graphics/romavoa_game/" + state[i][1][0] + "_piece.png")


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
		
	var my_roll_array = return_roll_array()
	var my_roll_score = set_up_roll_dice_score(my_roll_array)
	
	#GOT THE X.
	#THERE ARE MANY SCENARIOS: ONE,
	var dictionary_legal_14_or_1 : Dictionary = {
		14: [false, false],
		1: [false, false],
	}
	
	if Global.is_debugging:
		my_roll_score = 14
		my_roll_array = [0, 0, 1, 0]
		
	if my_roll_score == 14:
		var amount_of_pieces : Array = count_num_of_pieces()
		if amount_of_pieces[0] == 2: #TWO PIECES ON BOARD
			if amount_of_pieces[1].size() == 1: #TWO PIECES ON THE SAME HOLE
				#BUG
				if is_move_legal(amount_of_pieces[1][0], 14, return_whose_turn_is_it_str(), 0)[0]:
					dictionary_legal_14_or_1[14][0] = true
					print("legal1")
				if is_move_legal(amount_of_pieces[1][0], 14, return_whose_turn_is_it_str(), 1)[0]:
					dictionary_legal_14_or_1[14][1] = true
					print("legal2")
				if is_move_legal(amount_of_pieces[1][0], 1, return_whose_turn_is_it_str(), 0)[0]:
					dictionary_legal_14_or_1[1][0] = true
					print("legal3")
				if is_move_legal(amount_of_pieces[1][0], 1, return_whose_turn_is_it_str(), 1)[0]:
					dictionary_legal_14_or_1[1][1] = true
					print("legal4")
			else: #TWO PIECES ON DIFFERENT HOLES
				if is_move_legal(amount_of_pieces[1][0], 14, return_whose_turn_is_it_str(), 0)[0]:
					dictionary_legal_14_or_1[14][0] = true
				if is_move_legal(amount_of_pieces[1][1], 14, return_whose_turn_is_it_str(), 0)[0]:
					dictionary_legal_14_or_1[14][1] = true
				if is_move_legal(amount_of_pieces[1][0], 1, return_whose_turn_is_it_str(), 0)[0]:
					dictionary_legal_14_or_1[1][0] = true
				if is_move_legal(amount_of_pieces[1][1], 1, return_whose_turn_is_it_str(), 0)[0]:
					dictionary_legal_14_or_1[1][1] = true
		elif amount_of_pieces[0] == 1: #ONLY ONE PIECE
				if is_move_legal(amount_of_pieces[1][0], 14, return_whose_turn_is_it_str(), 0)[0]:
					dictionary_legal_14_or_1[14][0] = true
				if is_move_legal(amount_of_pieces[1][0], 1, return_whose_turn_is_it_str(), 0)[0]:
					dictionary_legal_14_or_1[1][0] = true
		else:
			pass
	
		if dictionary_legal_14_or_1[14] == [false, false] and dictionary_legal_14_or_1[1] == [false, false]: #no legal move
			pass
			#SKIP INVALID TURN, BUT I DONT HAVE INVALID TURN YET
		elif dictionary_legal_14_or_1[14].has(true) and dictionary_legal_14_or_1[1].has(true): #both 14 and 1 are possible
			choser_1.show()
			choser_14.show()
			roll_btn.hide()
			message_lbl.text = "Choose whether to roll a 14 or a 1."
			set_up_roll_dice_sprites(my_roll_array)
			return
		elif dictionary_legal_14_or_1[14].has(true) and not dictionary_legal_14_or_1[1].has(true): #only 14 is possible
			roll_btn.hide()
			roll_dice.rpc(my_roll_array, return_whose_turn_is_it_str(), true, 14)
			return
		elif not dictionary_legal_14_or_1[14].has(true) and dictionary_legal_14_or_1[1].has(true): #only 1 is possible
			roll_btn.hide()
			roll_dice.rpc(my_roll_array, return_whose_turn_is_it_str(), true, 1)
			return
	
	roll_dice.rpc(my_roll_array, return_whose_turn_is_it_str())
	roll_btn.hide()

func count_num_of_pieces() -> Array:
	var amount_of_pieces : int = 0
	var pieces_array : Array = [0, []] #amount, index of first, index of second
	for i in range(1, 51):
		if game_state[i][1][0] == return_whose_turn_is_it_str():
			amount_of_pieces += game_state[i][0]
			pieces_array[1].append(i)
			
	pieces_array[0] = amount_of_pieces
			
	return pieces_array
			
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
func roll_dice(rolled_array : Array, player_who_rolled : String, scored_14_or_1 : bool = false, scored_14_or_1_value : int = 0) -> void:
	game_paused = true
	var my_rolled_array = rolled_array
		
	set_up_roll_dice_sprites(my_rolled_array)
	
	var score_rolled : int = set_up_roll_dice_score(my_rolled_array)
	
	if scored_14_or_1:
		score_rolled = scored_14_or_1_value
	
	if player_who_rolled == "host":
		host_roll_lbl.text = str(score_rolled)
	else:
		client_roll_lbl.text = str(score_rolled)
	rolled_dice = score_rolled
	
	message_lbl.text = return_player_name_string(return_whose_turn_is_it_str()) + " rolled a " + str(score_rolled) + "!"
	await get_tree().create_timer(2.0).timeout
		
	#CHECK IF THERE ISSS A LEGAL MOVE AVAILABLE WITH YOUR ROLL!
	var array_legal_pieces : Array = [false, false]
	var amount_of_pieces : Array = count_num_of_pieces()
	if amount_of_pieces[0] == 2: #TWO PIECES ON BOARD
		if amount_of_pieces[1].size() == 1: #TWO PIECES ON THE SAME HOLE
			if is_move_legal(amount_of_pieces[1][0], score_rolled, return_whose_turn_is_it_str(), 0)[0]:
				array_legal_pieces[0] = true
			if is_move_legal(amount_of_pieces[1][0], score_rolled, return_whose_turn_is_it_str(), 1)[0]:
				array_legal_pieces[1] = true
		else: #TWO PIECES ON DIFFERENT HOLES
			if is_move_legal(amount_of_pieces[1][0], score_rolled, return_whose_turn_is_it_str(), 0)[0]:
				array_legal_pieces[0] = true
			if is_move_legal(amount_of_pieces[1][1], score_rolled, return_whose_turn_is_it_str(), 0)[0]:
				array_legal_pieces[1] = true
	elif amount_of_pieces[0] == 1: #ONLY ONE PIECE
			if is_move_legal(amount_of_pieces[1][0], score_rolled, return_whose_turn_is_it_str(), 0)[0]:
				array_legal_pieces[0] = true
	else:
		pass
		
	if array_legal_pieces == [false, false]: #NO LEGAL MOOOOOVES
		message_lbl.text = return_player_name_string(return_whose_turn_is_it_str()) + " has no legal moves."
		await get_tree().create_timer(2.0).timeout
		go_to_next_turn()
		return
	
	if return_is_it_your_turn_bool():
		rolled_on_their_turn = true
	
	message_lbl.text = "It's " + return_player_name_string(return_whose_turn_is_it_str()) + "'s turn!"
	game_paused = false

func pressed_hole_in_board(hole_pressed : int, first_or_second_piece : int = 0) -> void:
	if not return_is_it_your_turn_bool():
		return
		
	if game_paused == true:
		return
		
	if opp_player_disconnected:
		return
		
	if not rolled_on_their_turn:
		return
		
	if game_state[hole_pressed][0] == 0:
		return
		
	if game_state[hole_pressed][1][0] != return_whose_turn_is_it_str():
		return
		
	#ACTION
	if game_state[hole_pressed][0] == 2 and (game_state[hole_pressed][2][0] != game_state[hole_pressed][2][1]): #if press opposite direction
		choser_forward.show()
		choser_backward.show()
		message_lbl.text = "Choose whether to move a piece forward or backward."
		forward_or_backward_choser_hole = hole_pressed
		return
		
	#CHECK IF LEGAL!
	var is_my_move_legal_array = is_move_legal(hole_pressed, rolled_dice, return_whose_turn_is_it_str(), first_or_second_piece)
	if not is_my_move_legal_array[0]:
		illegal_move_message(return_whose_turn_is_it_str(), is_my_move_legal_array[1], hole_pressed, rolled_dice)
		return
		
	var target_hole_array = return_target_hole(return_whose_turn_is_it_str(), hole_pressed, rolled_dice, first_or_second_piece)
	perform_move.rpc(return_whose_turn_is_it_str(), hole_pressed, target_hole_array, rolled_dice, first_or_second_piece)

func illegal_move_message(player_who_moved : String, illegal_message : int, hole_selected : int, amount_of_moves : int) -> void:
	game_paused = true
	
	if illegal_message == 0: #piece did not leave first 5 places
		message_lbl.text = "Before entering the board, the other piece needs to exit the first five holes."
	elif illegal_message == 1: #piece goes off bounds
		message_lbl.text = "You cannot move this piece with a roll of %d!" % amount_of_moves
	else: #rolled a num other than 3,2,1 at a later stage
		message_lbl.text = "You must roll a 3, 2, or 1 to move a piece on the last side of the board."
		
	await get_tree().create_timer(2.0).timeout
	
	message_lbl.text = "It's " + return_player_name_string(return_whose_turn_is_it_str()) + "'s turn!"
	game_paused = false
	
func return_player_path_array(player_who_moved : String) -> Array:
	if player_who_moved == "host":
		return host_hole_movement_path
	else:
		return client_hole_movement_path
		
func return_target_hole(player_who_moved : String, hole_pressed : int, num_of_moves : int, first_or_second_piece : int) -> Array:
	var hole_selected : int = hole_pressed
	var hole_pressed_direction : bool = game_state[hole_pressed][2][first_or_second_piece]
	var hole_path_index : int
	var target_hole_array : Array = [0, true]  #the target hole, and the direction
	var player_movement_path = return_player_path_array(player_who_moved)
	
	if player_who_moved == "host":
		if hole_selected == 49:
			hole_selected = 50
	else:
		if hole_selected == 48:
			hole_selected = 47
	
	if hole_pressed_direction == true: #if it goes offbounds, it is checked beforehand
		for i in range(len(player_movement_path)):
			if player_movement_path[i] == hole_selected:
				hole_path_index = i
				break
				
		if hole_path_index + num_of_moves >= 33: 
			target_hole_array[1] = false
		target_hole_array[0] = player_movement_path[hole_path_index + num_of_moves]
		
	else: #it is returning
		for i in range(len(player_movement_path)):
			if player_movement_path[len(player_movement_path) - 1 - i] == hole_selected:
				hole_path_index = len(player_movement_path) - 1 - i
				break
		
		target_hole_array[1] = false
		target_hole_array[0] = player_movement_path[hole_path_index + num_of_moves]
		
		if target_hole_array[0] == player_movement_path[48]: #RETURN THE PIECE IF REACHED THE END
			
			if player_who_moved == "host":
				target_hole_array[0] = 53 if host_returned_pieces == 0 else 54
				increment_player_removed_pieces_counter.rpc("host")
			else:
				target_hole_array[0] = 51 if client_returned_pieces == 0 else 52
				increment_player_removed_pieces_counter.rpc("client")
			
		

	return target_hole_array
	
@rpc("any_peer", "call_local", "reliable")
func increment_player_removed_pieces_counter(player_who_removed : String) -> void:
	if player_who_removed == "host":
		host_returned_pieces += 1
	else:
		client_returned_pieces += 1

func return_did_the_player_capture(hole_pressed, hole_target) -> Array:
	if (game_state[hole_pressed][1][0] != game_state[hole_target][1][0]) and game_state[hole_target][1][0] != "none":
		return [true, game_state[hole_target][0]]
	else:
		return [false, 0]
	
@rpc("any_peer", "call_local", "reliable")
func perform_move(player_who_moved : String, hole_pressed : int, target_hole_array : Array, amount_of_moves : int, first_or_second_piece : int) -> void:
	game_paused = true
	var did_you_capture_arr = return_did_the_player_capture(hole_pressed, target_hole_array[0])
	await update_game_state(target_hole_array, player_who_moved, hole_pressed, first_or_second_piece)
	
	set_up_the_board(game_state)
	
	#CHECK IF REMOVED A PIECE 
	if removed_a_piece(player_who_moved, target_hole_array[0]):
		message_lbl.text = return_player_name_string(return_whose_turn_is_it_str()) + " removed a piece from the board!"
	elif did_you_capture_arr[0]:
		message_lbl.text = return_player_name_string(return_whose_turn_is_it_str()) + " pushed back " + return_num_to_word(did_you_capture_arr[1]) + " from " + return_player_name_string(return_whose_turn_is_it_str(), true) + "!"
	else:
		message_lbl.text = return_player_name_string(return_whose_turn_is_it_str()) + " moved " + str(amount_of_moves) + " " + return_holes_plural(amount_of_moves) + " forward."
	
	await get_tree().create_timer(2.0).timeout
	if host_returned_pieces == 2 or client_returned_pieces == 2:
		message_lbl.text = return_player_name_string(return_whose_turn_is_it_str()) + " has removed all their pieces from the board!"
		await get_tree().create_timer(2.0).timeout
		if host_returned_pieces == 2:
			end_the_game_and_end_screen(0)
		if client_returned_pieces == 2:
			end_the_game_and_end_screen(1)
		return
	
	#CHECK IF A PLAYER WON!!
	
	go_to_next_turn()
	
func return_num_to_word(num : int) -> String:
	if num == 1:
		return "one piece"
	else:
		return "two pieces"
	
func end_the_game_and_end_screen(plr_who_won : int):
	entire_screen.hide()
	#pause_panel.hide()
	#pause_btn.hide()
	winning_panel.show()
	entire_screen.show()
	entire_screen.modulate.a = entire_screen_fade_out
	
	if plr_who_won == 0:
		winning_plr_lbl.text = return_player_name_string("host").to_upper() + " WINS!"
		winning_plr_lbl.add_theme_color_override("font_color", Color(modulate_color_host_label))
	elif plr_who_won == 1:
		if Global.game_mode == 1:
			winning_plr_lbl.text = "THE BOT WINS!"
		else:
			winning_plr_lbl.text = return_player_name_string("client").to_upper() + " WINS!"
		winning_plr_lbl.add_theme_color_override("font_color", Color(modulate_color_client_label))
	else:
		winning_plr_lbl.text = "DRAW"
		winning_plr_lbl.add_theme_color_override("font_color", Color("ffffff"))
		
func removed_a_piece(player_who_moved, target_hole) -> bool:
	if player_who_moved == "host" and (target_hole == 53 or target_hole == 54):
		return true
		
	if player_who_moved == "client" and (target_hole == 51 or target_hole == 52):
		return true
	
	return false
	
func return_holes_plural(num) -> String:
	if num == 1:
		return "hole"
	else:
		return "holes"
	 
func go_to_next_turn():
	game_state["game_turn"] += 1
	turn_lbl.text = "TURN " + str(game_state["game_turn"])
	
	#reset roll counters
	host_roll_lbl.text = ""
	client_roll_lbl.text = ""
	
	message_lbl.text = "It's " + return_player_name_string(return_whose_turn_is_it_str()) + "'s turn!"

	rolled_on_their_turn = false
	if return_is_it_your_turn_bool():
		roll_btn.show()
		
	game_paused = false

func return_opp_0_or_1(num) -> int:
	if num == 0:
		return 1
	else:
		return 0
		
#this
func update_game_state(target_hole_array : Array, player_who_moved : String, hole_pressed : int, first_or_second_piece : int):
	var new_direction_of_target_hole = target_hole_array[1]
	var new_target_hole = target_hole_array[0]
	var other_piece_direction = game_state[hole_pressed][2][return_opp_0_or_1(first_or_second_piece)]
	var hole_pressed_ownership = game_state[hole_pressed][1][0]
	
	if game_state[new_target_hole][0] == 1: #if there was already a piece there
		other_piece_direction = game_state[new_target_hole][2][0]
	
	#the previous hole is now empty
	game_state[hole_pressed][0] -= 1
	if game_state[hole_pressed][0] == 0:
		game_state[hole_pressed][1] = ["none", "none"]
		game_state[hole_pressed][2] = [true, true]
	else:
		game_state[hole_pressed][1] = [player_who_moved, "none"]
		game_state[hole_pressed][2] = [other_piece_direction, true]
		
	#CAPTUUUUUUUUUUUUUUREEEEEEEEEEE
	if (hole_pressed_ownership != game_state[new_target_hole][1][0]) and game_state[new_target_hole][1][0] != "none":
		#move the pieces out
		if game_state[new_target_hole][0] == 2: #if there's two
			if player_who_moved == "host":
				game_state[47] = [1, ["client", "none"], [true, true]]
				game_state[48] = [1, ["client", "none"], [true, true]]
			else:
				game_state[49] = [1, ["host", "none"], [true, true]]
				game_state[50] = [1, ["host", "none"], [true, true]]
		else: #if not
			if player_who_moved == "host":
				if game_state[47][0] == 1:
					game_state[48] = [1, ["client", "none"], [true, true]]
				else:
					game_state[47] = [1, ["client", "none"], [true, true]]
			else:
				if game_state[50][0] == 1:
					game_state[49] = [1, ["host", "none"], [true, true]]
				else:
					game_state[50] = [1, ["host", "none"], [true, true]]
		
		game_state[new_target_hole] = [1, [player_who_moved, "none"], [new_direction_of_target_hole, true]]
		return
	
	game_state[new_target_hole][0] += 1
	if game_state[new_target_hole][0] == 1:
		game_state[new_target_hole][1] = [player_who_moved, "none"]
		game_state[new_target_hole][2] = [new_direction_of_target_hole, true]
	else:
		game_state[new_target_hole][1] = [player_who_moved, player_who_moved]
		game_state[new_target_hole][2] = [other_piece_direction, new_direction_of_target_hole]
		
	prints("TARGET HOLE ARRAYYYYY", target_hole_array, game_state[new_target_hole])
	
func is_move_legal(hole_pressed : int, number_of_moves : int, player_who_rolled : String, first_or_second_piece : int) -> Array:
	#0 -either the player moves second piece before the first one left.
	#1 -either the piece goes offbounds
	 
	#lets assume its legal lol
	var legal_array : Array = [true, 1]
	var player_movement_path = return_player_path_array(player_who_rolled)
	var hole_selected_direction = game_state[hole_pressed][2][first_or_second_piece]
	var hole_selected = hole_pressed
	var hole_path_index : int
	
	if player_who_rolled == "host":
		if hole_selected == 49:
			hole_selected = 50
	else:
		if hole_selected == 48:
			hole_selected = 47
			
	#zeroeth condition
	if hole_selected_direction == false and number_of_moves not in [3, 2, 1]:
		legal_array = [false, 2]
			
			
	#first condition
	if hole_selected_direction == true: #if it goes offbounds, it is checked beforehand
		for i in range(len(player_movement_path)):
			if player_movement_path[i] == hole_selected:
				hole_path_index = i
				break
			
		if hole_path_index + number_of_moves <= len(player_movement_path) - 1: #does not go off bounds
			pass
		else:
			legal_array[0] = false
		
	else: #it is returning
		for i in range(len(player_movement_path)):
			if player_movement_path[len(player_movement_path) - 1 - i] == hole_selected:
				hole_path_index = i + 1
				break
				
		if hole_path_index - number_of_moves >= 0: #does not go off bounds
			pass
		else:
			legal_array[0] = false
			
	#second condition
	var no_of_pieces_at_the_start_host : int
	var no_of_pieces_at_the_start_client : int
	no_of_pieces_at_the_start_host = game_state[49][0] + game_state[50][0]
	no_of_pieces_at_the_start_client = game_state[47][0] + game_state[48][0]
	
	#if the player is the host, if the selected hole is 50 (no matter 50 or 49), if the host leftsover are empty (that means both pieces on scene), if the num of pieces
	#at the start is less than 2, that means at least one piece is out on board
	if player_who_rolled == "host" and hole_selected == 50 and game_state[53][0] == 0 and game_state[54][0] == 0 and no_of_pieces_at_the_start_host < 2:
		var other_piece_left_the_branch : bool = false
		var other_piece_location : int
		for i in range(6, 49):
			if game_state[player_movement_path[i]][1][0] == "host":
				other_piece_location = player_movement_path[i]
				break
				
		#okay the conditions are the following:
		#1- the other_piece_location IS NOT the starting position
		#2- if the other_piece_location is within the five holes, ITS DIRECTION MUST NOT BE FALSE
		if other_piece_location == hole_selected:
			pass
		else:
			if other_piece_location in [42, 43, 44, 45, 46]:
				if game_state[other_piece_location][2][0] == true:
					legal_array = [false, 0]
				else:
					pass
			else:
				pass
			
	if player_who_rolled == "client" and hole_selected == 47 and game_state[51][0] == 0 and game_state[52][0] == 0 and no_of_pieces_at_the_start_client < 2:
		var other_piece_left_the_branch : bool = false
		var other_piece_location : int
		
		for i in range(6, 49):
			if game_state[player_movement_path[i]][1][0] == "client":
				other_piece_location = player_movement_path[i]
				break
				
		if other_piece_location == hole_selected:
			pass
		else:
			if other_piece_location in [1, 2, 3, 4, 5]:
				if game_state[other_piece_location][2][0] == true:
					legal_array = [false, 0]
				else:
					pass
			else:
				pass

	return legal_array


func _on_choser_14_or_1_pressed(roll_chosen: int) -> void:
	choser_1.hide()
	choser_14.hide()
	roll_dice.rpc([0, 0, 1, 0], return_whose_turn_is_it_str(), true, roll_chosen)


func _on_choser_forward_or_backward_pressed(direction_chosen_int: int) -> void:
	var first_or_second_piece
	var hole_pressed = forward_or_backward_choser_hole
	var direction_chosen_bool
	
	#0 IS FORWARD. 1 IS BACKWARD
	
	#DEFINE THE INDEX
	if direction_chosen_int == 0:
		direction_chosen_bool = true
	else:
		direction_chosen_bool = false
		
	if game_state[hole_pressed][2][0] == true: #the first is true
		if direction_chosen_bool == true: #the 
			first_or_second_piece = 0
		else:
			first_or_second_piece = 1
	else: #0 is false
		if direction_chosen_bool == true:
			first_or_second_piece = 1
		else:
			first_or_second_piece = 0
	
		
	#CHECK IF LEGAL!
	var is_my_move_legal_array = is_move_legal(hole_pressed, rolled_dice, return_whose_turn_is_it_str(), first_or_second_piece)
	if not is_my_move_legal_array[0]:
		illegal_move_message(return_whose_turn_is_it_str(), is_my_move_legal_array[1], hole_pressed, rolled_dice)
		return
		
	var target_hole_array = return_target_hole(return_whose_turn_is_it_str(), hole_pressed, rolled_dice, first_or_second_piece)
	choser_backward.hide()
	choser_forward.hide()
	perform_move.rpc(return_whose_turn_is_it_str(), hole_pressed, target_hole_array, rolled_dice, first_or_second_piece)


func _on_pause_btn_pressed() -> void:
	if is_pausing_game:
		entire_screen.hide()
		pause_panel.hide()
		is_pausing_game = false
		pause_btn.icon = load("res://Graphics/general_icons/pause_icon.png")
		return
	
	is_pausing_game = true
	entire_screen.show()
	entire_screen.modulate.a = entire_screen_fade_out
	pause_panel.show()
	pause_btn.icon = load("res://Graphics/general_icons/resume_icon.png")


func _on_pause_quit_game_btn_pressed() -> void:
	if Global.game_mode == 1:
		if game_paused == true:
			if game_started == false:
				pause_quit_game_btn_function()
				return
			else:
				return
				
		pause_quit_game_btn_function()
		return
		
		
	if game_paused == true:
		if game_started == false and opp_player_disconnected:
			pause_quit_game_btn_function()
			return
		else:	
			return
		
	pause_quit_game_btn_function()

func pause_quit_game_btn_function():
	reset_all_variables()
	
	if Global.game_mode == 0:
		announce_disconnected_player.rpc()
		multiplayer.multiplayer_peer.close()
		multiplayer.multiplayer_peer = null
	get_tree().change_scene_to_file("res://Scenes/game_selector.tscn")

@rpc("any_peer", "call_remote", "reliable")
func announce_disconnected_player():
	opp_player_disconnected = true

func _on_resign_btn_pressed() -> void:
	if opp_player_disconnected: #obv if the opp player disconnected, you can't possibly resign
		return
		
	if game_paused == true:
		return
		
	is_pausing_game = false
	game_paused = true
	entire_screen.hide()
	pause_panel.hide()
	pause_btn.icon = load("res://Graphics/general_icons/pause_icon.png")
	
	if Global.game_mode == 1:
		#resign_signal_bot()
		return
		
	if multiplayer.is_server():
		resign_signal.rpc(0)
	else:
		resign_signal.rpc(1)
		
@rpc("any_peer", "call_local", "reliable")
func resign_signal(player_resign):
	game_paused = true
	message_lbl.text = Global.players[player_resign] + " wants to resign!"
	await get_tree().create_timer(2.0).timeout
	message_lbl.text = Global.players[opp_plr(player_resign)] + " wins the game!"
	await get_tree().create_timer(2.0).timeout
	end_the_game_and_end_screen(opp_plr(player_resign))

func opp_plr(num) -> int:
	if num == 0:
		return 1
	else:
		return 0


func _on_quit_game_btn_pressed() -> void:
	do_quit_game_btn()

func do_quit_game_btn():
	reset_all_variables()
	
	if Global.game_mode == 0:
		announce_disconnected_player.rpc()
		multiplayer.multiplayer_peer.close()
		multiplayer.multiplayer_peer = null
	get_tree().change_scene_to_file("res://Scenes/game_selector.tscn")

func is_the_host() -> int:
	if multiplayer.is_server():
		return 0
	else:
		return 1
		
func _on_play_again_btn_pressed() -> void:
	if opp_player_disconnected and replay_agreement[is_the_host()] == false:
		return
	
	#IF BOTH PLAYERS WANT TO PLAY AGAIN, THIS BUTTON SERVES NO PURPOSE
	if replay_agreement == [true, true]:
		return
		
	if Global.game_mode == 1:
		quit_game_btn.hide()
		replay_agreement = [true, true]
		play_again_btn.text = "STARTING NEW MATCH..."
		await get_tree().create_timer(2.0).timeout
		going_to_replay = true
		reset_all_variables()
		set_up()
		return
		
	
	quit_game_btn.hide()
	if replay_agreement[is_the_host()] == false:
		replay_agreement[is_the_host()] = true
		play_again_btn.text = "CANCEL REQUEST"
		send_replay_request.rpc(is_the_host(), true)
		disconnected_lbl.show()
		disconnected_lbl.text = "Waiting for " + Global.players[opp_plr(is_the_host())] + "..."
		quit_game_btn.hide()
	else:
		quit_game_btn.show()
		
		#IF DISCONNECTED, THEN DO NOT HIDE THE LABEL
		if not opp_player_disconnected:
			disconnected_lbl.hide()
			disconnected_lbl.text = ""
			
		play_again_btn.text = "PLAY AGAIN"
		replay_agreement[is_the_host()] = false
		send_replay_request.rpc(is_the_host(), false)
		
@rpc("any_peer", "call_local", "reliable")
func before_new_match():
	play_again_btn.text = "STARTING NEW MATCH..."
	await get_tree().create_timer(2.0).timeout
	
	if opp_player_disconnected:
		play_again_btn.text = "PLAY AGAIN"
		quit_game_btn.show()
		disconnected_lbl.show()
		disconnected_lbl.text = Global.players[plr_disconnected_index] + " disconnected."
		replay_agreement = [false, false]
		return
		
	going_to_replay = true
	reset_all_variables()
	set_up()

@rpc("any_peer", "call_remote", "reliable")
func send_replay_request(player_requesting : int, play_again : bool):
	if play_again:
		
		replay_agreement[player_requesting] = true
		if replay_agreement == [true, true]:
			disconnected_lbl.text = Global.players[player_requesting] + " wants to play again."
			before_new_match.rpc()
			return
			
		disconnected_lbl.show()
		disconnected_lbl.text = Global.players[player_requesting] + " wants to play again."
	else:
		replay_agreement[player_requesting] = false
		disconnected_lbl.show()
		disconnected_lbl.text = Global.players[player_requesting] + " canceled their request."
