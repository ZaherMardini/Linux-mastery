#!/usr/bin/env bash

hello(){
  local name=$1;
  echo "Hello $name";  
}

goodbye(){
 local name=$1;
 echo "Goodbye $name";
}


if (($# == 0)); then 
	echo "Name is required!" >&2;
	exit 1;
fi

for name in "$@"; do
	if [[ $name == b* ]]; then
		hello $name
	elif [[ $name == z* ]]; then
		 hello $name
	else goodbye $name
	fi
done

