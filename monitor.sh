#!/bin/bash

if [ "$EUID" -ne 0 ]; then
echo -e "\e[31mUruchom program jako root (sudo ./monitor.sh)\e[0m"
exit
fi

log() {
echo "$(date '+%d-%m-%Y %H:%M:%S') - $1" >> "system_monitor_log.txt"
}

while true; do
clear
echo -e "\e[32m====MENU===="
echo "1. Data i czas"
echo "2. Procesor"
echo "3. Aktualne zużycie pamięci"
echo "4. Dysk"
echo "5. Lista aktywnych procesów"
echo "6. Wygeneruj raport"
echo -e "0. Koniec\e[0m"
echo
read -p "Wybierz opcję " opcja
case $opcja in
1)
clear
echo -e "\e[36mData i czas\e[0m"
date
uptime
log "Sprawdzono datę i czas"
;;
2)
clear
echo -e "\e[36mProcesor\e[0m"
lscpu | head -15
log "Sprawdzono procesor"
;;
3)
clear
echo -e "\e[36mAktualne zużycie pamięci\e[0m"
free -m
log "Sprawdzono aktualne zużycie pamięci"
;;
4)
clear
echo -e "\e[36mDysk\e[0m"
df -h
log "Sprawdzono dysk"
;;
5)
clear
echo -e "\e[36mLista aktywnych procesów\e[0m"
top -b -n 1 | head -20
log "Sprawdzono listę aktywnych procesów"
;;
6)
clear
echo -e "\e[34mTrwa generowanie raportu...\e[0m"
{
echo "====RAPORT===="
date
uptime
lscpu | head -15
free -m
df -h
top -b -n 1 | head -20
} > raport.txt
echo -e "\e[32mPomyślnie wygenerowano raport\e[0m"
log "Wygenerowano raport"
;;
0)
echo -e "\e[34mZamknięto program\e[0m"
log "Zamknięto program"
exit
;;
*)
echo -e "\e[31mNiepoprawna opcja\e[0m"
sleep 1
;;
esac
read -p "Naciśnij enter, by powrócić"
done
