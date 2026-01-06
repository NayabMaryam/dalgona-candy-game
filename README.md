# 🍬 Dalgona Candy Game (Bash)

A **terminal-based Dalgona Candy guessing game** inspired by *Squid Game*, developed using **Bash scripting**.  
The game uses **ASCII art**, **timed input**, and **multiple game modes** to make learning shell scripting fun and interactive.

---

## 🎮 Game Modes

### 1️⃣ Single Player Mode
- Guess the randomly generated shape
- 3 attempts allowed
- Difficulty levels:
  - Easy (8 seconds)
  - Medium (6 seconds)
  - Hard (4 seconds)

### 2️⃣ Computer VS Player Mode
- Player and computer both guess the shape
- 3 rounds
- Each correct guess earns 10 points

### 3️⃣ Player VS Player Mode
- Two players compete against each other
- 3 rounds
- Timed guesses (5 seconds)

---

## 🔺 Shapes Used

- 🔴 Circle  
- ⭐ Star  
- 🔺 Triangle  
- ☂ Umbrella  

All shapes are displayed using **ASCII art** in the terminal.

---

## 🛠️ Technologies Used

- **Bash / Shell Scripting**
- **Linux Terminal / Git Bash**
- ANSI Escape Codes (for colors & styling)

---

## 📸 Screenshots

> Below are screenshots from the game:

![Main Menu](screenshots/menu.png)
![Single Player Mode](screenshots/single_player.png)
![Game Over Screen](screenshots/game_over.png)

*(Make sure image names and paths match exactly)*

---

## ▶️ How to Run the Game

### On Linux / WSL / Git Bash

```bash
chmod +x dalgona_game.sh
./dalgona_game.sh
