#!/bin/bash

NAME=David
HOUR=$(date +%H)

MOMENT="night"

#`10#` explicitly sets the base to 10, preventing Bash from interpreting numbers with leading zeros as octal (base 8).

if (( 10#$HOUR >= 6 && 10#$HOUR < 12 )); then
	MOMENT="morning"
elif (( 10#$HOUR >= 12 && 10#$HOUR <= 18 )); then
	MOMENT="afternoon"
fi

printf "Good %s$MOMENT, %s$NAME!\n"

DEV_FOLDER="$HOME/Dev"
printf "Which project are you working on today?\n";

for f in "$DEV_FOLDER"/*; do
	
	FILE_COUNT=$(ls "$f" | wc -l)

	if [[ -d $f ]]; then
		printf "%s $f\n It contains %s$FILE_COUNT files\n"
		sleep 1
	fi
done

