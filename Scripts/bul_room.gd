extends VBoxContainer

@onready var my_plr_lbl = $my_player_panel/HBoxContainer/my_plr_lbl
@onready var opp_plr_lbl = $opp_player_panel/HBoxContainer/opp_plr_lbl
@onready var message_lbl = $message_container/message_panel/message_label

#nodes
@onready var my_landing_score = $main_container/sticks_container/bottom_space/my_player_score
@onready var opp_landing_score = $main_container/sticks_container/top_space/opp_player_score
@onready var winning_panel = $message_container/CanvasLayer/winning_panel
@onready var winning_plr_lbl = $message_container/CanvasLayer/winning_panel/Panel/winning_plr_lbl
@onready var quit_game_btn = $message_container/CanvasLayer/winning_panel/HBoxContainer/quit_game_btn
@onready var play_again_btn = $message_container/CanvasLayer/winning_panel/HBoxContainer/play_again_btn
@onready var turn_lbl = $opp_player_panel/HBoxContainer/turn_panel/Label
@onready var disconnected_lbl = $Control/Label
@onready var entire_screen = $CanvasLayer/ColorRect
@onready var pause_panel = $message_container/CanvasLayer/pause_panel
@onready var pause_btn = $my_player_panel/HBoxContainer/pause_btn
@onready var resign_btn = $message_container/CanvasLayer/pause_panel/resign_btn
@onready var pause_quit_game_btn = $message_container/CanvasLayer/pause_panel/pause_quit_game_btn

var game_state : Dictionary = { #THE GAME STATE IS RELATIVE. [no, my_or_opp, direction] true -> enemy base.
	1: [6, "my", true, ["my", "my", "my", "my", "my", "my"]],
	2: [0, "none", true, []],
	3: [0, "none", true, []],
	4: [0, "none", true, []],
	5: [0, "none", true, []],
	6: [0, "none", true, []],
	7: [0, "none", true, []],
	8: [0, "none", true, []],
	9: [0, "none", true, []],
	10: [0, "none", true, []],
	11: [0, "none", true, []],
	12: [0, "none", true, []],
	13: [6, "opp", false, ["opp", "opp", "opp", "opp", "opp", "opp"]],
	"my_captured" : 0,
	"opp_captured" : 0,
	"game_turn" : 1
}

@onready var opp_captured_pieces : Dictionary = {
	1: $opp_player_panel/HBoxContainer/opp_captured_pieces/Button,
	2: $opp_player_panel/HBoxContainer/opp_captured_pieces/Button2,
	3: $opp_player_panel/HBoxContainer/opp_captured_pieces/Button3,
	4: $opp_player_panel/HBoxContainer/opp_captured_pieces/Button4,
	5: $opp_player_panel/HBoxContainer/opp_captured_pieces/Button5,
	6: $opp_player_panel/HBoxContainer/opp_captured_pieces/Button6
}

@onready var my_captured_pieces : Dictionary = {
	1: $my_player_panel/HBoxContainer/my_captured_pieces/Button,
	2: $my_player_panel/HBoxContainer/my_captured_pieces/Button2,
	3: $my_player_panel/HBoxContainer/my_captured_pieces/Button3,
	4: $my_player_panel/HBoxContainer/my_captured_pieces/Button4,
	5: $my_player_panel/HBoxContainer/my_captured_pieces/Button5,
	6: $my_player_panel/HBoxContainer/my_captured_pieces/Button6
}

@onready var row_nodes : Dictionary = { #THIS IS RELATIVE TOO
	1: $main_container/board_container/Row1,
	2: $main_container/board_container/Row2,
	3: $main_container/board_container/Row3,
	4: $main_container/board_container/Row4,
	5: $main_container/board_container/Row5,
	6: $main_container/board_container/Row6,
	7: $main_container/board_container/Row7,
	8: $main_container/board_container/Row8,
	9: $main_container/board_container/Row9,
	10: $main_container/board_container/Row10,
	11: $main_container/board_container/Row11,
	12: $main_container/board_container/Row12,
	13: $main_container/board_container/Row13
}

@onready var stick_nodes : Dictionary = {
	1: $main_container/sticks_container/VBoxContainer/HBoxContainer/stick_1,
	2: $main_container/sticks_container/VBoxContainer/HBoxContainer/stick_2,
	3: $main_container/sticks_container/VBoxContainer/HBoxContainer2/stick_3,
	4: $main_container/sticks_container/VBoxContainer/HBoxContainer2/stick_4,
}

@onready var skip_btn = $main_container/sticks_container/top_space/skip_debug_btn
@onready var debug_1_btn = $main_container/sticks_container/top_space/debug_1_btn
@onready var debug_2_btn = $main_container/sticks_container/top_space/debug_2_btn
@onready var debug_3_btn = $main_container/sticks_container/top_space/debug_3_btn
@onready var debug_4_btn = $main_container/sticks_container/top_space/debug_4_btn
@onready var debug_5_btn = $main_container/sticks_container/top_space/debug_5_btn

var entire_screen_fade_out = 0.25
var plr_disconnected_index : int = 0
var modulate_color_host_label = "e8dc0e"
var modulate_color_client_label = "00f3fd"
var opp_player_disconnected = false
var game_paused = false
var can_throw_the_sticks = false
var thrown_first_sticks = [false, false]
var thrown_first_sticks_amount = [0, 0]
var stick_amount_turn = 0
var no_legal_moves = [false, false] #host, client
var has_thrown_sticks_on_their_turn = false #the throw before moving
var is_host_first_player = false
var game_started = false
var host_modulate_color = "ffffc8"
var client_modulate_color = "c8ffff"
var capture_modulate_color = "ffc8c8"
var replay_agreement = [false, false]
var going_to_replay = false
var is_pausing_game = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	set_up()
	
	if Global.game_mode == 0:
		multiplayer.peer_disconnected.connect(_on_peer_disconnected)
		multiplayer.server_disconnected.connect(_on_server_disconnected)
		
		if Global.is_debugging:
			appear_skip_btn()
			
	if Global.is_debugging and Global.game_mode == 1:
		appear_skip_btn()
		debug_1_btn.show()
		debug_2_btn.show()
		debug_3_btn.show()
		debug_4_btn.show()
		debug_5_btn.show()

func appear_skip_btn():
	skip_btn.show()
	
func _on_peer_disconnected(id : int) -> void:
	replay_agreement[1] = false
	plr_disconnected_index = 1
	opp_player_disconnected = true

func _on_server_disconnected():
	replay_agreement[0] = false
	plr_disconnected_index = 0
	opp_player_disconnected = true
	
func set_up():
	game_paused = true
	
	entire_screen.hide()
	winning_panel.hide()
	
	set_up_the_board(game_state)
	
	if Global.game_mode == 1: #BOT MODE
		my_plr_lbl.text = Global.player_name
		opp_plr_lbl.text = "BOT"
		message_lbl.text = "Let's select the first player!"
		await get_tree().create_timer(2.0).timeout
		message_lbl.text = "Throw the sticks!"
		can_throw_the_sticks = true
		game_paused = false
		return
		
	#SET UP PLAYERS NAMES
	my_plr_lbl.text = return_my_or_opp_plr_string("my")
	opp_plr_lbl.text = return_my_or_opp_plr_string("opp")
	
	message_lbl.text = "Let's select the first player!"
	await get_tree().create_timer(2.0).timeout
	
	if Global.game_mode == 0:
		if multiplayer.is_server():
			message_lbl.text = "Throw the sticks!"
			can_throw_the_sticks = true
		else:
			message_lbl.text = "Waiting for " + client_or_host_player_name_str("host") + " to throw the sticks..."
		game_paused = false
		
func return_is_the_host_str() -> String:
	if multiplayer.is_server():
		return "host"
	else:
		return "client"
		
	return ""
		
func set_up_the_board(current_game_state): #everything dealing with game state is relative
	if Global.game_mode == 1:
		for i in range(1,14):
			if i == 1:
				row_nodes[i].get_node("CenterContainer/Sprite2D").texture = load("res://Graphics/bul_game/host_pieces_" + str(current_game_state[i][0]) + ".png")
				continue
			if i == 13:
				row_nodes[i].get_node("CenterContainer/Sprite2D").texture = load("res://Graphics/bul_game/client_pieces_" + str(current_game_state[i][0]) + ".png")
			else:
				if current_game_state[i][0] >= 1:
					if current_game_state[i][0] != 1:
						row_nodes[i].get_node("Button").text = str(current_game_state[i][0])
					else:
						row_nodes[i].get_node("Button").text = ""
					row_nodes[i].get_node("CenterContainer/Sprite2D").texture = load("res://Graphics/bul_game/" + return_white_or_black_mode_2(i) +"_row_1_" + return_my_or_opp_plr_host_or_client_str(current_game_state[i][1]) + ".png")
				else:
					row_nodes[i].get_node("Button").text = ""
					row_nodes[i].get_node("CenterContainer/Sprite2D").texture = load("res://Graphics/bul_game/" + return_white_or_black_mode_2(i) + "_row_0.png")

		for i in range(current_game_state["my_captured"]):
			my_captured_pieces[i + 1].icon = load("res://Graphics/bul_game/client_piece.png")
			
		if current_game_state["my_captured"] == 0:
			for i in range(6):
				my_captured_pieces[i + 1].icon = load("res://Graphics/bul_game/none_piece.png")
		if current_game_state["opp_captured"] == 0:
			for i in range(6):
				opp_captured_pieces[i + 1].icon = load("res://Graphics/bul_game/none_piece.png")

		for i in range(current_game_state["opp_captured"]):
			opp_captured_pieces[i + 1].icon = load("res://Graphics/bul_game/host_piece.png")
		
	if Global.game_mode == 0:
		for i in range(1,14):
			if i == 1:
				row_nodes[i].get_node("CenterContainer/Sprite2D").texture = load("res://Graphics/bul_game/" + return_my_or_opp_plr_host_or_client_str("my") +  "_pieces_" + str(current_game_state[i][0]) + ".png")
				continue
			if i == 13:
				row_nodes[i].get_node("CenterContainer/Sprite2D").texture = load("res://Graphics/bul_game/" + return_my_or_opp_plr_host_or_client_str("opp")  +  "_pieces_" + str(current_game_state[i][0]) + ".png")
			else:
				if current_game_state[i][0] >= 1:
					if current_game_state[i][0] != 1:
						row_nodes[i].get_node("Button").text = str(current_game_state[i][0])
					else:
						row_nodes[i].get_node("Button").text = ""
					row_nodes[i].get_node("CenterContainer/Sprite2D").texture = load("res://Graphics/bul_game/" + return_white_or_black_mode_2(i) +"_row_1_" + return_my_or_opp_plr_host_or_client_str(current_game_state[i][1]) + ".png")
				else:
					row_nodes[i].get_node("Button").text = ""
					row_nodes[i].get_node("CenterContainer/Sprite2D").texture = load("res://Graphics/bul_game/" + return_white_or_black_mode_2(i) + "_row_0.png")
		
		for i in range(current_game_state["my_captured"]):
			my_captured_pieces[i + 1].icon = load("res://Graphics/bul_game/" + return_my_or_opp_plr_host_or_client_str("opp") +  "_piece.png")
			
		if current_game_state["my_captured"] == 0:
			for i in range(6):
				my_captured_pieces[i + 1].icon = load("res://Graphics/bul_game/none_piece.png")
		if current_game_state["opp_captured"] == 0:
			for i in range(6):
				opp_captured_pieces[i + 1].icon = load("res://Graphics/bul_game/none_piece.png")

		for i in range(current_game_state["opp_captured"]):
			opp_captured_pieces[i + 1].icon = load("res://Graphics/bul_game/" + return_my_or_opp_plr_host_or_client_str("my") +  "_piece.png")

