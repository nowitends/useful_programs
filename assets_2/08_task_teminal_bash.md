# 08. Zadania: Terminal i Bash

## Zanim rozpoczniesz

Uruchom terminal (`Ctrl+Alt+T`) w systemie Linux, lub poprzez WSL jeśli masz Windowsa, macOS lub GitHub Codespaces. Przejdź do katalogu swojego repozytorium kursu.

Wpisz w terminalu:

```bash
history -c
```

wtedy historia zostanie wyczyszczona, a wszystkie polecenia wpisane w tym terminalu będą zapisane w historii.

Potem po wykonaniu wszystkich zadań możesz zapisać historię do pliku:

```bash
history > historia.txt
```

i ten plik umieścić w repozytorium na GitHubie. W ten sposób prowadzący zajęcia będzie mógł sprawdzić, czy wykonałeś wszystkie zadania.

Nie przejmuj się błędami. Jeżeli polecenie nie zadziała, spróbuj zrozumieć przyczynę i je poprawić. Nie usuwaj nieudanych prób z historii. Wpisuj polecenia kolejno, obserwując wyniki. 

W ostateczności, jeśli pracowałeś na kilku komputerach lub w kilku sesjach terminala, możesz załączyć kilka plików historii, np. `historia1.txt`, `historia2.txt`, …, aby pokazać wszystkie wykonane polecenia.

Oczywiście możesz też połączyć wszystkie pliki historii w jeden, np. w terminalu:

```bash
cat historia1.txt historia2.txt > historia.txt
```

i to ten plik umieścić w repozytorium. Wtedy prowadzący zajęcia będzie mógł sprawdzić, czy wykonałeś wszystkie zadania.

Druga rzecz: postaraj się pracować w katalogu `lista_bash`. Tam będą tworzone pliki i katalogu.

Na koniec pracy będziesz musiał spakować katalog `lista_bash` do zipa (polecenie w terminalu `zip -r lista_bash.zip lista_bash`) i też przesłać go na GitHub. Wtedy prowadzący zajęcia będzie mógł sprawdzić, czy wykonałeś wszystkie zadania.

---

## Zadanie 1. Gdzie jestem? – katalogi

**Wpisz kolejno** (osobno!) w terminalu:

```bash
pwd
ls
mkdir -p lista_bash
cd lista_bash
pwd
```

Czy zauważyłeś że:

- `pwd` pokazuje aktualny katalog, 

- `ls` jego zawartość, 

- `mkdir` tworzy katalog

- `cd` pozwala do niego przejść? 

Opcja `-p` pozwala utworzyć katalog, jeśli jeszcze nie istnieje.

**Teraz wróć o jeden poziom wyżej, sprawdź położenie i ponownie wejdź do katalogu ćwiczeń**. W tym celu ponownie (po kolei, osobno) wpisz w terminalu:

```bash
cd ..
pwd
cd lista_bash
pwd
```

**Samodzielnie:** utwórz podkatalog `dane` i sprawdź jego istnienie za pomocą `ls`.

Wszystkie dalsze zadania wykonuj w katalogu `lista_bash`.

## Zadanie 2. Tworzenie i zapisywanie plików tekstowych

W terminalu **utwórz pusty plik tekstowy** i zapisz do niego tekst (znowu po kolei osobno wpisując w terminalu):

```bash
touch notatka.txt
echo "Eksperyment fizyczny" > notatka.txt
cat notatka.txt
```

Dopisz w tym pliku poprzez terminal kolejne linie:

```bash
echo "Pomiar numer 1" >> notatka.txt
echo "Temperatura: 20 C" >> notatka.txt
cat notatka.txt
```

Oczekiwany wynik (po wywołaniu polecenia`cat notatka.txt`):

```text
Eksperyment fizyczny
Pomiar numer 1
Temperatura: 20 C
```

Powinieneś dostrzec, że`echo` wypisuje tekst. `>` zapisuje wynik do pliku, zastępując jego poprzednią zawartość; `>>` dopisuje tekst na końcu. `cat` wyświetla zawartość pliku.

**Samodzielnie:** dopisz czwartą linię z wynikiem Pomiaru numer 2 równym 27 C i wyświetl jeszcze raz cały plik.

## Zadanie 3. Kopiowanie i zmiana nazw plików

Skopiuj notatkę do katalogu `dane`, zmień nazwę kopii i sprawdź rezultat:

