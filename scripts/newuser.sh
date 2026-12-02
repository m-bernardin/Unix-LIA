#!/bin/bash
if [ -z "$1" ]; then
  echo "Enter the username:"
  read NAME
else
  NAME=$1
fi
useradd -m $NAME
mkdir "/home/$NAME/Radio"
gpasswd -a $NAME radio
echo Added $NAME!