func return_white_or_black_mode_2(num) -> String:
	if num % 2 == 0:
		return "black"
	else:
		return "white"
		
func reset_all_variables():
	pause_panel.hide()
	is_pausing_game = false
	replay_agreement = [false, false]
	winning_panel.hide()
	disconnected_lbl.text = ""
	pause_btn.show()
	pause_btn.icon = load("res://Graphics/general_icons/pause_icon.png")
	quit_game_btn.show()
	play_again_btn.show()
	play_again_btn.text = "PLAY AGAIN"
	quit_game_btn.show()
	quit_game_btn.text = "QUIT GAME"
	turn_lbl.text = "TURN 1"
	stick_amount_turn = 0
	has_thrown_sticks_on_their_turn = false
	is_host_first_player = false
	opp_player_disconnected = false
	opp_landing_score.text = ""
	my_landing_score.text = ""
	thrown_first_sticks = [false, false]
	game_started = false
	game_paused = false
	entire_screen.hide()
	entire_screen.modulate.a = entire_screen_fade_out
	can_throw_the_sticks = false
	game_state = {
	1: [6, "my", true, ["my", "my", "my", "my", "my", "my"]],
	2: [0, "none", true, []],
	3: [0, "none", true, []],
	4: [0, "none", true, []],
	5: [0, "none", true, []],
	6: [0, "none", true, []],
	7: [0, "none", true, []],
	8: [0, "none", true, []],
	9: [0, "none", true, []],
	10: [0, "none", true, []],
	11: [0, "none", true, []],
	12: [0, "none", true, []],
	13: [6, "opp", false, ["opp", "opp", "opp", "opp", "opp", "opp"]],
	"my_captured" : 0,
	"opp_captured" : 0,
	"game_turn" : 1
}
	if not going_to_replay:
		Global.players = ["", ""]
		Global.players_game_modes = [0, 0]
	going_to_replay = false
	Global.after_leaving_a_game()
	
func return_my_or_opp_plr_string(str) -> String:
	if Global.game_mode == 0:
		if multiplayer.is_server():
			if str == "my":
				return Global.players[0]
			else:
				return Global.players[1]
		else:
			if str == "my":
				return Global.players[1]
			else:
				return Global.players[0]
			
	return ""
	
func return_my_or_opp_plr_host_or_client_str(str) -> String:
	if multiplayer.is_server():
		if str == "my":
			return "host"
		else:
			return "client"
	else:
		if str == "my":
			return "client"
		else:
			return "host"
			
	return ""
			
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if opp_player_disconnected:
		go_to_player_disconnected_announce()
		
func go_to_player_disconnected_announce():
	if opp_player_disconnected == false:
		return
	disconnected_lbl.show()
	disconnected_lbl.text = Global.players[plr_disconnected_index] + " disconnected."
	
func is_it_your_turn_player() -> bool:
	if is_host_first_player: #host plays first, plays on odd turns, client second
		if multiplayer.is_server():
			if game_state["game_turn"] % 2 == 0:
				return false
			else:
				return true
		else:
			if game_state["game_turn"] % 2 == 0:
				return true
			else:
				return false
	else: #host plays second, plays on even, client second
		if multiplayer.is_server():
			if game_state["game_turn"] % 2 == 0:
				return true
			else:
				return false
		else:
			if game_state["game_turn"] % 2 == 0:
				return false
			else:
				return true
	return false
			
func is_it_my_turn() -> bool:
	if multiplayer.is_server() and is_it_your_turn_player():
		return true
	if not multiplayer.is_server() and is_it_your_turn_player():
		return true
	return false
	
func _on_throw_btn_pressed() -> void:
		
	if can_throw_the_sticks == false:
		return
		
	if game_paused == true:
		return
		
	if opp_player_disconnected:
		message_lbl.text = "..."
		return
		
	if Global.game_mode == 1:
		throw_sticks_animation(return_random_stick_array(), return_random_int_0_to_1())
		return
		
		
	if is_it_my_turn() and not has_thrown_sticks_on_their_turn:
		throw_sticks_animation.rpc(return_random_stick_array(), return_random_int_0_to_1())
		return
		
	throw_sticks_animation.rpc(return_random_stick_array(), return_random_int_0_to_1())
	

func return_random_stick_array() -> Array:
	var random_up_down_array = [0, 0, 0, 0] #IF ITS 1 ITS UP. IF ITS 0 ITS DOWN
	for i in range(4):
		random_up_down_array[i] = randi_range(0, 1)
		
	return random_up_down_array
	
func return_int_1_to_4_host_or_client(num) -> int:
	#4 -> 1, 2 -> 3, 3 -> 2, 4 -> 1
	if multiplayer.is_server():
		return num
	else:
		return 5 - num
		
func client_or_host_player_name_str(str, cap = true) -> String:
	if str == "host":
		if Global.game_mode == 1:
			return Global.player_name
		else:
			return Global.players[0]
	else:
		if Global.game_mode == 1:
			if cap:
				return "The BOT"
			else:
				return "the BOT"
		else:
			return Global.players[1]
	
