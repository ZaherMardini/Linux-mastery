#!/usr/bin/env bash
echo "Using {1..3} expantion";
for thing in {1..3}; do
	echo $thing
done;

#This won't work

max=3;

echo "Using max variable won't expand in {1..$max} expression";
for thing in {1..$max}; do
	echo $thing
done;

#This is C style for loop and it's valid in bash
echo "Using C-style for loop";
for ((i=1; i<=max; i++)); do
	echo $i
done;
