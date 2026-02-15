#!/bin/bash


echo "Welcome to password genrator"

echo "Please entere the length of your password : "

read pass_length

if ! [[ $pass_length =~ ^[0-9]+$ ]];then
	echo "Error: please enter a valid number."
	exit 1
fi

passwords=()

for p in $(seq 1 3);
do
	passwords+=( "$(openssl rand -base64 48 | cut -c1-$pass_length)" )
done

echo "Here are the genrated passwords : "
printf "%s\n" "${passwords[@]}"
