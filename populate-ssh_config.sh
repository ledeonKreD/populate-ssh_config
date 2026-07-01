#!/bin/bash

# TODO
# add support for arguments
# add prompt
# maybe more verbose when it writes to file eventually
# BACKUP EXISTING FILE

CONFIG=/path/to/ssh_config
SUBNET=192.168.178
USER=username
KEY=/path/to/key
PORT=22


if [ -e $CONFIG ]; then
	echo "MAKE A BACKUP BITCH"
	exit 1
fi

for i in {1..100}
do
	echo "Host $i"
	echo -e "\t HostName $SUBNET.$i"
	echo -e "\t User $USER"
	echo -e "\t Port $PORT"
	echo -e "\t IdentityFile $KEY"
	echo
done
