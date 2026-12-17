#!/usr/bin/env bash

if [[ -n $1 ]]; then
	name=$1
else
	read -p 'Enter a name: ' name;
fi	

echo "Yo $name";
