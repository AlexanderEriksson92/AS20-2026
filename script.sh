#!/bin/bash
BLUE='\033[0;34m'
RESET='\033[0m'
clear
echo -e "${BLUE}================================="
echo "   SYSTEMINFO - LINUX"
echo -e "=================================${RESET}"
echo ""
echo -e "${BLUE}[+] ANVÄNDARINFORMATION${RESET}"
echo "Aktuell användare: "
echo $USER
echo "Datum: $(date '+%Y-%m-%d %H:%M:%S')"
echo ""
echo -e "${BLUE} Användare med aktivt shell --- ${RESET}"
cat /etc/passwd | grep "sh$"
echo ""
echo -e "${BLUE}[+] SYTEMINFORMATION${RESET}"
uname -a
echo ""
echo -e "${BLUE}[+] HÅRDVARA ${RESET}"
lscpu | grep "Model name" | sed 's/Model name:\s*/CPU: /'
free -h | awk '/^Mem:/ {print "RAM: " $3 " använt av totalt " $2}'
echo ""
echo -e "${BLUE}[+] NÄTVERK ${RESET}"
echo "Nätverksinterace och IP-adresser: "
ip a
echo ""
echo "Routingtabell: "
ip route
echo""
echo -e "${BLUE}[+] AKTIVA PROCESSER ${RESET}"
ps aux --sort=-%cpu | head -n12
