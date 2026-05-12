#!/bin/bash

sleep_time=0.000000005

counter=$1
while [[ $counter>=1 ]]; do
	clear
	for i in "./"/*; do
		viu "$i";
		sleep $sleep_time
	done
	counter=$(($counter-1))
done
clear
