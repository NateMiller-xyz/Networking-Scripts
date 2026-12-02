#!/bin/bash

#gets date in day/month/year format for appending the name of the output file
fileDate=$(date +%m.%d.%y)
userName=$(whoami)

#creates filename using current date
dumpFile="$HOME/UbuntuNetworkReports/logs/${fileDate}-${userName}-network-information-dump.txt"

#prints basic system information as well as the current user and time the command is ran
echo -e '====================\nGeneral Information\n====================' | tee -a "$dumpFile"
echo 'User: '"$userName" | tee -a "$dumpFile"
date | tee -a "$dumpFile"
hostnamectl | tee -a "$dumpFile"

#prints general ip info
echo -e '====================\nNetwork Info\n====================' | tee -a "$dumpFile"
ip a | tee -a "$dumpFile"

#prints current status of network devices
echo -e '====================\nDevice status\n====================' | tee -a "$dumpFile"
networkctl list | tee -a "$dumpFile"

#prints dns information, grep is to separate the valuable info from unecessary comments
echo -e '====================\nDNS Servers\n====================' | tee -a "$dumpFile"
grep ^"nameserver" /run/systemd/resolve/resolv.conf | tee -a "$dumpFile"

#prints ip routing information
echo -e '====================\nIP Routing\n====================' | tee -a "$dumpFile"
ip route | tee -a "$dumpFile"

#prints arp table information
echo -e '====================\nARP Table\n====================' | tee -a "$dumpFile"
ip neighbor | tee -a "$dumpFile"

#pings google's ip address to ensure a live internet connection.
echo -e '====================\nTesting Connection via IP\n====================' | tee -a "$dumpFile"
ping -c 4 8.8.8.8 | tee -a "$dumpFile"

#pings google's hostname as well.
echo -e '====================\nTesting Connection via DNS\n====================' | tee -a "$dumpFile"
ping -c 4 google.com | tee -a "$dumpFile"

echo 'End of script. Output saved to '"$dumpFile" | tee -a "$dumpFile"
