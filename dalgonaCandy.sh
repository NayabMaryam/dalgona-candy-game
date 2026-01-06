#!/bin/bash

#Random Shape Selection: A function randomly selects a shape from an array 
ShapesArray=("Circle" "Star" "Umbrella" "Triangle")

# ASCII Art Shapes Used in the Game 

Circle() 
{
  echo -e "${CYAN}"
  echo "   ***   "
  echo " *     * "
  echo "*       *"
  echo "*       *"
  echo " *     * "
  echo "   ***   "
  echo -e "${RESET}"
}

Star() 
{
 echo -e "${GREEN}"
  echo "   *   " 
  echo "  * *  "  
  echo " * * * "
  echo "* * * *" 
  echo " * * * "
  echo "  * *  " 
  echo "   *   " 
  echo -e "${RESET}"
}

Triangle() 
{ 
  echo -e "${YELLOW}"
  echo "    /\     "
  echo "   /  \    "
  echo "  /    \   "
  echo " /      \  "
  echo "/________\  "
  echo -e "${RESET}"
}

Umbrella() 
{
  echo -e "${BLUE}"
  echo "  *****  "   
  echo " ******* "  
  echo "   ***   "   
  echo "    |    "   
  echo "    |    "
  echo -e "${RESET}"
}


StartGame() 
{
  clear
  echo -e "${BG_GREEN}${YELLOW}\n\t\t\t---------------------------"
  echo -e "\t\t\t|    DALGONA CANDY GAME   |"
  echo -e "\t\t\t---------------------------${RESET}"
  
  echo -e "${CYAN}\n🏆 Welcome to the Dalgona Challenge! ${RESET}" 
  echo -e "\n🎮 Game Modes:"
  echo -e "${BG_YELLOW}${WHITE} 1. Single Player Mode ${RESET}"
  echo -e "${BG_BLUE}${WHITE} 2. Computer VS Player Mode ${RESET}"
  echo -e "${BG_GREEN}${WHITE} 3. Player VS Player Mode ${RESET}"
  echo -e "${BG_RED}${WHITE} 4. Exit ${RESET}"
  
  read -p "🚀 Enter your choice (1/2/3/4): " wayout
  echo -e "${RESET}"

  if [ "$wayout" -eq 1 ]; then
     Singleplayer
  elif [ "$wayout" -eq 2 ]; then 
     computerVsPlayer
  elif [ "$wayout" -eq 3 ]; then 
     PlayerVsPlayer
  else
     echo -e "\n${RED}\t\t\t----------- Exiting ---------${RESET}\n"
  fi
}

