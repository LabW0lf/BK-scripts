#!/bin/bash

# VARIABLES
speed=0.0005
letters="#^°\`~’´\\'*+!§$%&/()=.:,;-_?1234567890ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz"

WHITE="\e[0m"
RED="\e[31m"
GREEN="\e[32m"
YELLOW="\e[33m"
BLUE="\e[34m"
CYAN="\e[36m"

# default color white
COLOR=$WHITE

# no arguments = output default text
if (( $# == 0 )); then
	string="You like kissing boys, don't you?" # default text
elif (( $# == 1 )); then
	if [[ $1 == "-h" || $1 == "--help"  ]]; then
		# HELP TEXT
		echo "Welcome to the Help Menu for BKtype!"
		echo "IMPORTANT NOTES:"
		echo "  => Please make sure to always use \"\" for custom text!"
		echo "  => Only the English alphabet including some special characters are recognized!"
		echo "Arguments: "
		
		echo "\"[TEXT]\"	- types the given custom text."
		echo "-h		- opens up this menu."
		echo "-f [FILE]		- types out the content of a given file (preferably .txt)."
		echo "-s [SECONDS]	- set a custom speed in seconds. (default 0.0005)"
		echo -e "-c [1-6]		- set the text color ("$WHITE"1 White,"$RED" 2 RED,"$GREEN" 3 GREEN,"$YELLOW" 4 YELLOW,"$BLUE" 5 BLUE,"$CYAN" 6 CYAN)"
	else
		string="$1"
	fi
# 2 arguments
elif [[ $# == 2 ]]; then
	# file
	if [[ $1 == "-f" ]]; then
		string=$(cat "./$2")
	else
		echo -e "\e[31m> ERROR, invalid or no such argument for this script. Run with '-h' for help!\e[0m"
	fi
elif [[ $# == 3  ]]; then
	# speed
	if [[ $1 == "-s" ]];then
		speed=$2
		string="$3"
	elif [[ $1 == "-c"  ]]; then
		if [[ $2 == 1 ]]; then
			COLOR=$WHITE
		elif [[ $2 == 2 ]]; then
			COLOR=$RED
		elif [[ $2 == 3 ]]; then
			COLOR=$GREEN
		elif [[ $2 == 4 ]]; then
			COLOR=$YELLOW
		elif [[ $2 == 5 ]]; then
			COLOR=$BLUE
		elif [[ $2 == 6 ]]; then
			COLOR=$CYAN
		else
			echo -e "\e[33m> ERROR, only numbers from 1 to 6 are valid."
		fi
		string="$3"
	else
		echo -e "\e[31m> ERROR, invalid or no such argument for this script. Run with '-h' for help!\e[0m"
	fi
elif [[ $# == 4 ]]; then
	# s-second-f-file OR f-file-s-second
	if [[ $1 == "-s" && $3 == "-f" ]]; then
		speed=$2
		string=$(cat "./$4")
	elif [[ $1 == "-f" && $3 == "-s" ]]; then
		speed=$4
		string=$(cat "./$2")
	fi
else
	echo -e "\e[31m> ERROR, invalid or no such argument for this script. Run with '-h' for help!\e[0m"
	exit
fi

# text color
echo -ne "$COLOR"

for (( i=0; i<${#string}; i++ )); do
	for (( x=0; x<${#letters}; x++ )); do
		echo -ne "${letters:$x:1}"
		
		sleep $speed

		# line break
		if [[ "${string:$i:1}" == *$'\n'* ]]; then
			echo -ne "\033[1D\033[K"
			echo
			break
		# tab
		elif [[ "${string:$i:1}" == *$'\t'* ]]; then
			echo -ne "\033[1D\033[K"
			echo -ne "\t"
			break
		# space
		elif [[ "${string:$i:1}" == " " ]]; then
			echo -ne "\033[1D\033[K"
			echo -ne " "
			break
		# letters
		elif [[ "${string:$i:1}" != "${letters:$x:1}" ]]; then
			echo -ne "\033[1D\033[K"
		# error
		else
			break;	
		fi
	done
done

echo -ne "\e[0m"

echo
