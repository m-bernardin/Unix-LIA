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
    echo help
  ;;
esac
echo
