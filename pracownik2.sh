#!/bin/bash

bufor="bufor"
cel="miejsce2"
licznik=0
koniec_dostaw=0

# Odbiór sygnału od nadzorcy, że Pracownik 1 zakończył pracę
trap "koniec_dostaw=1" SIGUSR1

while true; do
    ilosc_w_buforze=$(ls "$bufor" | wc -l)
    
    if [[ $ilosc_w_buforze -gt 0 ]]; then
        plik=$(ls "$bufor" | head -n 1)
        mv "$bufor/$plik" "$cel/"
        licznik=$((licznik + 1))
    elif [[ $koniec_dostaw -eq 1 ]]; then
        # Bufor jest pusty i dostaw już nie będzie – kończymy pętlę
        break
    else
        # Bufor chwilowo pusty, ale Pracownik 1 jeszcze działa
        sleep 1
    fi
done

# Zwracamy liczbę przeniesionych plików jako kod wyjścia (0-255)
exit $licznik


#mkdir -p miejsce1 bufor miejsce2
#touch miejsce1/plik{1..10}
#chmod +x nadzorca.sh pracownik1.sh pracownik2.sh

#terminal 1 ./nadzorca.sh
#terminal 2 kill -s SIGUSR1 <PID_nadzorcy>
