extends Node

var player_name : String = "Player 1"
var game_mode : int = 0 #O IS ONLINE, 1 IS BOT
var playing_game : int = 0
var players :Array[String] = ["", ""]
var players_game_modes : Array = [0, 0]
var is_debugging : bool = false #ORIGIANL PROPORTION WAS 720 X 1280

var list_of_available_games = [
	"Adjiboto",
	"Bul",
	"Romavoa"
]

var game_dictionary : Dictionary = {
	"Adjiboto" : {
		"period": ["Modern"],
		"region": ["America"],
		"category": ["Board", "Sow", "Two rows"],
	},
	"Bul" : {
		"period": ["Modern"],
		"region": ["America"],
		"category": ["Board", "War", "Replacement", "Eliminate", "All"],
	},
	"Romavoa" : {
		"period": ["Modern"],
		"region": ["America"],
		"category": ["Board", "Race"],
	}
}

var period_index : Dictionary = {
	1: "Ancient",
	2: "Medieval",
	3: "Modern"
}

var region_index : Dictionary = {
	1: "Africa",
	2: "America",
	3: "Asia",
	4: "Australia and NZ",
	5: "Caribbean",
	6: "Europe",
	7: "Melanesia",
	8: "Micronesia",
	9: "Polynesia"
}

var category_index : Dictionary = {
	1: "Board",
	2: "Hunt",
	3: "Race",
	4: "Sow",
	5: "Space",
	6: "War",
	7: "Math",
	8: "Puzzle",
	9: "Reconstruction"
}

var game_names : Dictionary = {
	1: "Adjiboto",
	2: "Bul",
	3: "Romavoa"
}

var game_rules : Dictionary = {
	1: "It is played on a 2x5 board with 10 stones in each hole. Each player has a store called boto at their right hand and five corresponding holes in front of them.

It is only permitted to play a hole with at least two stones.

Each turn a player distributes the contents of one of their five holes, except one stone that remains inside, one by one, in consecutive holes in an anti-clockwise direction.

If the last stone ends in a hole preceding a hole containing one, three, or five stones, these stones are captured and put into the player's boto. Any subsequent holes also containing one, three, or five stones are captured, until a hole is reached that does not have one of these numbers of stones. The exception to this is in the first move when no captures are made.

OPENING PHASE:
In the first ten turns, each player must play each of their five holes in any order.

WINNING CONDITION:
A player wins when their opponent can no longer play on their turn (none of their holes has more than one stone). However, if the opponent can refill all of their holes with ten stones with the stones they have captured, the game ends in a draw. (For example, if an opponent has captured 45 stones and each of their holes has one stone each, the game ends in a draw).

REFERENCE FOR THE GAME RULES:
-90. Adjiboto, an African Game of the Bush-Negroes of Dutch Guiana (Melville J. Herskovits, Vol. 29 (Jul., 1929), pp. 122-127)
",
2: "It is played on a track with 13 rows, with a home base at either end. Each player has 6 pieces of their own color, initially placed in their respective home bases. Four sticks are used as dice, each with one painted side. The score is determined by the number of sticks facing up, with 4 sticks facing down counting as 5.

RULES:
At the beginning, each player throws the sticks, and the higher scorer throws again to begin the game. In the event of a tie, the starting player is chosen randomly. The players then take turns throwing alternately.

On their turn, a player moves one of their pieces the number of spaces indicated by their throw. They must not move a piece onto a space already occupied by one of their own pieces.

CAPTURING PIECES:
A player may move a piece forwards onto a row occupied by an enemy piece; the latter is captured and is then moved backwards towards the capturing player's home base. Upon reaching it (an exact throw is not required), the capturing player's piece returns to the home base, while the captured piece is imprisoned. Once imprisoned, a piece is out of the game.

If a player moves a piece onto a row occupied by an enemy piece that has captured one of their own pieces, the player's piece is placed on top of the stack, and the whole stack reverses direction towards the new piece's home base. 

Possession of the stack may change sides several times before it eventually reaches one of the players' home bases. A stack may capture a single piece or another stack. Upon reaching a home base, the top piece and all other pieces of the same color are returned to their respective player, while the captured pieces are imprisoned. 

RETURNING HOME:
A piece cannot enter the opponent's home base. If it reaches the far end of the track without incident, it reverses direction and begins moving towards its own home base. Upon reaching it (an exact throw is not required), the piece returns to its home base. Pieces that return to their home base are not out of the game and may be moved again.

WINNING CONDITION:
When a player has no legal moves, their turn is skipped. A player is considered 'blocked' if no possible throw would allow them to make a legal move. If both players are blocked, the game ends, and the player with the highest number of imprisoned pieces wins the game. A tie is possible. 

The game normally ends when a player captures all of their opponent's pieces.

REFERENCE FOR THE GAME RULES:
-Board and Table Games From Many Civilizations. Vol. I. 2nd ed by Bell, R. C. pp. 89–90.
-https://youtu.be/rQ0u30oAeLU?si=LampmBSP1wqsTYDK",
3: "It is played by two players, each controlling two pieces, on a board consisting of 36 holes arranged in a square, with a gap in the middle of each side. Two paths, each containing five holes, are positioned outside two opposite corners of the board and serve as the players' starting and finishing paths.

Movement is determined by throwing four specially marked sticks. Each stick has one marked side and is assigned a different numerical value: Star, 4; Ring, 6; X, 14; and Double Arrow, 15. If all four marked sides face up, the result is 5; if three face up, it is 3; if two face up, it is 2; and if none face up, it is 10. A throw of 14 may alternatively be counted as 1, at the player's discretion.

Players take turns throwing the sticks and moving their pieces according to the resulting values. Each player's pieces enter the board through their respective starting path and travel in opposite directions around the main board. After completing a circuit, they return along the same path through which they entered, eventually moving off the board. Each piece moves independently, and a player may have both of their pieces occupying the same hole simultaneously. A second piece must not be entered into the board until the first one leaves the first five holes.

If a player's piece lands on a hole occupied by an opponent's piece, the opponent's piece is captured and removed from the board. The captured piece must then re-enter the game through its own starting path. Additionally, on the final side of the rectangular route, immediately before completing a circuit of the board, only throws of 1, 2, or 3 are permitted. To remove a piece from the board, a player must obtain an exact throw corresponding to the number of spaces remaining along its exit path.

The objective is to successfully move both pieces around the board and remove them through their respective finishing paths. The first player to remove both of their pieces wins the game.

REFERENCE FOR THE GAME RULES:
-https://ludii.games/details.php?keyword=Romavoa
-https://youtu.be/YXzlzgnnkmo?si=-Q5JUNUDadwBTHWg"
}

