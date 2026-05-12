#!/bin/bash

# VARIABLES
speed=0.0005

letters="#^°\`~’´\\'*+!§$%&/()=.:,;-_?1234567890ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz"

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
		echo ""
	else
		string="$1"
	fi
# 2 arguments
elif [[ $# == 2 ]]; then
	# file
	if [[ $1 == "-f" ]]; then
		string=$(cat "./$2")
	# speed
	elif [[ $1 == "-s" ]];then
		speed=$2
		string="$3"
	else
		echo -e "\e[31m> ERROR, invalid or no such argument for this script. Run with '-h' for help!\e[0m"
	fi
elif [[ $# == 4 ]]; then
	# s-second-f-file OR f-file-s-second
	if [[ $1 == "-s" && $3 == "-f"]]; then
		speed=$2
		string=$(cat "./$4")
	elif [[ $1 == "-f" && $3 == "-s" ]]; then
		speed=$4
		string=$(cat "./$2")
	else
		echo -e "\e[31m> ERROR, invalid or no such argument for this script. Run with '-h' for help!\e[0m"
	fi


else
	echo -e "\e[31m> ERROR, invalid or no such argument for this script. Run with '-h' for help!\e[0m"
	exit
fi




# coloring
echo -ne "\e[35m"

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
