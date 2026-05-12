# a simple loading counter with random delays


number=100; # max count value
counter=1;  # starting value
speed=0.01; # delay inbetween every count
message=$1; # given message for finishing


isValid=0
while (( isValid==0  )); do
	rand_speed=$(echo "scale=4; $RANDOM/32767" | bc -l)
	if (( $(echo "scale=4; $rand_speed >= 0.0001" | bc -l) && $(echo "scale=4; $rand_speed <= 0.01" | bc -l) )); then
		isValid=1;
	fi
	done

# output the counter in a [nn%] format
while (( $counter <= $number )); do
	if (( $counter<10  )); then
		echo -ne "\033[5D\033[K\e[33m[0$counter%]\e[0m"
	else
		echo -ne "\033[5D\033[K\e[33m[$counter%]\e[0m"
	fi
	counter=$((counter + 1));
	sleep $rand_speed;
done

# message after finishing
if (( $#==1 ));then
	echo -ne "\033[6D\033[K\e[32m[$message]\e[0m";
else
	echo -ne "\033[6D\033[K\e[32m[DONE]\e[0m";
fi