```bash
cp notatka.txt dane/kopia.txt
mv dane/kopia.txt dane/eksperyment.txt
ls -l dane
cat dane/eksperyment.txt
```

`cp` tworzy kopię, a `mv` przenosi plik lub zmienia jego nazwę. Oryginalny plik `notatka.txt` powinien nadal istnieć.

Wyświetl wszystkie pliki tekstowe z tego katalogu:

```bash
ls dane/*.txt
```

Gwiazdka `*` zastępuje dowolny ciąg znaków w nazwie pliku.

## Zadanie 4. Wczytywanie danych z pliku i proste obliczenia

Załóżmy, że w eksperymencie zmierzono drogę 20 m w czasie 5 s. Zapisz dane do dwóch plików:

```bash
echo 20 > droga.txt
echo 5 > czas.txt
```

Napisz programik w Teminalu (jako serię poleceń), który wczyta te wartości i obliczy prędkość średnią:

```bash
d=$(<droga.txt)
t=$(<czas.txt)
v=$((d / t))
echo "Predkosc: $v m/s"
```

Oczekiwany wynik:

```text
Predkosc: 4 m/s
```

Operator `<` kieruje zawartość pliku do zmiennej. `$((...))` pozwala wykonać obliczenia na liczbach całkowitych, zaś `echo` wyświetla w terminalu wynik. W tym przypadku prędkość wynosi 4 m/s.

## Zadanie 5. Czas – opóźnianie wykonywania poleceń

Wykonaj w terminalu serię komend (tym razem to wszytko to jest jedno polecenie!) które będą wyświetlały komunikaty z przerwami: (taki budzik)

```bash
echo "Start"; sleep 2; echo "Czekaj"; sleep 2; echo "Pobudka"
```

Czy zauważyłeś, że `sleep` wstrzymuje wykonywanie kolejnych poleceń na określoną liczbę sekund? W tym przypadku 2 sekundy?

## Zadanie 6. Pierwszy skrypt Bash

Skrypt to zwykły plik tekstowy zawierający polecenia, które komputer wykonuje kolejno.

**Krok 1.** Otwórz edytor tekstu w terminalu:

```bash
nano eksperyment.sh
```

**Krok 2.** W edytorze wpisz następujący kod:

```bash
#!/usr/bin/env bash

echo "Rozpoczynam eksperyment"
sleep 2
echo "Trwa pomiar"
sleep 2
echo "Eksperyment zakonczony"
```

Pierwsza linia (`#!`) wskazuje interpreter, który ma wykonać skrypt. Rozszerzenie `.sh` jest przyjętą konwencją nazewniczą.

**Krok 3.** W `nano` zapisz plik: `Ctrl+O`, następnie Enter. Wyjdź z edytora: `Ctrl+X`. Jeżeli `nano` nie jest dostępny, możesz użyć edytora VS Code, zapisując plik jako zwykły tekst z zakończeniami linii LF.

**Krok 4.** Uruchom skrypt na dwa sposoby:

```bash
bash eksperyment.sh
```

W tym przypadku przekazujesz plik bezpośrednio do programu Bash. Nie potrzebujesz uprawnienia do wykonywania pliku. Aby uruchomić skrypt bezpośrednio, nadaj mu uprawnienie do wykonywania:

```bash
chmod u+x eksperyment.sh
```

Uruchom go w terminalu:

```bash
./eksperyment.sh
```

`chmod u+x` dodaje właścicielowi pliku uprawnienie do wykonywania.

**Samodzielnie:** zmień czas pierwszego oczekiwania na 5 sekund i dodaj na końcu komunikat `Dane gotowe do analizy`. Uruchom zmieniony skrypt.

## Zadanie 8. Sto plików bez stu kliknięć – pętla `for`

Wyobraź sobie, że urządzenie pomiarowe ma zapisać 100 wyników do osobnych plików. Zamiast tworzyć każdy ręcznie, użyj pętli.

Zacznij od prostego przykładu w terminalu:

```bash
for i in 1 2 3; do
    echo "Pomiar $i"
done
```

Bash może wyświetlać dodatkowy znak zachęty `>` podczas wpisywania kolejnych linii. Nie wpisuj tego znaku – wpisuj tylko kod. Pętla wykona się po wpisaniu `done` i naciśnięciu Enter.