@rpc("any_peer", "call_local", "reliable")
func throw_sticks_animation(my_array, some_random_int):
	can_throw_the_sticks = false
	game_paused = true
	
	if Global.game_mode == 1:
		for i in range(1, 5):
			if my_array[i - 1] == 0:
				stick_nodes[i].icon = load("res://Graphics/bul_game/stick_down.png")
			else:
				stick_nodes[i].icon = load("res://Graphics/bul_game/stick_up.png")
		
		var total_sum = 0 #SUM OF THE POINTS
		for i in range(4):
			total_sum += my_array[i]
		if total_sum == 0:
			total_sum = 5
			
		if game_started == false:
			message_lbl.text = client_or_host_player_name_str("host") + " landed a " + str(total_sum) + "!"
			my_landing_score.text = str(total_sum)
			thrown_first_sticks[0] = true
			thrown_first_sticks_amount[0] = total_sum
			await get_tree().create_timer(2.0).timeout
			message_lbl.text = "Waiting for the BOT to throw the sticks..."
			await get_tree().create_timer(2.0).timeout
			
			var my_bot_array = return_random_stick_array() #the BOT throws
			for i in range(1, 5):
				if my_bot_array[i - 1] == 0:
					stick_nodes[i].icon = load("res://Graphics/bul_game/stick_down.png")
				else:
					stick_nodes[i].icon = load("res://Graphics/bul_game/stick_up.png")
			
			var total_bot_sum = 0 #SUM OF THE POINTS
			for i in range(4):
				total_bot_sum += my_bot_array[i]
			if total_bot_sum == 0:
				total_bot_sum = 5
			if Global.is_debugging == true:
				total_bot_sum = 2
			
			message_lbl.text = "The BOT landed a " + str(total_bot_sum) + "!"
			opp_landing_score.text = str(total_bot_sum)
			thrown_first_sticks[1] = true
			thrown_first_sticks_amount[1] = total_bot_sum
			await get_tree().create_timer(2.0).timeout
			
			#DECIDE WHO GOES FIRST - BOT or PLR
			if thrown_first_sticks_amount[0] == thrown_first_sticks_amount[1]:
				message_lbl.text = "Both players landed the same score!"
				await get_tree().create_timer(2.0).timeout
				var random_player_chosen = some_random_int
				if random_player_chosen == 0: #host was chosen
					is_host_first_player = true
					opp_landing_score.text = ""
					message_lbl.text = client_or_host_player_name_str("host") + " was randomly chosen as the first player."
					await get_tree().create_timer(2.0).timeout
					opp_landing_score.text = ""
					my_landing_score.text = ""
					message_lbl.text = "It's " + client_or_host_player_name_str("host") + "'s turn!"
					can_throw_the_sticks = true
					game_paused = false
				else:
					is_host_first_player = false
					my_landing_score.text = ""
					message_lbl.text = "The BOT was randomly chosen as the first player."
					await get_tree().create_timer(2.0).timeout
					opp_landing_score.text = ""
					my_landing_score.text = ""
					message_lbl.text = "It's the BOT's turn!"
					bot_turn()
				game_started = true
			else:
				if thrown_first_sticks_amount[0] > thrown_first_sticks_amount[1]: #host goes first
					is_host_first_player = true
					message_lbl.text = client_or_host_player_name_str("host") + " landed the highest score!"
					opp_landing_score.text = ""
					await get_tree().create_timer(2.0).timeout
					opp_landing_score.text = ""
					my_landing_score.text = ""
					message_lbl.text = "It's " + client_or_host_player_name_str("host") + "'s turn!"
					can_throw_the_sticks = true
					game_paused = false
					game_started = true
				else:
					is_host_first_player = false
					message_lbl.text = "The BOT landed the highest score!"
					my_landing_score.text = ""
					await get_tree().create_timer(2.0).timeout
					opp_landing_score.text = ""
					my_landing_score.text = ""
					message_lbl.text = "It's the BOT's turn!"
					bot_turn()
					game_started = true
			return
			
		message_lbl.text = Global.player_name + " landed a " + str(total_sum) + "!"
		my_landing_score.text = str(total_sum)
		await get_tree().create_timer(2.0).timeout
		has_thrown_sticks_on_their_turn = true
		stick_amount_turn = total_sum
			
		if check_if_can_legally_move()[0]: 
			announce_cannot_move(check_if_can_legally_move()[0], check_if_can_legally_move()[1])
		else:
			announce_cannot_move(check_if_can_legally_move()[0], check_if_can_legally_move()[1])
		
	if Global.game_mode == 0: #FOR ONLINE MULT
		for i in range(1, 5):
			if my_array[i - 1] == 0:
				stick_nodes[return_int_1_to_4_host_or_client(i)].icon = load("res://Graphics/bul_game/stick_down.png")
			else:
				stick_nodes[return_int_1_to_4_host_or_client(i)].icon = load("res://Graphics/bul_game/stick_up.png")
		
		var total_sum = 0 #SUM OF THE POINTS
		for i in range(4):
			total_sum += my_array[i]
		if total_sum == 0:
			total_sum = 5
		if Global.is_debugging == true:
			total_sum = 2
			
		if game_started == false and thrown_first_sticks[0] == false: #the host throws first before starting the game
			message_lbl.text = client_or_host_player_name_str("host") + " landed a " + str(total_sum) + "!"
			if multiplayer.is_server():
				my_landing_score.text = str(total_sum)
			else:
				opp_landing_score.text = str(total_sum)
			thrown_first_sticks[0] = true
			thrown_first_sticks_amount[0] = total_sum
			await get_tree().create_timer(2.0).timeout
			if multiplayer.is_server():
				message_lbl.text = "Waiting for " + client_or_host_player_name_str("client") + " to throw the sticks..."
			else:
				can_throw_the_sticks = true
				message_lbl.text = "Throw the sticks!"
			game_paused = false
			return

		if game_started == false and thrown_first_sticks[0] == true: #the client throws second before starting the game
			message_lbl.text = client_or_host_player_name_str("client") + " landed a " + str(total_sum) + "!"
			if multiplayer.is_server():
				opp_landing_score.text = str(total_sum)
			else:
				my_landing_score.text = str(total_sum)
			thrown_first_sticks[1] = true
			thrown_first_sticks_amount[1] = total_sum
			await get_tree().create_timer(2.0).timeout
			
			#DECIDE WHO GOES FIRST
			if thrown_first_sticks_amount[0] == thrown_first_sticks_amount[1]:
				message_lbl.text = "Both players landed the same score!"
				await get_tree().create_timer(2.0).timeout
				var random_player_chosen = some_random_int
				if random_player_chosen == 0: #host was chosen
					is_host_first_player = true
					if multiplayer.is_server():
						opp_landing_score.text = ""
					else:
						my_landing_score.text = ""
					message_lbl.text = client_or_host_player_name_str("host") + " was randomly chosen as the first player."
					await get_tree().create_timer(2.0).timeout
					opp_landing_score.text = ""
					my_landing_score.text = ""
					message_lbl.text = "It's " + client_or_host_player_name_str("host") + "'s turn!"
					if multiplayer.is_server():
						can_throw_the_sticks = true
				else:
					is_host_first_player = false
					if multiplayer.is_server():
						my_landing_score.text = ""
					else:
						opp_landing_score.text = ""
					message_lbl.text = client_or_host_player_name_str("client") + " was randomly chosen as the first player."
					await get_tree().create_timer(2.0).timeout
					opp_landing_score.text = ""
					my_landing_score.text = ""
					message_lbl.text = "It's " + client_or_host_player_name_str("client", false) + "'s turn!"
					if not multiplayer.is_server():
						can_throw_the_sticks = true
				game_paused = false
				game_started = true
			else:
				if thrown_first_sticks_amount[0] > thrown_first_sticks_amount[1]: #host goes first
					is_host_first_player = true
					message_lbl.text = client_or_host_player_name_str("host") + " landed the highest score!"
					if multiplayer.is_server():
						opp_landing_score.text = ""
					else:
						my_landing_score.text = ""
					await get_tree().create_timer(2.0).timeout
					opp_landing_score.text = ""
					my_landing_score.text = ""
					message_lbl.text = "It's " + client_or_host_player_name_str("host") + "'s turn!"
					if multiplayer.is_server():
						can_throw_the_sticks = true
					game_paused = false
					game_started = true
				else:
					is_host_first_player = false
					message_lbl.text = client_or_host_player_name_str("client") + " landed the highest score!"
					if multiplayer.is_server():
						my_landing_score.text = ""
					else:
						opp_landing_score.text = ""
					await get_tree().create_timer(2.0).timeout
					opp_landing_score.text = ""
					my_landing_score.text = ""
					message_lbl.text = "It's " + client_or_host_player_name_str("client", false) + "'s turn!"
					if not multiplayer.is_server():
						can_throw_the_sticks = true
					game_paused = false
					game_started = true
			return
			
		message_lbl.text = client_or_host_player_name_str(whose_turn_is_it_str()) + " landed a " + str(total_sum) + "!"
		if multiplayer.is_server() == is_it_host(whose_turn_is_it_str()):
			my_landing_score.text = str(total_sum)
			await get_tree().create_timer(2.0).timeout
			has_thrown_sticks_on_their_turn = true
			stick_amount_turn = total_sum
		else:
			opp_landing_score.text = str(total_sum)
			await get_tree().create_timer(2.0).timeout
			
		if multiplayer.is_server() == is_it_host(whose_turn_is_it_str()):
			if check_if_can_legally_move()[0]: 
				announce_cannot_move.rpc(check_if_can_legally_move()[0], check_if_can_legally_move()[1])
			else:
				announce_cannot_move.rpc(check_if_can_legally_move()[0], check_if_can_legally_move()[1])

func assign_int_to_host_or_client(str) -> int:
	if str == "host":
		return 0
	else:
		return 1
		
@rpc("any_peer", "call_local", "reliable")
func announce_cannot_move(announce_no_legal_moves : bool, is_player_blocked : bool):
	if announce_no_legal_moves:
		game_paused = true
		message_lbl.text = client_or_host_player_name_str(whose_turn_is_it_str()) + " has no legal moves!"
		if is_player_blocked:
			no_legal_moves[assign_int_to_host_or_client(whose_turn_is_it_str())] = true
		await get_tree().create_timer(2.0).timeout
		
		#TODO, THIS IS WHAT HAPPENS WHEN BOTH PLAYERS CANNOT MOVE
		if no_legal_moves == [true, true]:
			message_lbl.text = 'No player has legal moves left for any possible throw.'
			await get_tree().create_timer(2.0).timeout
			calculate_who_won(0)
			
		else:
			go_to_next_turn()
	else:
		no_legal_moves[assign_int_to_host_or_client(whose_turn_is_it_str())] = false
		message_lbl.text = "It's " + client_or_host_player_name_str(whose_turn_is_it_str(), false) + "'s turn!"
		game_paused = false

func calculate_who_won(losing_message : int):
	var who_won : int = 0 #0 host, #1 client, #2 DRAW
	
	var are_there_still_players_pieces = [false, false] #my, opp
	for i in range(1,14):
		if game_state[i][1] == "my":
			are_there_still_players_pieces[0] = true
		if game_state[i][1] == "opp":
			are_there_still_players_pieces[1] = true
			
	if are_there_still_players_pieces == [true, false]: #the host won
		who_won = 0
	elif are_there_still_players_pieces == [false, true]: #the client won
		who_won = 1
	else: #both have pieces
		if multiplayer.is_server():
			if game_state["my_captured"] > game_state["opp_captured"]: #host won
				who_won = 0
			elif game_state["opp_captured"] > game_state["my_captured"]: #client won
				who_won = 1
			else: #DRAW
				who_won = 2
		else:
			if game_state["my_captured"] > game_state["opp_captured"]: #client won
				who_won = 1
			elif game_state["opp_captured"] > game_state["my_captured"]: #host won
				who_won = 0
			else: #DRAW
				who_won = 2
	
	if who_won == 0:
		if losing_message == 1:
			message_lbl.text = client_or_host_player_name_str("host") + " has imprisoned all of " + client_or_host_player_name_str("client", false) + "'s pieces!"
		else:
			message_lbl.text = client_or_host_player_name_str("host") + " has the highest number of pieces imprisoned!"
		await get_tree().create_timer(2.0).timeout
		end_the_game_and_end_screen(who_won)
	elif who_won == 1:
		if losing_message == 1:
			message_lbl.text = client_or_host_player_name_str("client") + " has imprisoned all of " + client_or_host_player_name_str("host") + "'s pieces!"
		else:
			message_lbl.text = client_or_host_player_name_str("client") + " has the highest number of pieces imprisoned!"
		await get_tree().create_timer(2.0).timeout
		end_the_game_and_end_screen(who_won)
	else:
		message_lbl.text = "Both players have the same number of pieces imprisoned."
		await get_tree().create_timer(2.0).timeout
		end_the_game_and_end_screen(who_won)
			
func end_the_game_and_end_screen(plr_who_won : int):
	entire_screen.hide()
	pause_panel.hide()
	pause_btn.hide()
	winning_panel.show()
	entire_screen.show()
	entire_screen.modulate.a = entire_screen_fade_out
	
	if plr_who_won == 0:
		winning_plr_lbl.text = client_or_host_player_name_str("host").to_upper() + " WINS!"
		winning_plr_lbl.add_theme_color_override("font_color", Color(modulate_color_host_label))
	elif plr_who_won == 1:
		if Global.game_mode == 1:
			winning_plr_lbl.text = "THE BOT WINS!"
		else:
			winning_plr_lbl.text = client_or_host_player_name_str("client").to_upper() + " WINS!"
		winning_plr_lbl.add_theme_color_override("font_color", Color(modulate_color_client_label))
	else:
		winning_plr_lbl.text = "DRAW"
		winning_plr_lbl.add_theme_color_override("font_color", Color("ffffff"))

