#!/usr/bin/env bash

echo "Podaj nazwisko:"
IFS= read -r nazwisko || exit 1
echo "Podaj wiek w pełnych latach:"
read -r wiek || exit 1

if [[ ! $wiek =~ ^[0-9]{1,3}$ ]]; then
    echo "Podaj wiek jako liczbę całkowitą od 0 do 999." >&2
    exit 1
fi

tygodnie=$((10#$wiek * 52))
printf 'Nazwisko: %s\nWiek: %s\n' "$nazwisko" "$wiek" > dane.txt || exit 1
printf '%s ma przynajmniej %d przeżytych tygodni\n' "$nazwisko" "$tygodnie"