Generateshape()
{
#random generation function
   echo -e "\nGenerating a random shape... "
   random_index=$((RANDOM % ${#ShapesArray[@]}))
   selected_shape=${ShapesArray[$random_index]}
#show the shape that random function generated
   echo -e "\nHere is your challenge shape:" 
#using condtional logic if else i generate the images according to random function generated
   if [ $selected_shape = "Circle" ]
   then
     Circle
   elif [ $selected_shape = "Star" ]
   then
     Star
   elif [ $selected_shape = "Umbrella" ]
   then
     Umbrella
   else
     Triangle
   fi
}
#--------------------------
#Single Player Mode Rules |
#--------------------------
Singleplayer() 
{
  echo -e "${BG_CYAN}${BLACK}\n\t\t\t ==========================="
  echo -e "\t\t\t |    SINGLE PLAYER MODE   |"
  echo -e "\t\t\t ===========================${RESET}"
  echo -e "${BG_YELLOW}${BLACK}\n\t\t\t============================"
  echo -e "\t\t\t|        GAME RULES        |"
  echo -e "\t\t\t============================${RESET}"
  echo -e "${CYAN}\n1️⃣  Guess the shape name (🔴 Circle, ⭐ Star, 🔺 Triangle, ☂ Umbrella) by writing it in full."
  echo -e "2️⃣  You have three attempts to guess correctly.${RESET}\n"

  echo -e "${BG_RED}${WHITE}\n\t\t\t============================"
  echo -e "\t\t\t|      DIFFICULTY LEVELS   |"
  echo -e "\t\t\t============================${RESET}"

  echo -e "\n\t${BG_GREEN}${BLACK} 1. Easy (8 sec)  ${RESET}\t${BG_BLUE}${WHITE} 2. Medium (6 sec)  ${RESET}\t${BG_YELLOW}${BLACK} 3. Hard (4 sec)  ${RESET}\n"

  read -p "Enter your choice (1/2/3): " selectoption
  echo -e "\n\n${BG_CYAN}${BLACK}\t\t🎮-------- GAME START --------🎮${RESET}\n\n"

  # Function to generate shape
  Generateshape 

  inputshape=""
  score=0
  count=0

  while true; do
    echo -e "${BG_YELLOW}${WHITE}"
    if [ "$selectoption" -eq 1 ]; then 
      read -p "⏳ Enter the shape name: " -t 8 inputshape
    elif [ "$selectoption" -eq 2 ]; then
      read -p "⏳ Enter the shape name: " -t 6 inputshape
    else
      read -p "⏳ Enter the shape name: " -t 4 inputshape
    fi

    echo -e "${RESET}\n"

    if [ "$inputshape" == "$selected_shape" ]; then
      echo -e "${GREEN}🎉 Correct! You have successfully identified the shape! You earn 10 points.${RESET}"
      score=$((score + 10))
      break
    elif [ -z "$inputshape" ]; then
      count=$((count + 1))
      leftattempts=$((3 - count))
      echo -e "${RED}⌛ Time’s up! You failed to enter the shape name in time."
      echo -e "The correct answer was: ${selected_shape}${RESET}"
    else
      count=$((count + 1))
      leftattempts=$((3 - count))
      echo -e "${RED}😢 Wrong guess! Attempts left: $leftattempts${RESET}"
    fi

    if [ "$leftattempts" -le 0 ]; then
      echo -e "\n${BG_RED}${WHITE}\t\t\t---------- GAME OVER ----------${RESET}\n"
      break
    fi
  done

  echo -e "\n${YELLOW}🏆 Your final score: $score${RESET}\n"
}

#------------------------------
#Computer VS Player Mode Rules |
#-------------------------------
computerVsPlayer() 
{
  echo -e "${BG_BLUE}${BLACK}\n\t\t\t============================="
  echo -e "\t\t\t|  COMPUTER VS PLAYER MODE  |"
  echo -e "\t\t\t=============================${RESET}"
  echo -e "${BG_YELLOW}${BLACK}\n\t\t\t============================"
  echo -e "\t\t\t|        GAME RULES        |"
  echo -e "\t\t\t============================${RESET}"
  
  echo -e "${CYAN}\n1️⃣  Guess the shape name (🔴 Circle, ⭐ Star, 🔺 Triangle, ☂ Umbrella) by writing it in full."
  echo -e "2️⃣  The player or computer who scores the most will win the game."
  echo -e "3️⃣  You have only 5 seconds to guess. ⏳${RESET}"
  
  echo -e "\n\n${BG_CYAN}${BLACK}\t\t\t🎮-------- GAME START --------🎮${RESET}\n\n"

  inputshape=""
  score=0
  rounds=0
  comp_score=0
  player_score=0

  while true; do
    # Count the number of rounds (set to 3)
    rounds=$((rounds + 1))
    
    echo -e "${BG_ORANGE}${BLACK}\n\t\t\t===================="
    echo -e "\t\t\t|      ROUND #$rounds    |"
    echo -e "\t\t\t====================${RESET}"
    echo -e "\t\t\t      🎯 Go!\n"

    Generateshape
    
    echo -e "${BG_CYAN}${WHITE}"
    read -p "⏳ Enter the shape name: " -t 5 inputshape 
    echo -e "${RESET}\n"

    # Computer makes a random guess
    comp_guess_index=$((RANDOM % ${#ShapesArray[@]}))
    comp_guess=${ShapesArray[$comp_guess_index]}
    
    echo -e "🤖 Computer guessed: ${YELLOW}$comp_guess${RESET}"

    if [ "$inputshape" == "$selected_shape" ] && [ "$comp_guess" == "$selected_shape" ]; then
      echo -e "${BLUE}🎉 Both you and the computer guessed correctly! It's a tie!${RESET}"
    elif [ "$inputshape" == "$selected_shape" ]; then
      echo -e "${GREEN}✅ Correct! You win this round!${RESET}"
      player_score=$((player_score + 10))
    elif [ "$comp_guess" == "$selected_shape" ]; then
      echo -e "${RED}🤖 The computer guessed correctly! Computer wins this round!${RESET}"
      comp_score=$((comp_score + 10))
    else
      echo -e "${RED}❌ Both failed! The correct answer was: $selected_shape${RESET}"
    fi

    if [ "$rounds" -ge 3 ]; then
      echo -e "\n${BG_RED}${WHITE}\t\t\t---------- GAME OVER ----------${RESET}\n"
      break
    fi
  done

  echo -e "\n${BG_YELLOW}${BLACK}🏆 Final Scores: You: $player_score | Computer: $comp_score ${RESET}"

  if [ "$player_score" -gt "$comp_score" ]; then
    echo -e "${GREEN}🎉 Congratulations! You won the game!${RESET}"
  elif [ "$player_score" -lt "$comp_score" ]; then
    echo -e "${RED}🤖 The computer wins! Better luck next time!${RESET}"
  else
    echo -e "${BLUE}🤝 It's a tie! Well played!${RESET}"
  fi
}

#----------------------------
#Player VS Player Mode Rules|
#----------------------------
PlayerVsPlayer() {
  echo -e "${BG_YELLOW}${BLACK}\n\t\t\t============================"
  echo -e "\t\t\t|  PLAYER VS PLAYER MODE   |"
  echo -e "\t\t\t============================${RESET}"
  
  echo -e "${CYAN}\n1️⃣  Guess the shape name (🔴 Circle, ⭐ Star, 🔺 Triangle, ☂ Umbrella) by writing it in full."
  echo -e "2️⃣  The player who scores the most will win the game."
  echo -e "3️⃣  You have only 5 seconds to guess. ⏳${RESET}"
  
  echo -e "\n\n${BG_CYAN}${BLACK}\t\t🎮-------- GAME START --------🎮${RESET}\n\n"

  player1_score=0
  player2_score=0
  rounds=0

  while true; do
    # Count the number of rounds (set to 3)
    rounds=$((rounds + 1))

    echo -e "${BG_ORANGE}${BLACK}\n\t\t\t===================="
    echo -e "\t\t\t|      ROUND #$rounds    |"
    echo -e "\t\t\t====================${RESET}"
    echo -e "\t\t\t       🎯 Go!\n"

    Generateshape

    # Player 1's guess
    echo -e "${BG_CYAN}${WHITE}"
    read -p "Player 1 ⏳ Enter the shape name: " -t 5 Player1guess
    echo -e "${RESET}\n"

    # Player 2's guess
    echo -e "${BG_BLUE}${WHITE}"
    read -p "Player 2 ⏳ Enter the shape name: " -t 5 Player2guess
    echo -e "${RESET}\n"

    if [ "$Player1guess" == "$selected_shape" ] && [ "$Player2guess" == "$selected_shape" ]; then
      echo -e "${BLUE}🤝 Both Player 1 and Player 2 guessed correctly! It's a tie for this round!${RESET}"
    elif [ "$Player1guess" == "$selected_shape" ]; then
      echo -e "${GREEN}✅ Player 1 wins this round!${RESET}"
      player1_score=$((player1_score + 10))
    elif [ "$Player2guess" == "$selected_shape" ]; then
      echo -e "${GREEN}✅ Player 2 wins this round!${RESET}"
      player2_score=$((player2_score + 10))
    else
      echo -e "${RED}❌ Both failed! The correct answer was: $selected_shape${RESET}"
    fi

    if [ "$rounds" -ge 3 ]; then
      echo -e "\n${BG_RED}${WHITE}\t\t\t---------- GAME OVER ----------${RESET}\n"
      break
    fi
  done

  echo -e "\n${BG_YELLOW}${BLACK}🏆 Final Scores: Player 1: $player1_score | Player 2: $player2_score ${RESET}"

  if [ "$player1_score" -gt "$player2_score" ]; then
    echo -e "${GREEN}🎉 Congratulations! Player 1 wins the game!${RESET}"
  elif [ "$player1_score" -lt "$player2_score" ]; then
    echo -e "${GREEN}🎉 Congratulations! Player 2 wins the game!${RESET}"
  else
    echo -e "${BLUE}🤝 It's a tie! Well played!${RESET}"
  fi
}

#main function of game
# Define color variables using ANSI escape codes
RED='\033[1;31m'
GREEN='\033[1;32m'
YELLOW='\033[1;33m'
BLUE='\033[1;34m'
MAGENTA='\033[1;35m'
CYAN='\033[1;36m'
DARK_GRAY='\033[38;5;8m'
ORANGE='\033[38;5;214m'
PINK='\033[38;5;205m'
GOLD='\033[38;5;220m'
VIOLET='\033[38;5;92m'
TEAL='\033[38;5;30m'
INDIGO='\033[38;5;54m'
BROWN='\033[38;5;130m'
OLIVE='\033[38;5;100m'
RESET='\033[0m'  # Reset color to default
#background colors
BG_RED='\033[41m'
BG_GREEN='\033[42m'
BG_YELLOW='\033[43m'
BG_BLUE='\033[44m'
BG_MAGENTA='\033[45m'
BG_CYAN='\033[46m'
BG_WHITE='\033[47m'
option=""
while true
do
StartGame

read -p "Do you want to replay the game(R/N) 🔄 ?" option
if [[ "$option" =~ ^(No|no|n|N)$ ]];
   then
    echo -e "\n\t\t\t${BG_MAGENTA}-----------------${RESET}\n\t\t\t${BG_MAGENTA}|   NO_REPLAY   |${RESET}\n\t\t\t${BG_MAGENTA}-----------------${RESET}"
    break
   fi

done