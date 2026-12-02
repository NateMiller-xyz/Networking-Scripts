#!/bin/bash

echo "======Network Troubleshooting======"
echo -e "\nPlease select your Linux distribution:\n1. CentOS\n2.Ubuntu"

#saves user input to $serverChoice
read -p "(Enter 1 or 2:)" serverChoice

#if the user selects the option for CentOS
if [ "$serverChoice" = "1" ]; then
	echo "You have selected CentOS."
	echo -e "\n\n\n======Testing Internet Connection...======"
	ping -c 4 8.8.8.8

	echo -e "\n\n\n======Testing DNS...======"
	ping -c 4 google.com

	echo -e "\n\n\n======Checking IP Address======"
	#only prints ipv4 addresses
	ip -brief -4 addr
	echo "IP address and related settings can be modified with the command sudo nmtui."

	echo -e "\n\n\n======Checking Network Adapters======"
	nmcli device status
	echo "If devices show up as disconnected, there may be an issue with the physical connection to the system."

	echo -e "\n\n\n======Checking DNS Servers======"
	#only grabs ipv4 addresses
	grep -E ^"nameserver\s[0-9]*\.[0-9]" /etc/resolv.conf
	echo "DNS servers can also be modified using nmtui, or by modifying the file /etc/resolv.conf."

	echo -e "\n\n\n======Tracing Route...======"
	traceroute google.com

#if the user selects the option for Ubuntu
elif [ "$serverChoice" = "2" ]; then
	echo "You have selected Ubuntu."
	echo -e "\n\n\n======Testing Internet Connection...======"
	ping -c 4 8.8.8.8

	echo -e "\n\n\n======Testing DNS...======"
	ping -c 4 google.com

	echo -e "\n\n\n======Checking IP Address======"
	#only prints ipv4 addresses
	ip -brief -4 addr
	echo "IP address and related settings can be changed by modifying the file /etc/netplan/00-installer-config.yaml; followed by sudo netplan try and sudo netplan apply."

	echo -e "\n\n\n======Checking Network Adapters======"
	networkctl list
	echo "If devices show up as no-carrier, there may be an issue with the physical connection to the system."

	echo -e "\n\n\n======Checking DNS Servers======"
	#only grabs ipv4 addresses
	grep -E ^"nameserver\s[0-9]*\.[0-9]" /run/systemd/resolve/resolv.conf
	echo "DNS servers can also be changed by modifying the file /etc/netplan/00-installer-config.yaml; followed by sudo netplan try and sudo netplan apply."

	echo -e "\n\n\n======Tracing Route...======"
	traceroute google.com
fi
