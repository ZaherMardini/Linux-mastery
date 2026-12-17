#!/usr/bin/env bash


# loop on limited arguments: first second third
for thing in "$1" "$2" "$3"; do
	echo "thing is $thing"
done;

# loop on all arguments
for thing in "$@"; do
	echo "thing is $thing"
done;

