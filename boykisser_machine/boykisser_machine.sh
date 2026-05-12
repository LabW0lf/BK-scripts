#!/bin/bash

# a funny and entertaining script that turns your friends or foes into boykissers

clear

# steal evil priviliges >:3
stty -echo
trap "" 2
trap "" 3
trap "" 20
tput civis

# types out given string in a certain speed with optional delays before and after
function typeString (
	local pre_delay=0
	local post_delay=0
	local type_speed=0.05
	if [[ $# == 1 ]]; then
		string=$1
	elif [[ $# == 2 ]]; then
		string=$1
		pre_delay=$2
	elif [[ $# == 3 ]]; then
		string=$1
		pre_delay=$2
		post_delay=$3
	elif [[ $# == 4 ]]; then
		string=$1
		pre_delay=$2
		post_delay=$3
		type_speed=$4
	else
		echo "ERROR: typeString function only accepts 1-4 arguments!"
		exit
	fi
	
	sleep $pre_delay
	for (( i=0; i<${#string}; i++ )); do
		echo -ne "${string:$i:1}"
		sleep $type_speed
	done
	sleep $post_delay
)

function outputChoice (
	typeString "[" 0.5 0 0.1
	typeString "Y" 0 0 0.1
	typeString "/" 0 0 0.1
	typeString "N" 0 0 0.1
	typeString "]: " 0 0 0.1
)

function giveMessage (
	local msg="$1"
	local msg_len1=${#msg}
	local msg_len2="$(($msg_len1+7))"
	
	sleep 1

	# warning because your choice was wrong
	echo -ne "\033["$msg_len2"D\033[K"
	echo -ne "$RED""[Y/N]: "$msg""
	sleep 0.05
	echo -ne "\033["$msg_len2"D\033[K"
	echo -ne "$WHITE""[Y/N]: "$msg""
	sleep 0.05
	echo -ne "\033["$msg_len2"D\033[K"
	echo -ne "$RED""[Y/N]: "$msg""
	sleep 0.05
	echo -ne "\033["$msg_len2"D\033[K"
	echo -ne "$WHITE""[Y/N]: "$msg""
	sleep 0.04
	echo -ne "\033["$msg_len2"D\033[K"
	echo -ne "$RED""[Y/N]: "$msg""
	sleep 0.04
	echo -ne "\033["$msg_len2"D\033[K"
	echo -ne "$WHITE""[Y/N]: "$msg""
	sleep 0.03
	echo -ne "\033["$msg_len2"D\033[K"
	echo -ne "$RED""[Y/N]: "$msg""
	sleep 0.02
	echo -ne "\033["$msg_len2"D\033[K"
	echo -ne "$WHITE""[Y/N]: "$msg""
	sleep 0.01
	echo -ne "\033["$msg_len2"D\033[K"
	echo -ne "$RED""[Y/N]: "$msg"""$WHITE"
	
	sleep 2
	local delete_speed=0.1
	for (( i=0; i<$msg_len2; i++ )); do
		echo -ne "\033[1D\033[K" # clear input slowly
		sleep $delete_speed
	done

	sleep 1
	
	

	
	text="Y O U   L I K E   K I S S I N G   B O Y S !"
	echo -ne "$RED"
	typeString "$text" "0" "0" "0.02"
	echo -ne "$WHITE"
	sleep 3
	echo -ne "\033["${#text}"D\033[K"
	sleep 2
)

# typeString function Parameters:
# 1 text
# 2 delay before
# 3 delay after
# 4 type speed

WHITE="\e[0m"
GREEN="\e[32m"
RED="\e[31m"
CYAN="\e[36m"

echo -ne "$CYAN"

typeString "You " 2 0 0.05
typeString "like kissing boys" 1 0 0.05
typeString ", " 0.5 0 0.05
typeString "don't you? " 0.5 0 0.1

echo
echo -ne "$WHITE"

outputChoice

likesBoys=0
attempts=0
while [[ $likesBoys == 0 ]]; do
	tput cnorm
	stty echo
	read -i -a "fate"
	tput civis
	stty -echo

	fate_len=${#fate}
	fate_len=$(($fate_len+7))

	if [[ "${fate,,}" == "y" || "${fate,,}" == "ye" || "${fate,,}" == "yes" || "${fate,,}" == "yea" || "${fate,,}" == "yeah" ]]; then
		echo "You Win!"
		likesBoys=1
	else

		
		if (( $attempts == 2 )); then
			cd ./boykissers/
			./boykisser_consumer.sh 10
			cd ..
			sleep 4
			echo -ne "You"
			sleep 2
			echo -ne "\033[7D\033[K"
			echo -ne "Are"
			sleep 1
			echo -ne "\033[3D\033[K"
			echo -ne "A"
			sleep 3
			echo -ne "\033[1D\033[K"
			echo -ne "Boykisser"
			sleep 1
			echo -ne "!"
			sleep 2
			exec "$0""$@" # restart this script
	
		else
			attempts=$(($attempts+1))
			echo -ne "["$GREEN" $attempts "$WHITE"]"
			sleep 0.1
			echo -ne "\033[5D\033[K"
			echo -ne "\033[1A\033["$fate_len"C"
			giveMessage "$fate"
			outputChoice
		fi
	fi

done

echo -e "$WHITE"

trap 2
trap 3
trap 20
stty echo
tput cnorm





