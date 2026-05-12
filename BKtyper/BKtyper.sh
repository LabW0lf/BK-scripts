#!/bin/bash

# NAME: BKtype
# AUTHOR: casper
# Version: 0.70


# error codes for devs!:
# ERROR 1: invalid speed value
# ERROR 2: invalid 2 argument input
# ERROR 3: invalid 3 argument input
# ERROR 4: invalid 4 argument input
# ERROR 5: invalid 5 argument input
# ERROR 6: invalid 6 argument input
# ERROR 7: invalid color value
# ERROR 8: absolutely nothing found and definitively invalid


###########################################################################  VARIABLES ###########################################################################


speed=0.0005
letters="#^°\`~’´\\'*+!§$%&/()=.:,;-_?1234567890ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz" 

WHITE="\e[0m"
RED="\e[31m"
GREEN="\e[32m"
YELLOW="\e[33m"
BLUE="\e[34m"
CYAN="\e[36m"

# default color white
COLOR=1


###########################################################################  ARGUMENT  MANAGEMENT  ################################################################


# I know this is not the most efficient method but it works and makes most sense to me, also who gives af

# no arguments = use default text
if (( $# == 0 )); then
	string="You like kissing boys, don't you?" # default text
elif (( $# == 1 )); then
	if [[ $1 == "-h" || $1 == "--help"  ]]; then
		# HELP TEXT
		echo "You are currently looking at the help menu for BKtype!"
		echo "IMPORTANT NOTES:"
		echo "  => Please make sure to always use \"\" for the subject text!"
		echo "  => Only the English alphabet including some special characters are recognized! (currently)"
		echo
		echo "Syntax:	-[ARGUMENT] [PARAMETER] [TEXT]"
		echo
		echo "Arguments: "
		
		echo -e "\"[TEXT]\"	- types the given custom text."
		echo -e "-h		- opens up this menu."
		echo -e "-f [FILE]	- types out the content of a given file (preferably .txt)."
		echo -e "-s [SECONDS]	- set a custom speed in seconds. (default 0.0005)"
		echo -e "-c [1-6]	- set the text color ("$WHITE"1 White,"$RED" 2 RED,"$GREEN" 3 GREEN,"$YELLOW" 4 YELLOW,"$BLUE" 5 BLUE,"$CYAN" 6 CYAN)"$WHITE""
		echo -e "-v 		- show version"
	elif [[ $1 == "-v" || $1 == "--version" ]]; then
		figlet BKtyper
		echo "casperfemboi @2026"
		echo "version: 0.7"
		exit
	# I see no known way of screwing up a one-argumenter here, so no exception implemented
	else
		string="$1"
	fi

# 2 arguments
elif [[ $# == 2 ]]; then
	# file
	if [[ $1 == "-f" ]]; then
		string=$(cat "./$2")
	else
		echo -e "\e[31m> Pookie Error 2, invalid argument or parameter! Run with '-h' for help.\e[0m"
		exit
	fi
elif [[ $# == 3  ]]; then
	# speed
	if [[ $1 == "-s" ]];then
		speed=$2
		string="$3"
	elif [[ $1 == "-c"  ]]; then
		COLOR=$2
		string="$3"
	else
		echo -e "\e[31m> Pookie Error 2, invalid argument or parameter! Run with '-h' for help.\e[0m"
		exit
	fi
elif [[ $# == 4 ]]; then
	# s-second-f-file OR f-file-s-second
	if [[ $1 == "-s" && $3 == "-f" ]]; then
		speed=$2
		string=$(cat "./$4")
	elif [[ $1 == "-f" && $3 == "-s" ]]; then
		speed=$4
		string=$(cat "./$2")
	else
		echo -e "\e[31m> Pookie Error 2, invalid argument or parameter! Run with '-h' for help.\e[0m"
		exit
	fi
elif [[ $# == 5 ]]; then
	if [[ $1 == "-s" && $3 == "-c" ]]; then
		string=$5
		speed=$2
		COLOR=$4
	elif [[ $1 == "-c" && $3 == "-s" ]]; then
		string=$5
		speed=$4
		COLOR=$2
	else	
		echo -e "\e[31m> Pookie Error 2, invalid argument or parameter! Run with '-h' for help.\e[0m"
		exit
	fi
elif [[ $# == 6  ]]; then
	if [ $1 == "-s" ] && [ $3 == "-f" ] && [ $5 == "-c" ]; then
		speed=$2
		string=$(cat "./$4")
		COLOR=$6
	elif [ $1 == "-s" ] && [ $3 == "-c" ] && [ $5 == "-f" ]; then
		speed=$2
		COLOR=$4
		string=$(cat "./$6")
	elif [ $1 == "-f" ] && [ $3 == "-s" ] && [ $5 == "-c" ]; then
		string=$(cat "./$2")
		speed=$4
		COLOR=$6
	elif [ $1 == "-f" ] && [ $3 == "-c" ] && [ $5 == "-s" ]; then
		string=$(cat "./$2")
		COLOR=$4
		speed=$6
	elif [ $1 == "-c" ] && [ $3 == "-f" ] && [ $5 == "-s" ]; then
		COLOR=$2
		string=$(cat "./$4")
		speed=$6
	elif [ $1 == "-c" ] && [ $3 == "-s" ] && [ $5 == "-f" ]; then
		COLOR=$2
		speed=$4
		string=$(cat "./$6")
	else	
		echo -e "\e[31m> Pookie Error 2, invalid argument or parameter! Run with '-h' for help.\e[0m"
		exit
	fi
else	
	echo -e "\e[31m> Pookie Error 2, invalid argument or parameter! Run with '-h' for help.\e[0m"
	exit
fi

### CONSTRAINTS TO PREVENT SILLY CONSEQUENCES!  ###

# check if color value is valid and assign desired color
if [[ $COLOR == 1 ]]; then
	COLOR=$WHITE
elif [[ $COLOR == 2 ]]; then
	COLOR=$RED
elif [[ $COLOR == 3 ]]; then
	COLOR=$GREEN
elif [[ $COLOR == 4 ]]; then
	COLOR=$YELLOW
elif [[ $COLOR == 5 ]]; then
	COLOR=$BLUE
elif [[ $COLOR == 6 ]]; then
	COLOR=$CYAN
else
	echo -e "\e[33m> ERROR 7, only numbers from 1 to 6 are valid."
	exit
fi

# check if speed value is valid
if [[ $speed =~ ^-?[0-9]+([.][0-9]+)?$ ]]; then
	echo -n ""	
else
	echo -e "\e[31m> ERROR 1, speed value must be numeric!\e[0m"
	exit
fi


##################################################################  MAIN PROGRAM ############################################################

stty -echo
trap "" 2
trap "" 20

# text color
echo -ne "$COLOR"

# output every individual character from $letters. Delete and move on if character does not match with the current index of the given string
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

stty echo
trap 2
trap 20