func check_if_can_legally_move() -> Array:
	var movable_rows = []
	var there_is_no_row_that_can_move : Array = [true, true]
	for i in range(1, 13):
		if game_state[i][1] == "my":
			movable_rows.append(i)
			
	for row in movable_rows:
		if is_my_move_legal_checker(row, stick_amount_turn): #when this is LEGAL, then the array becomes false
			there_is_no_row_that_can_move[0] = false
			
	for row in movable_rows:
		for j in range(1, 6):
			if is_my_move_legal_checker(row, j): #when this is LEGAL, then the array becomes false
				there_is_no_row_that_can_move[1] = false
			
	return there_is_no_row_that_can_move
				
		
func is_it_host(str) -> bool:
	if str == "host":
		return true
	else:
		return false
		
func whose_turn_is_it_str() -> String:
	if is_host_first_player:
		if game_state["game_turn"] % 2 == 1: #if the host is first player, and the turn is odd, it is THE HOST
			return "host"
		else:
			return "client" #if the host is first player, and the turn is even, false
	else:
		if game_state["game_turn"] % 2 == 0: #if the client is 1st player, and the turn is even, it is THE HOST
			return "host"
		else:
			return "client" #if the client is 1st player, and the turn is odd, IT IS CLIENT

func return_random_int_0_to_1():
	var random_array = [0,1]
	random_array.shuffle()
	return random_array[0]

func _on_board_container_pressed_row(row_pressed: Variant) -> void:
	if game_paused:
		return
		
	#CHECK IF THE PLAYER DISCONNECTED
	if opp_player_disconnected:
		message_lbl.text = "..."
		return
		
	#if have not throw sticks, IGNORE
	if not has_thrown_sticks_on_their_turn:
		return
		
	#CHECK IF TURN
	if Global.game_mode == 0:
		if is_it_my_turn():
			is_my_move_legal(row_pressed)
			return
			
	if Global.game_mode == 1:
		if is_it_my_turn():
			is_my_move_legal(row_pressed)
			return
		
func is_my_move_legal(my_row):
	#you cant play on an empty row
	if (game_state[my_row][0]) == 0:
		return
		
	#you cant play an enemy row
	if (game_state[my_row][1] == "opp"):
		return
		
	#if a piece reaches their homebase, they dont ricochet.
	var target_index_movement = return_target_index(my_row, game_state, stick_amount_turn)
	
	#cannot land on an occupied row by yourself
	#if it landed on an occupied row, that is NOT the homebase, that is MY own
	if (can_you_ocupy_the_row(my_row, target_index_movement[0]) and target_index_movement[0] != 1 and game_state[target_index_movement[0]][1] == "my"):
		illegal_move_message(1)
		return
		
	#PERFORM MOVE!
	perform_move.rpc(my_row, target_index_movement, whose_turn_is_it_str())
	
func is_my_move_legal_checker(my_row, amount_turn, state = game_state) -> bool:
	#you cant play on an empty row
	if (state[my_row][0]) == 0:
		return false
		
	#you cant play an enemy row
	if (state[my_row][1] == "opp"):
		return false
		
	#if a piece reaches their homebase, they dont ricochet.
	var target_index_movement = return_target_index(my_row, state, amount_turn)
	
	#cannot land on an occupied row by yourself
	#if it landed on an occupied row, that is NOT the homebase, that is MY own
	if (can_you_ocupy_the_row(my_row, target_index_movement[0], state) and target_index_movement[0] != 1 and state[target_index_movement[0]][1] == "my"):
		return false
		
	#PERFORM MOVE!
	return true
	
func can_you_ocupy_the_row(my_row, landed_row, state = game_state) -> bool:
	if state[landed_row][0] > 0:
		if my_row == landed_row: #if its landing on the same one
			return false #this is NOT illegal
		else:
			return true 
	else: #the landed row is empty
		return false

@rpc("any_peer", "call_local", "reliable")
func perform_move(previous_pos : int, movement_array : Array, player_who_moved : String):
	#THIS FUNCTION IS FOR MULTIPLAYER OK?
	game_paused = true
	var current_opponent_pieces_holding = return_current_opp_pieces_holding(previous_pos, player_who_moved)
	var previous_direction = return_dir_up_or_down(previous_pos, player_who_moved)
	var did_you_captured = return_did_you_capture_and_amount(movement_array[0], player_who_moved)
	var returned_to_homebase_with_pieces = did_you_returned_to_homebase_with_pieces(previous_pos, movement_array[0], player_who_moved)
	var made_a_loop = did_you_make_a_loop(previous_pos, movement_array, player_who_moved)
	#[false, 0, 0]
	
	#HIGHLIGHT THE ROW
	modulate_row(movement_array[0], player_who_moved, previous_pos, movement_array)
	
	#UPDATE_THE_GAME_STATE
	await update_game_state(previous_pos, movement_array, player_who_moved)
	set_up_the_board(game_state)
	
	var new_direction = return_dir_up_or_down(movement_array[0], player_who_moved)
	
	#captured
	if did_you_captured[0]:
		message_lbl.text = client_or_host_player_name_str(whose_turn_is_it_str()) + " captured " + str(did_you_captured[1]) + " " + return_plural_pieces(did_you_captured[1]) + " from " + client_or_host_player_name_str(return_opposite_host_or_client_str(whose_turn_is_it_str()), false) + "!"
	
	#returned to homebase
	elif returned_to_homebase_with_pieces[0]:
		if returned_to_homebase_with_pieces[1] > 0: #returned and captured
			message_lbl.text = client_or_host_player_name_str(whose_turn_is_it_str()) + " imprisoned " + str(current_opponent_pieces_holding) + " " + return_plural_pieces(current_opponent_pieces_holding) + "!"
		else: #didnt capture
			message_lbl.text = client_or_host_player_name_str(whose_turn_is_it_str()) + " returned a piece to their home base."
			
	else:
		if made_a_loop and made_a_loop[1] != 0:
			message_lbl.text = client_or_host_player_name_str(whose_turn_is_it_str()) + " moved " + str(made_a_loop[1]) + " " + return_plural_rows(made_a_loop[1]) + " " + previous_direction + " and " + str(made_a_loop[2]) + " " + return_plural_rows(made_a_loop[2]) + " " + return_opp_dir(previous_direction) + "!"
		else:
			message_lbl.text = client_or_host_player_name_str(whose_turn_is_it_str()) + " moved " + str(movement_array[2]) + " " + return_plural_rows(movement_array[2]) + " " + new_direction + "!"
	
	await get_tree().create_timer(2.0).timeout
	
	reset_modulate_rows()
	
	
	#CHECK IF THE OTHER PLAYER HAS NO PIECES LEFT
	if player_has_no_pieces_left(player_who_moved):
		calculate_who_won(1)
		return
	
	#GO TO NEXT TURN
	go_to_next_turn()
	
func player_has_no_pieces_left(player_who_moved) -> bool:
	var pieces_on_board : int = 0
	if multiplayer.is_server():
		if player_who_moved == "host": # if the host, check if THEY have all pieces
			for i in range(1,14):
				if game_state[i][1] == "opp":
					pieces_on_board += game_state[i][3].count("opp")
			if pieces_on_board == 0:
				return true
		else:# if the client, check if the host have all pieces
			for i in range(1,14):
				if game_state[i][1] == "my":
					pieces_on_board += game_state[i][3].count("my")
			if pieces_on_board == 0:
				return true
	else:
		if player_who_moved == "client":
			for i in range(1,14):
				if game_state[i][1] == "opp":
					pieces_on_board += game_state[i][3].count("opp")
			if pieces_on_board == 0:
				return true
		else:
			for i in range(1,14):
				if game_state[i][1] == "my":
					pieces_on_board += game_state[i][3].count("my")
			if pieces_on_board == 0:
				return true
	return false
	
func return_current_opp_pieces_holding(previous_pos, player_who_moved) -> int:
	var opp_pieces : int = 0
	
	if multiplayer.is_server():
		if player_who_moved == "host": #host is changing the board due to a state THEY made
			opp_pieces = game_state[previous_pos][3].count("opp")
				
		else: #host changes the board due to a state THE CLIENt made
			opp_pieces = game_state[14 - previous_pos][3].count("my")
				
	else:
		if player_who_moved == "host": #host moved on clients POV
			opp_pieces = game_state[14 - previous_pos][3].count("my")
		else: #client moved on their turn
			opp_pieces = game_state[previous_pos][3].count("opp")
			
	return opp_pieces
	
func did_you_make_a_loop(previous_pos : int, movement_array : Array, player_who_moved : String) -> Array:
	#this is not updated
	var new_dir : bool = movement_array[1]
	var moves_taken : int = movement_array[2]
	var new_row : int = movement_array[0]
	var return_arr : Array = [false, 0, 0] #changed_dir?, movement up, movement down
	
	#say I moved 11 -> 10 in three moves
	
	if multiplayer.is_server():
		if player_who_moved == "host": #host is changing the board due to a state THEY made
			if game_state[previous_pos][2] != new_dir: 
				return_arr[1] = 12 - previous_pos
				return_arr[2] = moves_taken - return_arr[1]
				
		else: #host changes the board due to a state THE CLIENt made
			if game_state[14 - previous_pos][2] != not new_dir:
				return_arr[1] = 12 - previous_pos
				return_arr[2] = moves_taken - return_arr[1]
				
	else:
		if player_who_moved == "host": #host moved on clients POV
			if game_state[14 - previous_pos][2] != not new_dir:
				return_arr[1] = 12 - previous_pos
				return_arr[2] = moves_taken - return_arr[1]
		else: #client moved on their turn
			if game_state[previous_pos][2] != new_dir: 
				return_arr[1] = 12 - previous_pos
				return_arr[2] = moves_taken - return_arr[1]
	
	return return_arr

