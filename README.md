# Networking-Scripts
Bash scripts for collecting network information to a file and network troubleshooting.

---
# Network Dump Scripts
Two separate scripts for CentOS and Ubuntu systems.
The scripts should be ran from the home directory in directories named 'CentOSnetworkReports' and 'UbuntuNetworkReports' respectively; with a directory named 'logs' inside.
The script will print multiple network commands to the terminal, while also saving their outputs to a textfile which will be named by the date (MM.DD.YYYY) and name of the current user followed by 'network-information-dump.txt'. This will be saved to the 'logs' directory.
The contents of the script include commands from ip, networkctl, nmcli, iproute, ip neigh and ping; as well as reading from resolv.conf.

---
# Network Troubleshooting Script
Singular script that can be ran from anywhere, as it does not require a specific location for saving information.
The script prompts user to select their distribution, either CentOS or Ubuntu, then proceeds through a series of troubleshooting commands, with some additional notes on their outputs. Commands include ping, ip, nmcli, traceroute and networkctl; as well as reading from resolv.conf.
