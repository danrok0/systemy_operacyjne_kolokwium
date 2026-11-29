#!/bin/bash

zrodlo="miejsce1"
bufor="bufor"
limit_bufora=3
licznik=0

# Dopóki w folderze źródłowym są jakieś pliki
while [[ $(ls "$zrodlo" | wc -l) -gt 0 ]]; do
    ilosc_w_buforze=$(ls "$bufor" | wc -l)
    
    if [[ $ilosc_w_buforze -lt $limit_bufora ]]; then
        # Pobieramy nazwę pierwszego pliku i przenosimy go
        plik=$(ls "$zrodlo" | head -n 1)
        mv "$zrodlo/$plik" "$bufor/"
        licznik=$((licznik + 1))
    else
        # Bufor pełny – czekamy chwilę
        sleep 1
    fi
done

# Zwracamy liczbę przeniesionych plików jako kod wyjścia (0-255)
exit $licznik
