#!/usr/bin/env bash

set -e
set -o history
history -c

# 1. Katalog roboczy
pwd
ls
mkdir -p lista_bash
cd lista_bash
pwd
cd ..
pwd
cd lista_bash
pwd
mkdir -p dane
ls

# 2. Notatka z dwoma pomiarami
touch notatka.txt
echo 'Eksperyment fizyczny' > notatka.txt
cat notatka.txt
echo 'Pomiar numer 1' >> notatka.txt
echo 'Temperatura: 20 C' >> notatka.txt
cat notatka.txt
echo 'Temperatura pomiaru numer 2: 27 C' >> notatka.txt
cat notatka.txt

# 3. Kopiowanie i zmiana nazwy
cp notatka.txt dane/kopia.txt
mv dane/kopia.txt dane/eksperyment.txt
ls -l dane
cat dane/eksperyment.txt
ls dane/*.txt

# 4. Prędkość średnia
echo 20 > droga.txt
echo 5 > czas.txt
d=$(<droga.txt)
t=$(<czas.txt)
v=$((d / t))
echo "Predkosc: $v m/s"

# 5. Budzik
echo 'Start'; sleep 2; echo 'Czekaj'; sleep 2; echo 'Pobudka'

# 6. Dwa sposoby uruchomienia skryptu
bash eksperyment.sh
chmod u+x eksperyment.sh
./eksperyment.sh

# 8. Pętla for i sto plików
for i in 1 2 3; do echo "Pomiar $i"; done
mkdir -p pomiary
for i in {01..99} 100; do : >> "pomiary/$i.txt"; done
ls pomiary
ls -1 pomiary | wc -l

# 9. Pętla while
chmod u+x parzyste.sh
./parzyste.sh
cat parzyste.txt

# 10. Odliczanie
chmod u+x rakieta.sh
./rakieta.sh

# 11. Przykładowe dane wpisane na standardowe wejście
chmod u+x dane.sh
printf 'Kowalski\n20\n' | ./dane.sh
cat dane.txt

cd ..
history > historia.txt
