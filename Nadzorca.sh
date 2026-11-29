#!/bin/bash

start=0
pid1=""
pid2=""

# Reakcja na SIGUSR1: dajemy znak pętli głównej, żeby ruszyła
function start_pracy {
    start=1
}

# Reakcja na SIGINT (Ctrl+C): zabijamy oba procesy i kończymy
function przerwij_prace {
    echo "Przerwano symulację!"
    [[ -n "$pid1" ]] && kill "$pid1" 2>/dev/null
    [[ -n "$pid2" ]] && kill "$pid2" 2>/dev/null
    exit 0
}

trap start_pracy SIGUSR1
trap przerwij_prace SIGINT

echo "Nadzorca gotowy. Mój PID: $$. Wyślij SIGUSR1, aby rozpocząć."

# 1. Czekamy na sygnał SIGUSR1
while [[ $start -eq 0 ]]; do
    sleep 1
done

# 2. Uruchamiamy oba procesy w tle i łapiemy ich PID-y
echo "Uruchamiam pracownika 1 i pracownika 2..."
./pracownik1.sh &
pid1=$!

./pracownik2.sh &
pid2=$!

# 3. Czekamy na zakończenie pracownika 1 i pobieramy jego wynik
wait $pid1
wynik1=$?
echo "Pracownik 1 zakończył pracę. Przeniósł: $wynik1"

# 4. Informujemy pracownika 2, że pracownik 1 już skończył
kill -s SIGUSR1 $pid2 2>/dev/null

# 5. Czekamy na zakończenie pracownika 2 i pobieramy jego wynik
wait $pid2
wynik2=$?
echo "Pracownik 2 zakończył pracę. Przeniósł: $wynik2"

echo "Symulacja zakończona pomyślnie."
exit 0