var game_history : Dictionary = {
	1: "Adjiboto ('pebble boat') is a mancala-style game played by the Saramaccans, a tribe of Bush-Negroes formed by escaped slaves, who live in the upper Saramacca river in Surinam. The game was first observed in the early twentieth century in Beidotti village, and it resembles mancala games known in Benin, West Africa.

The game is used to entertain the dead during the ten-day period preceding burial in the kre wosu, or house of mourning. The play is only carried out during the daylight hours because in the night the yorkas, or ghosts of the dead, would come and eventually carry away spritis.

The boards are only carved by old widowed men. They are made in two shapes, those having straight tops, and those in which the tops are curved. A village should have both types, so that if a person was fond of one kind of board dies, the people can play for a time on the other and there will be a lessened danger of his ghost coming to play with them. Although the Bush-Negroes are fine wood-carvers, the Saramacca boards are of the roughest. This is because of the sacred character of the game which is not one which can be hurried in playing. It must entail some effort and even pain to bring it to perfection.

REFERENCE FOR THE GAME HISTORY:
-https://mancala.fandom.com/wiki/Adji-boto",
2: "Bul (also called Puluc) is a running-fight board game originating in Mesoamerica, and is known particularly among several of the Maya peoples of Belize and the Guatemalan highlands. It is uncertain whether this game dates back to the pre-Columbian Maya civilization, or whether it developed in the post-colonial era after the arrival of the Spanish conquistadores.

Historically, Bul was played with grains of corn instead of sticks. It was observed being played during the Vigil of the Maize, a traditional ceremony held the night before planting corn. After prayers and incense offerings to the Gods of the Earth and Wood, the men prepared a game board by arranging corn kernels in a straight line. They collected small twigs, stems, and pieces of grass as playing pieces, and blackened one side of four corn kernels to use as dice. Two teams then played Bul along the corn track.

The game lasted more than three hours and was accompanied by traditional cocoa, laughter, and enthusiastic shouting. Although it appeared to be a war game, winning was not important. Rather, playing Bul was considered a ritual obligation and formed part of the farmers' prayers for a prosperous corn harvest. The game's purpose was to surround the corn with joyfulness before it was planted, symbolically anticipating the happiness of a successful harvest. Consequently, Bul served as a communal activity that connected recreation, agricultural prosperity, and Maya religious traditions.

However, the tradition was already declining: only Catholic Maya communities in Belize continued maintaining the Vigil of the Maize, and Bul was gradually disappearing alongside it.

REFERENCE FOR THE GAME HISTORY:
-Verbeeck, Lieve. (1998). “Bul: A Patolli Game in Maya Lowland.” Board Games Studies, 1, 82–100.
-https://en.wikipedia.org/wiki/Bul_(game)",
3: "Romavoa (also called Quince) is a traditional board game of the Rarámuri (Tarahumara) people, an Indigenous people of northern Mexico, particularly the Sierra Madre Occidental region in the state of Chihuahua.

 Its existence has been documented since at least the late eighteenth century, although its origins likely predate the earliest historical records. Traditionally played using four specially marked wooden sticks as dice, the game has been passed down through generations as part of Rarámuri recreational and social life. Beyond its value as entertainment, Romavóa reflects aspects of the community's traditional mathematical knowledge, including counting, numerical operations, and strategic decision-making. The game also provides insight into the cultural practices and forms of recreation developed by Indigenous communities in the Americas. In recent decades, efforts have been made to preserve and promote Romavóa among younger generations, as changing lifestyles have contributed to the decline of some traditional games. Its continued practice therefore represents not only the preservation of an ancestral pastime but also the transmission of Rarámuri cultural identity and knowledge.

REFERENCE FOR THE GAME HISTORY:
-Lumholtz, Carl (1902). El México desconocido, Volume I. Instituto Nacional Indigenista (reprinted edition).
-Bennett, Wendell C., and Robert M. Zingg (1935). The Tarahumara: An Indian Tribe of Northern Mexico."
}

#1 - ADJIBOTO
func after_leaving_a_game():
	playing_game = 0
	
