#!/bin/bash

INSTALL_DIR="/opt/Unix-LIA"
LINK_DIR="/usr/local/bin"
GROUP="radio"
SCRIPTS_DIR="$(dirname "$(realpath "$0")")"

echo "$INSTALL_DIR"
echo "$LINK_DIR"
echo "$GROUP"
echo "$SCRIPTS_DIR"

#check permisssion for root
if [ "$EUID" -ne 0 ]; then
echo "Run this script on root"
exit 1
fi

#create radio group
if ! getent group "$GROUP" > /dev/null; then 
groupadd "$GROUP"
fi

#check location for projrct
if [ ! -d "$SCRIPTS_DIR/../Radios" ]; then 
echo "Project folder not found"
exit 1 
fi

#create directories
mkdir -p "$INSTALL_DIR/Radios"
mkdir -p "$LINK_DIR"

#remove .sh and copy scrips
for script in "$SCRIPTS_DIR"/*.sh; do
name=$(basename "$script" .sh)
if [ "$name" = "install" ]; then
continue
fi
cp "$script" "$INSTALL_DIR/$name"

chown root:"$GROUP" "$INSTALL_DIR/$name"
chmod 750 "$INSTALL_DIR/$name"

#create symblic links
ln -s "$INSTALL_DIR/$name" "$LINK_DIR/$name"

done 

#copy radio station file
cp "$SCRIPTS_DIR/../Radios/"*.m3u "$INSTALL_DIR/Radios/" 
#create 1st user
read -p "Enter username:" username
useradd -m -G "$GROUP" "$username"
passwd "$username"
#personal directory 
mkdir -p "/home/$username/Radios"
chown "$username":"$GROUP" "/home/$username/Radios"

#Connect radio folders
for station in "$INSTALL_DIR/Radios/"*.m3u; do
ln -s "$station" "/home/$username/Radios/"
done

#Directory permisssions
chown root:"$GROUP" "$INSTALL_DIR"
chmod 750 "$INSTALL_DIR"
chown root:"$GROUP" "$INSTALL_DIR/Radios"
chmod 770 "$INSTALL_DIR/Radios"
chmod 750 "/home/$username/Radios"

#permission for directory 
chown root:"$GROUP" "$INSTALL_DIR/Radios/"*.m3u
chmod 660 "$INSTALL_DIR/Radio/"*.m3u