func return_opp_dir(dir) -> String:
	if dir == "up":
		return "down"
	else:
		return "up"
		
func did_you_returned_to_homebase_with_pieces(previous_pos, row, player_who_moved) -> Array:
	var return_arr = [false, 0]
	if multiplayer.is_server():
		if player_who_moved == "host": #host is changing the board due to a state THEY made
			if row == 1:
				return_arr[0] = true
				return_arr[1] = game_state[previous_pos][3].count("opp")
		else: #host changes the board due to a state THE CLIENt made
			if 14 - row == 13:
				return_arr[0] = true
				return_arr[1] = game_state[14 - previous_pos][3].count("my")
	else:
		if player_who_moved == "host": #host moved on clients POV
			if 14 - row == 13:
				return_arr[0] = true
				return_arr[1] = game_state[14 - previous_pos][3].count("my")
		else: #client moved on their turn
			if row == 1:
				return_arr[0] = true
				return_arr[1] = game_state[previous_pos][3].count("opp")
	
	return return_arr
	
func return_opposite_host_or_client_str(str) -> String:
	if str == "host":
		return "client"
	else:
		return "host"

func return_plural_pieces(piece):
	if piece == 1:
		return "piece"
	else:
		return "pieces"
		
func return_did_you_capture_and_amount(row, player_who_moved) -> Array:
	#THIS IS NOT UPDATED. Row is the row the player will target next
	var return_arr = [false, 0]
	if multiplayer.is_server():
		if player_who_moved == "host": #host is changing the board due to a state THEY made
			if game_state[row][1] == "opp":
				return_arr[0] = true
				return_arr[1] = game_state[row][3].count("opp")
		else: #host changes the board due to a state THE CLIENt made
			if game_state[14 - row][1] == "my":
				return_arr[0] = true
				return_arr[1] = game_state[14 - row][3].count("my")
	else:
		if player_who_moved == "host": #host moved on clients POV
			if game_state[14 - row][1] == "my":
				return_arr[0] = true
				return_arr[1] = game_state[14 - row][3].count("my")
		else: #client moved on their turn
			if game_state[row][1] == "opp":
				return_arr[0] = true
				return_arr[1] = game_state[row][3].count("opp")
				
	return return_arr
	
func reset_modulate_rows():
	for i in range(1, 14):
		row_nodes[i].get_node("CenterContainer/Sprite2D").modulate = "ffffff"
	
func return_plural_rows(num):
	if num == 1:
		return "row"
	else:
		return "rows"
		
func return_dir_up_or_down(row, player_who_moved) -> String:
	var new_dir : bool
	if multiplayer.is_server():
		if player_who_moved == "host": #host is changing the board due to a state THEY made
			new_dir = game_state[row][2]
				
		else: #host changes the board due to a state THE CLIENt made
			new_dir = game_state[14 - row][2]
	else:
		if player_who_moved == "host": #host moved on clients POV
			new_dir = game_state[14 - row][2]
		else: #client moved on their turn
			new_dir = game_state[row][2]
			
	if new_dir:
		return "up"
	else:
		return "down"
			

@rpc("any_peer", "call_local", "reliable")
func go_to_next_turn() -> void:
	if Global.game_mode == 0:
		game_state["game_turn"] += 1
		turn_lbl.text = "TURN " + str(game_state["game_turn"])
	
		if whose_turn_is_it_str() == "host" and multiplayer.is_server():
			can_throw_the_sticks = true
			has_thrown_sticks_on_their_turn = false
		if whose_turn_is_it_str() == "client" and not multiplayer.is_server():
			can_throw_the_sticks = true
			has_thrown_sticks_on_their_turn = false
			
			
			
		message_lbl.text = "It's " + client_or_host_player_name_str(whose_turn_is_it_str(), false) + "'s turn!"
		game_paused = false
		
		#reset throwing marks 
		opp_landing_score.text = ""
		my_landing_score.text = ""
		
	if Global.game_mode == 1:
		game_state["game_turn"] += 1
		turn_lbl.text = "TURN " + str(game_state["game_turn"])
	
		if whose_turn_is_it_str() == "host":
			can_throw_the_sticks = true
			has_thrown_sticks_on_their_turn = false
			game_paused = false
		if whose_turn_is_it_str() == "client":
			bot_turn()
			
		message_lbl.text = "It's " + client_or_host_player_name_str(whose_turn_is_it_str(), false) + "'s turn!"
	
		
		#reset throwing marks 
		opp_landing_score.text = ""
		my_landing_score.text = ""
			
func update_game_state(previous_pos, movement_array, player_who_moved):
	#MUST TRANSLATE. every parameter is in the POV of the one who made the move.
	
	#previous pos is the row they clicked. movement_array[0] the row they landed. [1] the ownership. [2] the dir.
	var new_row_moved = movement_array[0]
	var new_dir = movement_array[1]
	var no_rows_moved = movement_array[2]
	
	if multiplayer.is_server():
		if player_who_moved == "host": #host is changing the board due to a state THEY made
			await change_game_state_my_POV(previous_pos, new_row_moved, new_dir)
				
		else: #host changes the board due to a state THE CLIENt made
			await change_game_state_opposite_POV(previous_pos, new_row_moved, new_dir)
	else:
		if player_who_moved == "host": #host moved on clients POV
			await change_game_state_opposite_POV(previous_pos, new_row_moved, new_dir)
		else: #client moved on their turn
			await change_game_state_my_POV(previous_pos, new_row_moved, new_dir)
			
func change_game_state_opposite_POV(previous_pos, new_row_moved, new_dir):
	var stack_amount = 0
	var stacked_strings = []
	
	if 14 - previous_pos == 13: #they just left the homebase
		stacked_strings = ["opp"]
		stack_amount = 1
		game_state[14 - previous_pos][0] -= 1
		game_state[14 - previous_pos][1] = "opp"
		game_state[14 - previous_pos][2] = false
		game_state[14 - previous_pos][3].pop_back()
	else:
		stacked_strings = game_state[14 - previous_pos][3]
		stack_amount = game_state[14 - previous_pos][0]
		game_state[14 - previous_pos][0] = 0
		game_state[14 - previous_pos][1] = "none"
		game_state[14 - previous_pos][2] = true
		game_state[14 - previous_pos][3] = []
		
		
	
	if 14 - new_row_moved == 13: #the homebase stays the homebase even when empty
		game_state[14 - new_row_moved][0] += stacked_strings.count("opp")
		game_state[14 - new_row_moved][1] = "opp"
		game_state[14 - new_row_moved][2] = false
		for i in range(stacked_strings.count("opp")):
			game_state[14 - new_row_moved][3].append("opp")
		game_state["opp_captured"] += stacked_strings.count("my")
		
	elif game_state[14 - new_row_moved][0] > 0: #they catched it
		game_state[14 - new_row_moved][1] = "opp"
		game_state[14 - new_row_moved][3].append_array(stacked_strings)
		game_state[14 - new_row_moved][0] += stack_amount
		game_state[14 - new_row_moved][2] = true
			
	else: #simply landed on it
		game_state[14 - new_row_moved][3].append_array(stacked_strings)
		game_state[14 - new_row_moved][0] += stack_amount
		game_state[14 - new_row_moved][1] = "opp"
		game_state[14 - new_row_moved][2] = not new_dir
				
func change_game_state_my_POV(previous_pos, new_row_moved, new_dir):
	var stack_amount = 0
	var stacked_strings = []
	
	if previous_pos == 1: #they just left the homebase
		stacked_strings = ["my"]
		stack_amount = 1
		game_state[previous_pos][0] -= 1
		game_state[previous_pos][1] = "my"
		game_state[previous_pos][2] = true
		game_state[previous_pos][3].pop_back()
	else:
		stacked_strings = game_state[previous_pos][3]
		stack_amount = game_state[previous_pos][0]
		game_state[previous_pos][0] = 0
		game_state[previous_pos][1] = "none"
		game_state[previous_pos][2] = true
		game_state[previous_pos][3] = []
		
		
	
	if new_row_moved == 1: #the homebase stays the homebase even when empty
		game_state[new_row_moved][0] += stacked_strings.count("my")
		game_state[new_row_moved][1] = "my"
		game_state[new_row_moved][2] = true
		for i in range(stacked_strings.count("my")):
			game_state[new_row_moved][3].append("my")
		game_state["my_captured"] += stacked_strings.count("opp")
		
	elif game_state[new_row_moved][0] > 0: #they catched it
		game_state[new_row_moved][1] = "my"
		game_state[new_row_moved][3].append_array(stacked_strings)
		game_state[new_row_moved][0] += stack_amount
		game_state[new_row_moved][2] = false
			
	else: #simply landed on it
		game_state[new_row_moved][3].append_array(stacked_strings)
		game_state[new_row_moved][0] += stack_amount
		game_state[new_row_moved][1] = "my"
		game_state[new_row_moved][2] = new_dir
	
func modulate_row(row, player_who_moved, previous_pos, movement_array):
	if multiplayer.is_server():
		if player_who_moved == "host": #host moved on their turn
			if game_state[row][1] == "opp":
				row_nodes[row].get_node("CenterContainer/Sprite2D").modulate = capture_modulate_color
				return
		else: #client moved on hosts turn
			if game_state[14 - row][1] == "my":
				row_nodes[14 - row].get_node("CenterContainer/Sprite2D").modulate = capture_modulate_color
				return
	else:
		if player_who_moved == "host": #host moved on clients turn
			if game_state[14 - row][1] == "my":
				row_nodes[14 -row].get_node("CenterContainer/Sprite2D").modulate = capture_modulate_color
				return
		else: #client moved on their turn
			if game_state[row][1] == "opp":
				row_nodes[row].get_node("CenterContainer/Sprite2D").modulate = capture_modulate_color
				return
		
		
	if multiplayer.is_server():
		if player_who_moved == "host": #host moved on their turn
			row_nodes[row].get_node("CenterContainer/Sprite2D").modulate = host_modulate_color
		else: #client moved on hosts turn
			row_nodes[14 - row].get_node("CenterContainer/Sprite2D").modulate = client_modulate_color
	else:
		if player_who_moved == "host": #host moved on clients turn
			row_nodes[14 -row].get_node("CenterContainer/Sprite2D").modulate = host_modulate_color
		else: #client moved on their turn
			row_nodes[row].get_node("CenterContainer/Sprite2D").modulate = client_modulate_color
			
