#!/bin/bash
echo What would you like to do?
read COMMAND
case $COMMAND in
  "add"|"a")
    echo adding radio
  ;;
  "play"|"p")
    echo playing radio
  ;;
  "stop"|"s")
    echo stopping radio
  ;;
  "volume"|"v")
    echo adjusting volume
  ;;
  "newuser"|"n")
    echo adding user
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
