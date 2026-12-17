#!/usr/bin/env bash

if [[ -f loop.sh ]]; then
	echo "Loop.sh exists, and it's a file"
else
	echo "Loop.sh doesn't exist."
fi


while [[ -f loop.sh ]]; do 
	echo "Loop.sh exists, and it's a file"
	sleep 1
done