func return_target_index(row, state, turn_amount): #this is RELATIVE
	var moves = turn_amount
	var target_index_array = [row, true, moves]
	#at the first movement, it was indeed false. however, the direction label in the message didnt mark it as such
	#indeed, at the second movement, it becomes true for some reason.
	if state[row][2] == true: #moving front
		if row + moves >= 13:
			target_index_array[0] = 24 - moves - row
			target_index_array[1] = false
		else:
			target_index_array[0] = row + moves
			target_index_array[1] = true
	else: #moving backwards
		if row - moves <= 1:
			target_index_array[0] = 1
			target_index_array[2] = row - 1
			target_index_array[1] = true
		else:
			target_index_array[0] = row - moves
			target_index_array[1] = false
			
	return target_index_array
	
func illegal_move_message(ilegal_msg):
	game_paused = true
	if ilegal_msg == 1: #cannot land on an occupied row
		message_lbl.text = "You cannot have more than one piece on the same row!"
		
		
	await get_tree().create_timer(2.0).timeout
	message_lbl.text = "It's " + client_or_host_player_name_str(whose_turn_is_it_str(), false) + "'s turn!"
	game_paused = false
		
	
var game_state_2 : Dictionary = { #THE GAME STATE IS RELATIVE. [no, my_or_opp, direction] true -> enemy base.
	1: [6, "my", true],
	2: [0, "none", true],
	3: [0, "none", true],
	4: [0, "none", true],
	5: [0, "none", true],
	6: [0, "none", true],
	7: [0, "none", true],
	8: [0, "none", true],
	9: [0, "none", true],
	10: [0, "none", true],
	11: [0, "none", true],
	12: [0, "none", true],
	13: [6, "opp", false],
	"my_captured" : 0,
	"opp_captured" : 0,
	"game_turn" : 1
}


func _on_skip_debug_btn_pressed() -> void:
	go_to_next_turn.rpc()


func _on_quit_game_btn_pressed() -> void:
	do_quit_game_btn()
	
func do_quit_game_btn():
	reset_all_variables()
	
	if Global.game_mode == 0:
		announce_disconnected_player.rpc()
		multiplayer.multiplayer_peer.close()
		multiplayer.multiplayer_peer = null
	get_tree().change_scene_to_file("res://Scenes/game_selector.tscn")

@rpc("any_peer", "call_remote", "reliable")
func announce_disconnected_player():
	opp_player_disconnected = true

func is_the_host() -> int:
	if multiplayer.is_server():
		return 0
	else:
		return 1
		
func opp_plr(num) -> int:
	if num == 0:
		return 1
	else:
		return 0
		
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
		resign_signal_bot()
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
	
#---------------------BOT FUNCTIONS---------------------------------------------------------------------------------------------------------------------------------
func resign_signal_bot():
	game_paused = true
	message_lbl.text = Global.player_name + " wants to resign!"
	await get_tree().create_timer(2.0).timeout
	message_lbl.text = "The BOT wins the game!"
	await get_tree().create_timer(2.0).timeout
	entire_screen.hide()
	pause_panel.hide()
	pause_btn.hide()
	winning_panel.show()
	entire_screen.show()
	entire_screen.modulate.a = entire_screen_fade_out
	winning_plr_lbl.text = "THE BOT WINS!"
	winning_plr_lbl.add_theme_color_override("font_color", Color(modulate_color_client_label))

func bot_turn():
	await get_tree().create_timer(2.0).timeout
	throw_sticks_animation_bot(return_random_stick_array())
	
func throw_sticks_animation_bot(my_array):
	can_throw_the_sticks = false
	game_paused = true
	
	for i in range(1, 5):
		if my_array[i - 1] == 0:
			stick_nodes[i].icon = load("res://Graphics/bul_game/stick_down.png")
		else:
			stick_nodes[i].icon = load("res://Graphics/bul_game/stick_up.png")
	
	var total_sum = 0 #SUM OF THE POINTS
	for i in range(4):
		total_sum += my_array[i]
	if total_sum == 0:
		total_sum = 5
	if Global.is_debugging == true:
		total_sum = 2
			
	message_lbl.text = client_or_host_player_name_str(whose_turn_is_it_str(), true) + " landed a " + str(total_sum) + "!"
	opp_landing_score.text = str(total_sum)
	stick_amount_turn = total_sum
	await get_tree().create_timer(2.0).timeout
		

	if check_if_can_legally_move_bot()[0]: 
		announce_cannot_move_bot(check_if_can_legally_move_bot()[0], check_if_can_legally_move_bot()[1])
	else:
		announce_cannot_move_bot(check_if_can_legally_move_bot()[0], check_if_can_legally_move_bot()[1])

func check_if_can_legally_move_bot():
	var movable_rows = []
	var there_is_no_row_that_can_move : Array = [true, true]
	for i in range(2, 14):
		if game_state[i][1] == "opp":
			movable_rows.append(i)
			
	for row in movable_rows:
		if is_my_move_legal_checker_bot(row, stick_amount_turn): #when this is LEGAL, then the array becomes false
			there_is_no_row_that_can_move[0] = false
			
	for row in movable_rows:
		for j in range(1, 6):
			if is_my_move_legal_checker_bot(row, j): #when this is LEGAL, then the array becomes false
				there_is_no_row_that_can_move[1] = false
			
	return there_is_no_row_that_can_move
	
func is_my_move_legal_checker_bot(my_row, amount_turn) -> bool:
	#you cant play on an empty row
	if (game_state[my_row][0]) == 0:
		return false
		
	#you cant play an enemy row
	if (game_state[my_row][1] == "my"):
		return false
		
	#if a piece reaches their homebase, they dont ricochet.
	var target_index_movement = return_target_index_bot(my_row, game_state, amount_turn)
	
	#cannot land on an occupied row by yourself
	#if it landed on an occupied row, that is NOT the homebase, that is MY own
	if (can_you_occupy_the_row_bot(my_row, target_index_movement[0]) and target_index_movement[0] != 13 and game_state[target_index_movement[0]][1] == "opp"):
		return false
		
	#PERFORM MOVE!
	return true
	
func return_target_index_bot(row, state, turn_amount):
	var moves = turn_amount
	var target_index_array = [row, true, moves]

	if state[row][2] == false: #moving front    # == false
		if row - moves <= 1: #row - moves <= 1
			target_index_array[0] = 4 + moves - row#4 +m -r
			target_index_array[1] = true #true
		else:
			target_index_array[0] = row - moves #row - moves
			target_index_array[1] = false #false
	else: #moving backwards  # == true
		if row + moves >= 13:   #row + moves >= 13
			target_index_array[0] = 13 #13
			target_index_array[2] = 13 - row  #13 - row
			target_index_array[1] = false #false
		else:
			target_index_array[0] = row + moves #row + moves
			target_index_array[1] = true #true
			
	return target_index_array
	
func can_you_occupy_the_row_bot(my_row, landed_row) -> bool:
	if game_state[landed_row][0] > 0:
		if my_row == landed_row: #if its landing on the same one
			return false #this is NOT illegal
		else:
			return true 
	else: #the landed row is empty
		return false

func announce_cannot_move_bot(announce_no_legal_moves : bool, is_player_blocked : bool):
	if announce_no_legal_moves:
		game_paused = true
		message_lbl.text = client_or_host_player_name_str(whose_turn_is_it_str(), true) + " has no legal moves!"
		if is_player_blocked:
			no_legal_moves[assign_int_to_host_or_client(whose_turn_is_it_str())] = true
		await get_tree().create_timer(2.0).timeout
		
		#TODO, THIS IS WHAT HAPPENS WHEN BOTH PLAYERS CANNOT MOVE
		if no_legal_moves == [true, true]:
			message_lbl.text = 'No player has legal moves left for any possible throw.'
			await get_tree().create_timer(2.0).timeout
			calculate_who_won(0)
			
		else:
			go_to_next_turn()
	else:
		no_legal_moves[assign_int_to_host_or_client(whose_turn_is_it_str())] = false
		message_lbl.text = "It's " + client_or_host_player_name_str(whose_turn_is_it_str(), false) + "'s turn!"
		bot_calculate_move()
		
func calculate_who_won_bot(losing_message : int):
	var who_won : int = 0 #0 host, #1 client, #2 DRAW
	var are_there_still_players_pieces = [false, false] #my, opp
	for i in range(1,14):
		if game_state[i][1] == "my":
			are_there_still_players_pieces[0] = true
		if game_state[i][1] == "opp":
			are_there_still_players_pieces[1] = true
			
	if are_there_still_players_pieces == [true, false]: #the host won
		who_won = 0
	elif are_there_still_players_pieces == [false, true]: #the client won
		who_won = 1
	else:
		if game_state["my_captured"] > game_state["opp_captured"]: #host won
			who_won = 0
		elif game_state["opp_captured"] > game_state["my_captured"]: #client won
			who_won = 1
		else: #DRAW
			who_won = 2
	
	if who_won == 0:
		if losing_message == 1:
			message_lbl.text = Global.player_name + " has imprisoned all of the BOT's pieces!"
		else:
			message_lbl.text = Global.player_name + " has the highest number of pieces imprisoned!"
		await get_tree().create_timer(2.0).timeout
		end_the_game_and_end_screen(who_won)
	elif who_won == 1:
		if losing_message == 1:
			message_lbl.text =  "The BOT has imprisoned all of " + Global.player_name + "'s pieces!"
		else:
			message_lbl.text = "The BOT has the highest number of pieces imprisoned!"
		await get_tree().create_timer(2.0).timeout
		end_the_game_and_end_screen(who_won)
	else:
		message_lbl.text = "Both players have the same number of pieces imprisoned."
		await get_tree().create_timer(2.0).timeout
		end_the_game_and_end_screen(who_won)

