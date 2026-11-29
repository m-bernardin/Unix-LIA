#!/bin/bash
CONNECTIONS=$(nmcli c s | awk '{print $1}' | grep -vE 'NAME|lo')
if [ -z "$1" ]; then
  echo What do you want to do?
  read COMMAND
else 
  COMMAND=$1
fi
case $COMMAND in 
  "connect"|"c")
    echo Connections
    echo $CONNECTIONS
    if [ -z "$2" ]; then
      echo Enter a connection name to connect to:
      read CONNECTION_TARGET
    else
      CONNECTION_TARGET=$2
    fi
    CONNECTION_STATUS=$(nmcli c u $CONNECTION_TARGET)
    if [[ $CONNECTION_STATUS == *"activated"* ]]; then
      echo Successfully connected!
    else
      echo Error connecting... Did you enter the name correctly?
    fi
  ;;
  "disconnect"|"di")
    ACTIVE_CONNECTION_UUID=$(nmcli c s | grep -vE '\-\-|lo' | awk '{print $2}' | grep -v 'UUID')
    DISCONNECT_STATUS=$(nmcli c down uuid $ACTIVE_CONNECTION_UUID)
    if [[ $DISCONNECT_STATUS == *"deactivated"* ]]; then 
      echo Successfully disconnected!
    else
      echo Error disconnecting... Are you connected to a network?
    fi
  ;;
  "add"|"a")
    if [ -z "$2" ]; then
      echo ==== Available connections ====
      nmcli d w l | grep -v "$CONNECTIONS" | grep -vE "\-\-|BSSID" | awk '{print $2,$8}'
      echo Enter a connection name to connect to:
      read CONNECTION_TARGET
    else
      CONNECTION_TARGET=$2
    fi
    nmcli d w c $CONNECTION_TARGET --ask
  ;;
  "delete"|"del")
    echo Connections
    echo $CONNECTIONS
    if [ -z "$2" ]; then
      echo Enter connection name to delete:
      read DELETION_TARGET 
    else
      DELETION_TARGET=$2
    fi
    DELETE_STATUS=nmcli c del $DELETION_TARGET
    if [ -z "$DELETE_STATUS" ]; then
      echo Error deleting the connection... Did you enter the name correctly?
    else 
      echo Connection successfully deleted!
    fi
  ;;
  "status"|"s")
    GENERAL_STATUS=$(nmcli g s | grep -E '[a-z]')
    STATUS_STATE=$(awk '{print $1}' <<< $GENERAL_STATUS)
    STATUS_CONNECTIVITY=$(awk '{print $2}' <<< $GENERAL_STATUS)
    STATUS_WIFIHW=$(awk '{print $3}' <<< $GENERAL_STATUS)
    STATUS_WIFI=$(awk '{print $4}' <<< $GENERAL_STATUS)
    echo ==== Connection Status ====
    echo State: $STATUS_STATE
    echo Connectivity: $STATUS_CONNECTIVITY
    echo WiFi Enabled: $STATUS_WIFI
    echo WiFi Hardware Enabled: $STATUS_WIFIHW
  ;;
  *)
    echo ==== wificonfig HELP page ====
    echo "(c)onnect -\> Connect to a WiFi network."
    echo "USAGE: wificonfig (c)onnect [CONNECTIONNAME]"
    echo
    echo "(di)sconnect -\> Disconnect from WiFi."
    echo "USAGE: wificonfig (di)sconnect"
    echo
    echo "(a)dd -\> Add new WiFi connection."
    echo "USAGE: wificonfig (a)dd [CONNECTIONNAME]"
    echo
    echo "(del)ete -\> Delete a WiFi connection."
    echo "USAGE: wificonfig (del)ete [CONNECTIONNAME]"
    echo
    echo "(s)tatus -\> Gets current WiFi connection status."
    echo "USAGE: wificonfig (s)tatus"
esac
echo 