Teraz utwórz katalog `pomiary` i dokładnie 100 plików:

```bash
mkdir -p pomiary
for i in {01..99} 100; do
    touch "pomiary/$i.txt"
done
```

Sprawdź efekt:

```bash
ls pomiary
ls -1 pomiary | wc -l
```

Nazwy plików to `01.txt`, `02.txt`, …, `99.txt`, `100.txt`. Sam zakres 01–99 zawiera 99 liczb, dlatego dodajemy 100.

`for` powtarza polecenia dla kolejnych wartości zmiennej `i`. `|` przekazuje wynik jednego polecenia do kolejnego, a `wc -l` liczy linie. W nowym katalogu zawierającym tylko te pliki powinieneś otrzymać wynik `100`.

W razie potrzeby możesz przerwać działający skrypt kombinacją `Ctrl+C`.

## Zadanie 9. Pętla `while`

Wrzuć za pomocą skryptu `parzyste.sh` do pliku `parzyste.txt` wszystkie liczby parzyste od 2 do 100. W terminalu utwórz plik:

```bash
nano parzyste.sh
```

Wpisz w nim poniższy kod:

```bash
#!/usr/bin/env bash
i=2
while [ $i -le 100 ]; do
    echo $i >> parzyste.txt
    i=$((i + 2))
done
```

Nadaj uprawnienia do wykonywania i uruchom skrypt:

```bash
chmod u+x parzyste.sh
```

Uruchom go w terminalu:

```bash
./parzyste.sh
```

Sprawdź zawartość pliku:

```bash
cat parzyste.txt
```

W razie potrzeby możesz przerwać działający skrypt kombinacją `Ctrl+C`.

## Zadanie 10. Start rakiety!

Napisz skrypt symulujący odliczanie przed startem rakiety. Kolejne liczby mają pojawiać się na ekranie w odstępach około jednej sekundy.

Utwórz plik:

```bash
nano rakieta.sh
```

Na początek wykorzystaj poniższy przykład trzysekundowego liczenia:

```bash
#!/usr/bin/env bash

echo "Rozpoczynam odliczanie"
for i in {1..3}; do
    echo "$i"
    sleep 1
done
```

**Samodzielnie:** zmodyfikuj skrypt, aby odliczał od 10 do 1. Po zakończeniu pętli dodaj polecenie wyświetlające napis `Start!`. Zapisz skrypt, nadaj mu uprawnienia i uruchom go:

```bash
chmod u+x rakieta.sh
./rakieta.sh
```

Oczekiwany efekt (kolejne liczby pojawiają się stopniowo):

```text
Rozpoczynam odliczanie
10
9
8
7
6
5
4
3
2
1
Start!
```

W razie potrzeby możesz przerwać działający skrypt kombinacją `Ctrl+C`.

---

## Zadanie 11. Rozmowa z komputerem – zmienne i klawiatura

Zrób program w bash, który poprosi użytkownika o podanie z klawiatury nazwiska i wieku, a następnie zapisze te dane do pliku tekstowego a także wyświetli je w terminalu pisząc: "<Nazwisko> ma przynajmniej 52* <wiek> przeżytych tygodni".

W Nano utwórz plik `dane.sh` i wpisz poniższy kod:

```bash
#!/usr/bin/env bash
echo "Podaj nazwisko:"
read nazwisko
echo "Podaj wiek w latach:"
read wiek
echo "$nazwisko ma przynajmniej $((wiek * 52)) przeżytych tygodni" > dane.txt
cat dane.txt
```

Jeśli nie zadziała, spróbuj kodu:

```bash
#!/usr/bin/env bash

echo "Podaj nazwisko:"
read -r nazwisko

echo "Podaj wiek w pełnych latach:"
read -r wiek

printf 'Nazwisko: %s\nWiek: %s\n' "$nazwisko" "$wiek" > dane.txt
echo "$nazwisko ma przynajmniej $((wiek * 52)) przeżytych tygodni"
```

W terminalu nadaj uprawnienia do wykonywania i uruchom skrypt:

```bash
chmod u+x dane.sh
```

Następnie uruchom go:

```bash
./dane.sh
```

i zrealizuj rozmowę z komputerem. Wpisz swoje nazwisko i wiek, a następnie sprawdź zawartość pliku `dane.txt`:

```bash
cat dane.txt
```