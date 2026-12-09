#!/usr/bin/env bash

name=$1;
case $name in 
	z* | b*)
		echo "This is z* or b*";;
	t*)  
		echo "This is T*";;
	*)     
		echo "Unknown";;
	esac
