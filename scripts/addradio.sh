#!/bin/bash 
user=$(whoami)
if [ -n "$1" ] ; then
	url="$1"
else
	read -p "enter the url for your new radio station: " url
fi
if [ -n "$2" ] ; then
	name="$2"
else
	read -p "enter a name for your new radio station: "  name
fi
exists=false
for file in /opt/Unix-LIA/Radios/*; do
	echo "$file"
	if [ "$(cat ${file})" = "$url" ] ; then
		echo "radio exists at ${file}"
		filename="${file}"
		exists=true
	fi
done
if [ "$exists" = false ] ; then
	touch  "/opt/Unix-LIA/Radios/${name}.m3u"
	echo "$url" > "/opt/Unix-LIA/Radios/${name}.m3u"
	filename="/opt/Unix-LIA/Radios/${name}.m3u"
fi
ln -s "${filename}" "/home/${user}/Radios/${name}"
