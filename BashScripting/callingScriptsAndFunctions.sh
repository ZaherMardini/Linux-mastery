#!/usr/bin/env bash


# To use another defined script
for thing in "$@"; do
	./conditionAndReadInput.sh $thing
done;


# Define and  Call a function
greet(){
  if [[ -n $1 ]]; then

	name=$1
  else
	  read -p 'Enter a name: ' name
  fi

	echo "Greetings $name";
	return 0; #success (none-zero is failure)

}

for thing in "$@"; do
	greet $thing
done;

echo $? #print the status number
