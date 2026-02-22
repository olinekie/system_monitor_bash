System monitor w Bashu

Program w Bashu do monitorowania podstawowych informacji o systemie Linux przy użyciu menu tekstowego.

Funkcje
- wyświetlanie daty i czasu
- informacje o procesorze
- aktualne zyżycie pamięci RAM
- informacje o dyskach
- lista aktywnych procesów
- generowanie raportu do pliku
- zapisywanie działań do pliku

Wymagania
- system Linux (np. Ubuntu)
- Bash
- uprawnienia administratora (sudo)
- polecenia lscpu, free, df, top

Uruchamianie
chmod +x monitor.sh
sudo ./monitor.sh

Pliki projektu
- monitor.sh - główny skrypt programu
- raport.txt - generowany raport
- system_monitor_log.txt - plik z logami

Cel programu
Program został stworzony w celu usprawnienia procesu odczytywania potrzebnych informacji oraz w celu nauki pracy w systemie Linux, zwłaszcza podstaw skryptowania w Bash.
