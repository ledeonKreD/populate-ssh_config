#!/bin/bash

# TODO
# add support for arguments
# add prompt
# maybe more verbose when it writes to file eventually
# BACKUP EXISTING FILE


# This is a draft for possible arguments
#
# echo "-o output file, otherwise write to stdout"
# echo "-i path to private-key"
# echo "-p port"
# echo "-n subnet in form xxx.xxx.xxx"
# echo "-u username"
# echo "-r range in bash-format"
# echo "--range-list comma-seperated list for hosts"
#
# CONFIG=/path/to/ssh_config
# SUBNET=192.168.178
# USER=username
# KEY=/path/to/key
# PORT=22

for i in "$@"
do
	case $i in
		-o=*)
			OUTFILE="${i#*=}"
			shift
			;;
		-i=*)
			KEY="${i#*=}"
			shift
			;;
		-p=*)
			PORT="${i#*=}"
			shift
			;;
		-n=*)
			SUBNET="${i#*=}"
			shift
			;;
		-u=*)
			USERNAME="${i#*=}"
			shift
			;;
		-r*)
			RANGE="${i#*=}"
			shift
			;;
		--range-list=*)
			RANGE_LIST="${i#*=}"
			shift
			;;
		-*|--*)
			echo "Unknown option $i"
			exit 1
			;;
		*)
			;;
	esac
done



echo "outfile :$OUTFILE"
echo "KEY: $KEY"
echo "PORT: $PORT"
echo "SUBNET: $SUBNET"
echo "USERNAME: $USERNAME"
echo "RANGE: $RANGE"
echo "RANGE_LIST: $RANGE_LIST"


# if [ -e $CONFIG ]; then
# 	echo "MAKE A BACKUP BITCH"
# 	exit 1
# fi

# for i in {1..100}
# do
# 	echo "Host $i"
# 	echo -e "\t HostName $SUBNET.$i"
# 	echo -e "\t User $USER"
# 	echo -e "\t Port $PORT"
# 	echo -e "\t IdentityFile $KEY"
# 	echo
# done
