#!/bin/bash

NAME=David
HOUR=$(date +%H)

#`10#` explicitly sets the base to 10, preventing Bash from interpreting numbers with leading zeros as octal (base 8).|
if (( 10#$HOUR >= 6 && 10#$HOUR < 12 )); then
	echo "Good morning, $NAME.";
elif (( 10#$HOUR >= 12 && 10#$HOUR <= 18 )); then
	echo "Good afternoon, $NAME.";
else
	echo "Good night, $NAME."
fi
