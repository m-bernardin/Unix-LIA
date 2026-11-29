#!/bin/bash
if [ -z "$1" ]; then
  echo What would you like to do?
  read COMMAND
else
  COMMAND=$1
fi
case $COMMAND in
  "add"|"a")
    addradio $2 $3
  ;;
  "play"|"p")
    RADIOS=$(ls /home/$(whoami)/Radios/|sed 's/.m3u//g')
    if [ -z "$2" ]; then
      echo Please enter an option to play
      echo "$RADIOS"
      read TARGET
    else
      TARGET=$2
    fi
    cvlc /home/$(whoami)/Radios/$TARGET.m3u > /tmp/radioPlayStatus 2>&1 &
    sleep 1
    grep -q 'cannot open file' /tmp/radioPlayStatus && echo Error playing... Did you enter the name correctly? || echo "Now playing $TARGET!"
  ;;
  "stop"|"s")
    VLC_PID=$(ps | grep vlc | awk '{print $1}')
    kill $VLC_PID
    echo Stopped playing...
  ;;
  "volume"|"v")
    setvolume $2
  ;;
  "newuser"|"n")
    newuser
  ;;
  *)
    echo ==== radio HELP page ====
    echo "(a)dd -\> add a new radio station"
    echo "USAGE: radio (a)dd [URL] [RADIONAME]"
    echo
    echo "(p)lay -\> playing a radio station"
    echo "USAGE: radio (p)lay [RADIONAME]"
    echo
    echo "(s)top -\> stop playing current radio station"
    echo "USAGE: radio (s)top"
    echo
    echo "(v)olume -\> adjust radio volume"
    echo "USAGE: radio (v)olume [NEWVOLUME]"
    echo
    echo "(n)ewuser -\> add a new radio user"
    echo "USAGE: radio (n)ewuser [USERNAME]" 
  ;;
esac
echo
