#!/usr/bin/env bash

##### Important: the read command will miss the data that doesn't end with the new line character, try this: echo -n hello | ./readLines.sh (it won't show anything)
##### the fix is adding a check if $line has data (even when new line char is missing) 

while read -r line || [[ -n $line  ]]; do
	echo "Line is read: $line";
done;
