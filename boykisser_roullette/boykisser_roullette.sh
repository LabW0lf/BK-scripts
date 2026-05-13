#!/bin/bash

# Made by casperfemboy
# @2026
# a game, pretty much like buckshot roullette but instead of shooting blanks or live rounds, you kiss girls or boys :3

TYPE="printf"
# if BKtyper not present, simply print given text out
if [ -f "../BKtyper/BKtyper.sh" ]; then 
	TYPE="../BKtyper/BKtyper.sh"
fi

function rict(
	trap "" INT
	trap "" 2
	trap "" 20
	trap "" 3
	stty -echo
)

function unrict(
	trap INT
	trap 2
	trap 20
	trap 3
	stty sane
)

WHITE="\e[0m"
RED="\e[31m"
GREEN="\e[32m"
ORANGE="\e[33m"
BLUE="\e[34m"
PURPLE="\e[35m"
CYAN="\e[36m"

COLUMNS=$(tput cols) 

player_name="[DATA EXPUNGED]"

rict

function explainGame(
	clear
	rict
	echo $(cat boykisser_image01.ascii)
	sleep 0.2
	echo
	echo
	# game explanation
	$TYPE "Welcome to Boykisser Roullette! :3 :3 :3"
	echo -ne "\n"
	sleep 2
	$TYPE "rules are simple:"
	echo -ne "\n"
	sleep 1
	$TYPE "- each round you get to know the number of total boys and girls."
	echo -ne "\n"
	sleep 4
	$TYPE "- The Dealer will then position them in an unknown random order."
	echo
	sleep 4
	$TYPE "- You will get turns to choose whether to kiss and get another turn..."
	echo
	sleep 5
	$TYPE "- ...or let the Dealer kiss but loose your turn."
	echo
	sleep 5
	$TYPE "- You will also get to know the amount of lives you get each round."
	echo
	sleep 4
	$TYPE "- Whoever looses all lives first, becomes the boykisser."
	echo
	sleep 8
	clear
)
function incorrect(	
	local msg="$1"
	local msg_len1=${#msg}
	local msg_len2="$(($msg_len1+7))"
	
	sleep 1

	# warning because your choice was wrong
	echo -ne "\033["$msg_len2"D\033[K"
	echo -ne "$RED""$msg"
	sleep 0.05
	echo -ne "\033["$msg_len2"D\033[K"
	echo -ne "$WHITE""$msg"
	sleep 0.05
	echo -ne "\033["$msg_len2"D\033[K"
	echo -ne "$RED""$msg"
	sleep 0.05
	echo -ne "\033["$msg_len2"D\033[K"
	echo -ne "$WHITE""$msg"
	sleep 0.04
	echo -ne "\033["$msg_len2"D\033[K"
	echo -ne "$RED""$msg"
	sleep 0.04
	echo -ne "\033["$msg_len2"D\033[K"
	echo -ne "$WHITE""$msg"
	sleep 0.03
	echo -ne "\033["$msg_len2"D\033[K"
	echo -ne "$RED""$msg"
	sleep 0.02
	echo -ne "\033["$msg_len2"D\033[K"
	echo -ne "$WHITE""$msg"
	sleep 0.01
	echo -ne "\033["$msg_len2"D\033[K"
	echo -ne "$RED""$msg""$WHITE"
	
	sleep 2
	local delete_speed=0.1
	for (( i=0; i<$msg_len2; i++ )); do
		echo -ne "\033[1D\033[K" # clear input slowly
		sleep $delete_speed
	done
)



function playerEntry(
	clear

	# Player entry
	sleep 1
	printf "$ORANGE""DEALER: "$WHITE""
	sleep 1
	$TYPE "Sign the Waiver: "
	unrict
	read -t 0.1 -n 10 discard
	read -i -n6 -a player_name
	rict
	sleep 2

	# random comments text to implement!!
	
	printf "$ORANGE""DEALER: "$WHITE""
	$TYPE "Your name's $player_name huh?"
       	sleep 1
	printf "\n$ORANGE""DEALER: "$WHITE""
	$TYPE "interesting..."
	sleep 2
	printf "\n$ORANGE""DEALER: "$WHITE""
	$TYPE "Alright then, let's begin.."
	sleep 2
)

function mainMenu (
	local play=0
	while [[ $play == 0 ]]; do
		clear
		echo $(cat boykisser_image01.ascii)
		sleep 0.08
		title="BOYKISSER ROULLETTE"
		printf "%*s\n" $(((${#title}+$COLUMNS)/2)) "$title"
		echo
		sleep 0.5

		printf "%*s\n" $(((11+$COLUMNS)/2)) "p...play   "
		sleep 0.5
		printf "%*s\n" $(((20+$COLUMNS)/2)) "i...instructions"
		sleep 0.5
		printf "%*s\n" $(((11+$COLUMNS)/2)) "q...quit   "
		echo
		sleep 0.5
		
		unrict
		printf "%*s" $((-8+($COLUMNS)/2)) "> "
		# clear secretly inputed keys
		read -r -t 0.1 -n 10000 discard
	       	read -r -i -a user_input
		rict

		if [[ $user_input == "p" ]]; then
			play=1
		elif [[ $user_input == "i" ]]; then
			explainGame
		elif [[ $user_input == "q" ]]; then
			echo "leaving game..."
			sleep 1
			exit
		else
			#printf "\033[${#user_input}D\033[K"
			incorrect "$user_input"
			sleep 
		fi

	done
)

# returns a random number with min and max access
function random01 (
	local number=$RANDOM
	local min_n=$1
	local max_n=$2
	while true; do
		if [[ $number -le $max_n ]] && [[ $number -ge $min_n ]]; then
			echo "$number"
			break;
		else
			number=$RANDOM
		fi
		sum=0
		for (( i=0; i<${#number}; i++ )); do
			sum=$(($sum+${number:i:1}))
		done
		number="$sum"
	done
	
)

function game (
	round1
	#round2
	#round3	
)

# NO ITEMS
function round1 (
	clear
	lives=$(random01 2 6)
	girls=$(random01 1 3)
	boys=$(random01 1 3)
	
	playerEntry

	clear

	echo "Your name is $player_name" 


		
)









####################################### MAIN ##################################

mainMenu
game


unrict

