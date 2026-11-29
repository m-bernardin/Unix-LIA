#!/bin/bash
echo What would you like to do?
read COMMAND
case $COMMAND in
  "add"|"a")
    addradio
  ;;
  "play"|"p")
    echo playing radio
  ;;
  "stop"|"s")
    echo stopping radio
  ;;
  "volume"|"v")
    setvolume
  ;;
  "newuser"|"n")
    newuser
  ;;
  *)
    echo ==== radio HELP page ====
    echo "(a)dd -\> add a new radio station"
    echo "(p)lay -\> playing a radio station"
    echo "(s)top -\> stop playing current radio station"
    echo "(v)olume -\> adjust radio volume"
  ;;
esac
echo