func chose_ideal_move(score_moves_array) -> int:
	var highest_index = 0
	var highest_value = -INF
	
	for subarray in score_moves_array:
		if subarray[0] > highest_value:
			highest_value = subarray[0]
			highest_index = subarray[1]
			
	return highest_index
	
func bot_calculate_move():
	var simulated_game_state = game_state.duplicate(true)
	var movable_rows = []
	var legal_moves_collection = []
	var scores_legal_moves = []
	var chosen_row : int = 0
	for i in range(2, 14):
		if game_state[i][1] == "opp":
			movable_rows.append(i)
			
	for row in movable_rows:
		if is_my_move_legal_checker_bot(row, stick_amount_turn): #when this is LEGAL, then the array becomes false
			legal_moves_collection.append(row)
	
	#BUG
	for legal_move in legal_moves_collection:
		scores_legal_moves.append([evaluate_move(legal_move, stick_amount_turn, simulated_game_state, 0), legal_move])
	#BUG
	
	scores_legal_moves.shuffle()
	chosen_row = chose_ideal_move(scores_legal_moves)
	
	prints("SCORE LEGAL MOVES", scores_legal_moves, "CHOSEN ROW", chosen_row)
	
	await get_tree().create_timer(2.0).timeout
	var target_index_movement = return_target_index_bot(chosen_row, game_state, stick_amount_turn)
	perform_move_bot(chosen_row, target_index_movement, whose_turn_is_it_str())

func evaluate_move(row_selected, roll, simulated_game_state, bot_or_plr):
	if bot_or_plr == 1:
		#10 P + 7 OWN + 3 (STACK)
		var previous_game_state = simulated_game_state.duplicate(true)
		var target_row_array = return_target_index(row_selected, previous_game_state, roll)
		var new_target_row = target_row_array[0]
		var new_target_dir = target_row_array[1]
		var new_game_state = change_game_state_my_POV_simulate(row_selected, new_target_row, new_target_dir, previous_game_state).duplicate(true)
		
		#FORMULA VARIABLES
		var opp_pieces_captured = previous_game_state[new_target_row][3].count("opp") #P   counts the no of enemy pieces in the selected row before catching
		var my_pieces_rescued
		if new_target_row == 1:
			my_pieces_rescued = 0 #MY_PIECES counts the no of my pieces in the selected row before cattching
		else:
			my_pieces_rescued = previous_game_state[new_target_row][3].count("my")
		var stacked_moved_value = 0   #STACK       
		
		#set up stacked moved var
		if previous_game_state[row_selected][3].count("opp") >= 1:
			var enemy_pieces_carried
			var my_pieces_carried
			if new_target_row == 1: #if reach the hombease, consider the stack value before moving
				enemy_pieces_carried = previous_game_state[row_selected][3].count("opp") #E
				my_pieces_carried = previous_game_state[row_selected][3].count("my") #P
			else: #if not reach homebase, consider the stack value after moving
				enemy_pieces_carried = new_game_state[new_target_row][3].count("opp") #E
				my_pieces_carried = new_game_state[new_target_row][3].count("my") #P
			var distance_traveled = (12.0 - (new_target_row - 1)) / 12.0 #FORMULA ONLY FOR THE BOT!!
			stacked_moved_value = ((2.0 * enemy_pieces_carried) + my_pieces_carried) * distance_traveled
			
		#WEIGHTS
		var opp_pieces_captured_weight = 10.0
		var my_pieces_rescued_weight = 7.0
		var stacked_moved_value_weight = 3.0
		var total_score = opp_pieces_captured_weight * opp_pieces_captured + my_pieces_rescued_weight * my_pieces_rescued + stacked_moved_value_weight * stacked_moved_value
		
		return total_score
		
	if bot_or_plr == 0: #0 is BOT
		#10 P + 7 OWN + 3 (STACK)
		var previous_game_state = simulated_game_state.duplicate(true)
		var target_row_array = return_target_index_bot(row_selected, previous_game_state, roll)
		var new_target_row = target_row_array[0]
		var new_target_dir = target_row_array[1]
		#BUG
		var new_game_state = change_game_state_opposite_POV_bot_simulate(row_selected, new_target_row, new_target_dir, previous_game_state).duplicate(true)
		#BUG
		
		#FORMULA VARIABLES
		var opp_pieces_captured = previous_game_state[new_target_row][3].count("my") #P   counts the no of enemy pieces in the selected row before catching
		var my_pieces_rescued
		if new_target_row == 13:
			my_pieces_rescued = 0 #MY_PIECES counts the no of my pieces in the selected row before cattching
		else:
			my_pieces_rescued = previous_game_state[new_target_row][3].count("opp")
		var stacked_moved_value = 0   #STACK       
		
		#set up stacked moved var
		if previous_game_state[row_selected][3].count("my") >= 1:
			var enemy_pieces_carried
			var my_pieces_carried
			if new_target_row == 13: #if reach the hombease, consider the stack value before moving
				enemy_pieces_carried = previous_game_state[row_selected][3].count("my") #E
				my_pieces_carried = previous_game_state[row_selected][3].count("opp") #P
			else: #if not reach homebase, consider the stack value after moving
				enemy_pieces_carried = new_game_state[new_target_row][3].count("my") #E
				my_pieces_carried = new_game_state[new_target_row][3].count("opp") #P
			var distance_traveled = (12.0 - (13.0 - new_target_row)) / 12.0 #FORMULA ONLY FOR THE BOT!!
			stacked_moved_value = ((2.0 * enemy_pieces_carried) + my_pieces_carried) * distance_traveled
			
		#WEIGHTS
		var opp_pieces_captured_weight = 10.0
		var my_pieces_rescued_weight = 7.0
		var stacked_moved_value_weight = 3.0
		var total_score = opp_pieces_captured_weight * opp_pieces_captured + my_pieces_rescued_weight * my_pieces_rescued + stacked_moved_value_weight * stacked_moved_value
		
		var the_player_movable_rows = []
		var the_player_legal_moves_1 = []
		var the_player_legal_moves_2 = []
		var the_player_legal_moves_3 = []
		var the_player_legal_moves_4 = []
		var the_player_legal_moves_5 = []
		var players_best_choice_1 = 0.0
		var players_best_choice_2 = 0.0
		var players_best_choice_3 = 0.0
		var players_best_choice_4 = 0.0
		var players_best_choice_5 = 0.0
		
		for i in range(2, 14):
			if new_game_state[i][1] == "my":
				the_player_movable_rows.append(i)
		for row in the_player_movable_rows:
			for i in range(1, 6):
				if is_my_move_legal_checker(row, i, new_game_state): #when this is LEGAL, then the array becomes false
					if i == 1:
						the_player_legal_moves_1.append(evaluate_move(row, i, new_game_state, 1))
					if i == 2:
						the_player_legal_moves_1.append(evaluate_move(row, i, new_game_state, 1))
					if i == 3:
						the_player_legal_moves_1.append(evaluate_move(row, i, new_game_state, 1))
					if i == 4:
						the_player_legal_moves_1.append(evaluate_move(row, i, new_game_state, 1))
					if i == 5:
						the_player_legal_moves_1.append(evaluate_move(row, i, new_game_state, 1))
					
		the_player_legal_moves_1.shuffle()
		the_player_legal_moves_2.shuffle()
		the_player_legal_moves_3.shuffle()
		the_player_legal_moves_4.shuffle()
		the_player_legal_moves_5.shuffle()
		the_player_legal_moves_1.sort_custom(func(a, b): return a > b)
		the_player_legal_moves_2.sort_custom(func(a, b): return a > b)
		the_player_legal_moves_3.sort_custom(func(a, b): return a > b)
		the_player_legal_moves_4.sort_custom(func(a, b): return a > b)
		the_player_legal_moves_5.sort_custom(func(a, b): return a > b)
		if the_player_legal_moves_1.size() >= 1:
			players_best_choice_1 = the_player_legal_moves_1[0]
		if the_player_legal_moves_2.size() >= 1:
			players_best_choice_2 = the_player_legal_moves_2[0]
		if the_player_legal_moves_3.size() >= 1:
			players_best_choice_3 = the_player_legal_moves_3[0]
		if the_player_legal_moves_4.size() >= 1:
			players_best_choice_4 = the_player_legal_moves_4[0]
		if the_player_legal_moves_5.size() >= 1:
			players_best_choice_5 = the_player_legal_moves_5[0]
			
		var weight_throw_1 = 0.25
		var weight_throw_2 = 0.375
		var weight_throw_3 = 0.25
		var weight_throw_4 = 0.0625
		var weight_throw_5 = 0.0625
			
		var player_total_score
		player_total_score = players_best_choice_1 * weight_throw_1 + players_best_choice_2 * weight_throw_2 + players_best_choice_3 * weight_throw_3 + players_best_choice_4 * weight_throw_4 + players_best_choice_5 * weight_throw_5
		
		return total_score - player_total_score

