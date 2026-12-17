# Traditional Games Hub

<img width="1179" height="542" alt="image" src="https://github.com/user-attachments/assets/8ba65b85-1eea-4f2f-8b22-9341be099e89" />

Welcome to Traditional Games Hub. As its name implies, this is a webapp designed to be a hub for playing distinct and diverse not-so-popular traditional games around the globe. <br> <br> The webapp counts with two main gamemodes: Bot and Multiplayer. Currently, there are three traditional games available: Romavoa, Adjiboto, and Bul. <br> 
[You can download it here](https://yohan-xx.itch.io/traditional-games-hub)<br>
(<i>NOTE</i>: I submitted this project to Crossroads, a Hack Club event.)<br><br>
<strong>INSPIRATION</strong> <br>
When I visited Chile, I discovered a traditional game from the Mapuche people called Komikan. The game sparked my interest, but when I arrived at my home country and looked it up online, there wasn't much information available, and no way to play it online. That's when I realized that a lot of traditional games are not very known to the public, and the people who originally play it may have no accurate and reliable way to play it online. That's why I wanted to make this web app: not only does it provide a way to play various games online, but also includes precise data, information, and distinct gameplay modes, expanding on the already established games.

# Features

<strong>SETTINGS</strong> <br>

<img width="394" height="497" alt="image" src="https://github.com/user-attachments/assets/ad7595a9-128c-4954-8533-15078658e6d0" />
<img width="713" height="893" alt="image" src="https://github.com/user-attachments/assets/27b9bd26-0432-4c9f-9750-e5193feffcb2" />



Before choosing the game to play, the app offers a search bar with different sorting categories: Period (Ancient, Medieval, and Modern), Region, and Category (Board, Hunt, Race, Sow, etc...). In addition, there's an option to see the description of the game. Apart from learning the rules, you can also see the game history and learn more about the culture behind it. All sources are listted. Most of the information is taken from LudiiGames, a big database of traditional games.

<strong>GAME MODES</strong> <br>

<img width="221" height="347" alt="image" src="https://github.com/user-attachments/assets/93eec2ac-2b6a-4122-8495-1f28dbc3b02f" />

The app offers two game modes: Multiplayer and Bot. (Note: Bot mode is currently not available for Romavoa).
The multiplayer mode works by hosting a room and sharing your IP address. Currently, both players need to share the same network to be able to play. I am hoping to fix this in the future.

The Bot mode is an algorithmn which decides which move is the best to make based on certain parameters, such as the current position of the game and what would your best move be after the bot, calculated using the same algorithmn. This is formally known as a "Depth 2 Bot". How it works is it asigns a score for a move on a certain position for each of the bot's possible moves and substracts the player's corresponding best possible score. The final result is the score for the possible move.


<strong>GAME SETTINGS</strong> <br>

<img width="231" height="406" alt="image" src="https://github.com/user-attachments/assets/80478dc3-28d7-4c6b-a58e-facaa379e505" />

Each games counts with a 'Pause Button UI' which allows the user to quit and resign. Players can configure their player name in the settings panel at the starting screen of the web app. All games also feature a label displaying the current turn. 

# Development Process

This was an interesting project to make as I do not have experience making a multiplayer game in Godot. GIven the nature of turn-based board games, making a multiplayer game of this style was simpler than it might look at first. @rpc is a feature that allows a user to send a function to the other player, and they may choose to run the function on both ends, or only on the other player's end. Given the turn-based nature of all the games, this makes it extremely easy to communicate information between the players, as you can essentially do anything inside a function (declare variables, update the game state, etc...). One challenge I faced was that I wanted both players to have a 'main player interface'. That is, there was no common interface for the board: both players would see the board facing them. Dealing with these different POVs turned out to make my code pretty redundant and annoying to make, so eventually I settled for a common interface. I'm aware my code is still pretty redundant, as I essentially duplicated my code for a lot of the bot's gameplay functions. However, making the code for the bot turned out to be pretty fun, as it was my first time developing an 'AI' of some sorts.

Also I didn't spend much time making the UI as the fun part, and most importantly, the learning part of making the project was essentially translating the game's mechanics into a playable online version, so sorry if it may feel 'cheap'. I tried to compensate this by adding custom in-game UI (maybe except for Adjiboto).

# Running Locally

You can simply go to the itch link above, download the game's contents, extract the ZIP, and then open the `trad-games-hub` file. Additionally, you may clone the repository using `https://github.com/LeYohan-rgb/trad-games-hub.git` in the file of your choice. Then, open Godot (Ideally 4.7) and import the project selecting the `project.godot` file.

# Credits

Flaticon<br>
Joue le jeu (Youtube)<br>
LudiiGames<br>


# TODO List

<ul>
    <li>Add a Bot mode for Romavoa</li>
    <li>Make a prettier UI</li>
    <li>Find a way to make the game playable on the browser</li>
</ul>

# AI Disclosure

I spent the first hour learning how to code using online multiplayer functions (_on_server_disconnected, @rpc, hosting a room, joining a room, etc) to get used to program the games. After I learned all of these functions, however, AI usage was practically minimal as all the code logic was implemented by myself. After the initial stage, I only used it for some debugging, some advanced coding tricks I didn't know about (like using %d inside a string), and polishing some of the game's descriptions to make them look more professional.