func perform_move_bot(previous_pos : int, movement_array : Array, player_who_moved : String):
	#THIS FUNCTION IS FOR MULTIPLAYER OK?
	game_paused = true
	var current_opponent_pieces_holding = return_current_opp_pieces_holding_bot(previous_pos, player_who_moved)
	var previous_direction = return_dir_up_or_down_bot(previous_pos, player_who_moved)
	var did_you_captured = return_did_you_capture_and_amount_bot(movement_array[0], player_who_moved)
	var returned_to_homebase_with_pieces = did_you_returned_to_homebase_with_pieces_bot(previous_pos, movement_array[0], player_who_moved)
	var made_a_loop = did_you_make_a_loop_bot(previous_pos, movement_array, player_who_moved)
	#[false, 0, 0]
	#HIGHLIGHT THE ROW
	modulate_row_bot(movement_array[0], player_who_moved, previous_pos, movement_array)

	#UPDATE_THE_GAME_STATE
	await update_game_state_bot(previous_pos, movement_array, player_who_moved)
	set_up_the_board(game_state)
	
	var new_direction = return_dir_up_or_down_bot(movement_array[0], player_who_moved)
	
	#captured
	if did_you_captured[0]:
		message_lbl.text = "The BOT captured " + str(did_you_captured[1]) + " " + return_plural_pieces(did_you_captured[1]) + " from " + Global.player_name + "!"
	
	#returned to homebase
	elif returned_to_homebase_with_pieces[0]:
		if returned_to_homebase_with_pieces[1] > 0: #returned and captured
			message_lbl.text = "The BOT imprisoned " + str(current_opponent_pieces_holding) + " " + return_plural_pieces(current_opponent_pieces_holding) + "!"
		else: #didnt capture
			message_lbl.text = "The BOT returned a piece to their home base."
			
	else:
		if made_a_loop and made_a_loop[1] != 0:
			message_lbl.text = "The BOT moved " + str(made_a_loop[1]) + " " + return_plural_rows(made_a_loop[1]) + " " + previous_direction + " and " + str(made_a_loop[2]) + " " + return_plural_rows(made_a_loop[2]) + " " + return_opp_dir(previous_direction) + "!"
		else:
			message_lbl.text = "The BOT moved " + str(movement_array[2]) + " " + return_plural_rows(movement_array[2]) + " " + new_direction + "!"
	
	await get_tree().create_timer(2.0).timeout
	
	reset_modulate_rows()
	
	
	#CHECK IF THE OTHER PLAYER HAS NO PIECES LEFT
	if player_has_no_pieces_left_bot(player_who_moved):
		calculate_who_won_bot(1)
		return
		
	
	#GO TO NEXT TURN
	go_to_next_turn()
	
func return_current_opp_pieces_holding_bot(previous_pos, player_who_moved) -> int:
	var opp_pieces : int = 0
	opp_pieces = game_state[previous_pos][3].count("my")
	return opp_pieces

func return_dir_up_or_down_bot(row, player_who_moved) -> String:
	var new_dir : bool
	new_dir = game_state[row][2]
	if new_dir:
		return "up"
	else:
		return "down"
		
func return_did_you_capture_and_amount_bot(row, player_who_moved) -> Array:
	var return_arr = [false, 0]
	if game_state[row][1] == "my":
		return_arr[0] = true
		return_arr[1] = game_state[row][3].count("my")
	return return_arr

func did_you_returned_to_homebase_with_pieces_bot(previous_pos, row, player_who_moved) -> Array:
	var return_arr = [false, 0]
	if row == 13:
		return_arr[0] = true
		return_arr[1] = game_state[previous_pos][3].count("my")
	return return_arr

func did_you_make_a_loop_bot(previous_pos : int, movement_array : Array, player_who_moved : String) -> Array:
	#this is not updated
	var new_dir : bool = movement_array[1]
	var moves_taken : int = movement_array[2]
	var new_row : int = movement_array[0]
	var return_arr : Array = [false, 0, 0] #changed_dir?, movement up, movement down
	if game_state[previous_pos][2] != new_dir:
		return_arr[1] = previous_pos - 2
		return_arr[2] = moves_taken - return_arr[1]
	return return_arr
	
func update_game_state_bot(previous_pos, movement_array, player_who_moved):
	#MUST TRANSLATE. every parameter is in the POV of the one who made the move.

	#previous pos is the row they clicked. movement_array[0] the row they landed. [1] the ownership. [2] the dir.
	var new_row_moved = movement_array[0]
	var new_dir = movement_array[1]
	var no_rows_moved = movement_array[2]
	await change_game_state_opposite_POV_bot(previous_pos, new_row_moved, new_dir)
	
func change_game_state_opposite_POV_bot(previous_pos, new_row_moved, new_dir):
	var stack_amount = 0
	var stacked_strings = []
	
	if previous_pos == 13: #they just left the homebase
		stacked_strings = ["opp"]
		stack_amount = 1
		game_state[previous_pos][0] -= 1
		game_state[previous_pos][1] = "opp"
		game_state[previous_pos][2] = false
		game_state[previous_pos][3].pop_back()
	else:
		stacked_strings = game_state[previous_pos][3]
		stack_amount = game_state[previous_pos][0]
		game_state[previous_pos][0] = 0
		game_state[previous_pos][1] = "none"
		game_state[previous_pos][2] = true
		game_state[previous_pos][3] = []
		

	if new_row_moved == 13: #the homebase stays the homebase even when empty
		game_state[new_row_moved][0] += stacked_strings.count("opp")
		game_state[new_row_moved][1] = "opp"
		game_state[new_row_moved][2] = false
		for i in range(stacked_strings.count("opp")):
			game_state[new_row_moved][3].append("opp")
		game_state["opp_captured"] += stacked_strings.count("my")
		
	elif game_state[new_row_moved][0] > 0: #they catched it
		game_state[new_row_moved][1] = "opp"
		game_state[new_row_moved][3].append_array(stacked_strings)
		game_state[new_row_moved][0] += stack_amount
		game_state[new_row_moved][2] = true
			
	else: #simply landed on it
		game_state[new_row_moved][3].append_array(stacked_strings)
		game_state[new_row_moved][0] += stack_amount
		game_state[new_row_moved][1] = "opp"
		game_state[new_row_moved][2] = new_dir
		
func change_game_state_opposite_POV_bot_simulate(previous_pos, new_row_moved, new_dir, previous_game_state) -> Dictionary:
	var new_game_state = previous_game_state.duplicate(true)
	var stack_amount = 0
	var stacked_strings = []
	
	if previous_pos == 13: #they just left the homebase
		stacked_strings = ["opp"]
		stack_amount = 1
		new_game_state[previous_pos][0] -= 1
		new_game_state[previous_pos][1] = "opp"
		new_game_state[previous_pos][2] = false
		new_game_state[previous_pos][3].pop_back()
	else:
		stacked_strings = new_game_state[previous_pos][3]
		stack_amount = new_game_state[previous_pos][0]
		new_game_state[previous_pos][0] = 0
		new_game_state[previous_pos][1] = "none"
		new_game_state[previous_pos][2] = true
		new_game_state[previous_pos][3] = []
		

	if new_row_moved == 13: #the homebase stays the homebase even when empty
		new_game_state[new_row_moved][0] += stacked_strings.count("opp")
		new_game_state[new_row_moved][1] = "opp"
		new_game_state[new_row_moved][2] = false
		for i in range(stacked_strings.count("opp")):
			new_game_state[new_row_moved][3].append("opp")
		new_game_state["opp_captured"] += stacked_strings.count("my")
		
	elif new_game_state[new_row_moved][0] > 0: #they catched it
		new_game_state[new_row_moved][1] = "opp"
		new_game_state[new_row_moved][3].append_array(stacked_strings)
		new_game_state[new_row_moved][0] += stack_amount
		new_game_state[new_row_moved][2] = true
			
	else: #simply landed on it
		new_game_state[new_row_moved][3].append_array(stacked_strings)
		new_game_state[new_row_moved][0] += stack_amount
		new_game_state[new_row_moved][1] = "opp"
		new_game_state[new_row_moved][2] = new_dir
		
	return new_game_state
	
func change_game_state_my_POV_simulate(previous_pos, new_row_moved, new_dir, state) -> Dictionary:
	var stack_amount = 0
	var stacked_strings = []
	var new_game_state = state.duplicate(true)
	
	if previous_pos == 1: #they just left the homebase
		stacked_strings = ["my"]
		stack_amount = 1
		new_game_state[previous_pos][0] -= 1
		new_game_state[previous_pos][1] = "my"
		new_game_state[previous_pos][2] = true
		new_game_state[previous_pos][3].pop_back()
	else:
		stacked_strings = new_game_state[previous_pos][3]
		stack_amount = new_game_state[previous_pos][0]
		new_game_state[previous_pos][0] = 0
		new_game_state[previous_pos][1] = "none"
		new_game_state[previous_pos][2] = true
		new_game_state[previous_pos][3] = []
		
	if new_row_moved == 1: #the homebase stays the homebase even when empty
		new_game_state[new_row_moved][0] += stacked_strings.count("my")
		new_game_state[new_row_moved][1] = "my"
		new_game_state[new_row_moved][2] = true
		for i in range(stacked_strings.count("my")):
			new_game_state[new_row_moved][3].append("my")
		new_game_state["my_captured"] += stacked_strings.count("opp")
		
	elif new_game_state[new_row_moved][0] > 0: #they catched it
		new_game_state[new_row_moved][1] = "my"
		new_game_state[new_row_moved][3].append_array(stacked_strings)
		new_game_state[new_row_moved][0] += stack_amount
		new_game_state[new_row_moved][2] = false
			
	else: #simply landed on it
		new_game_state[new_row_moved][3].append_array(stacked_strings)
		new_game_state[new_row_moved][0] += stack_amount
		new_game_state[new_row_moved][1] = "my"
		new_game_state[new_row_moved][2] = new_dir
		
	return new_game_state
		
func player_has_no_pieces_left_bot(player_who_moved) -> bool:
	var pieces_on_board : int = 0

	for i in range(1,14):
		if game_state[i][1] == "my":
			pieces_on_board += game_state[i][3].count("my")
	if pieces_on_board == 0:
		return true

	return false
	
func modulate_row_bot(row, player_who_moved, previous_pos, movement_array):

	if game_state[row][1] == "my":
		row_nodes[row].get_node("CenterContainer/Sprite2D").modulate = capture_modulate_color
		return
		
	row_nodes[row].get_node("CenterContainer/Sprite2D").modulate = client_modulate_color




func _on_debug_1_btn_pressed() -> void:
	throw_sticks_animation([1, 0, 0, 0], return_random_int_0_to_1())


func _on_debug_2_btn_pressed() -> void:
	throw_sticks_animation([1, 1, 0, 0], return_random_int_0_to_1())


func _on_debug_3_btn_pressed() -> void:
	throw_sticks_animation([1, 1, 1, 0], return_random_int_0_to_1())


func _on_debug_4_btn_pressed() -> void:
	throw_sticks_animation([1, 1, 1, 1], return_random_int_0_to_1())


func _on_debug_5_btn_pressed() -> void:
	throw_sticks_animation([0, 0, 0, 0], return_random_int_0_to_1())
