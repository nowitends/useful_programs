# 07. Grafika naukowa i użytkowa

Grafika w pracy naukowej może być wykresem danych, schematem aparatury, diagramem zależności, ilustracją koncepcyjną albo elementem prezentacji. Nie każdą grafikę tworzymy tym samym narzędziem.

| Narzędzie | Zastosowanie |
| --- | --- |
| **Inkscape** | grafika wektorowa, schematy, diagramy |
| **IrfanView** | konwersja, skalowanie i operacje wsadowe |
| **AI image tools** | ilustracje koncepcyjne, warianty i infografiki |
| **TikZ** oraz **TikZiT** | diagramy zintegrowane z LaTeX-em oraz wizualna edycja wybranych diagramów TikZ |

---

# Raster i wektor

## Grafika rastrowa

Grafika rastrowa składa się z pikseli.

Typowe formaty:

~~~text
PNG
JPG
GIF
TIFF
~~~

Obraz:

~~~text
1200 × 800 px
~~~
ma 1200 pikseli w poziomie i 800 w pionie.

Raster dobrze nadaje się do:

- zdjęć,
- zrzutów ekranu,
- obrazów generowanych przez AI,
- wyników symulacji zapisanych jako obraz.

Jeżeli mały raster mocno powiększymy, zaczniemy widzieć piksele. Samo zwiększenie liczby pikseli nie odzyskuje informacji, której wcześniej w obrazie nie było.

---

## Grafika wektorowa

Grafika wektorowa przechowuje obiekty geometryczne:

- linie,
- krzywe,
- okręgi,
- prostokąty,
- tekst.

Typowy format:

~~~text
SVG
~~~

Zamiast pamiętać kolor każdego piksela, plik może przechowywać informację w rodzaju:

~~~text
narysuj okrąg
o środku (100,100)
i promieniu 40
~~~

Dlatego grafikę wektorową można zwykle skalować bez utraty ostrości.

---

## Kiedy którego formatu użyć?

| Materiał | Dobry wybór |
| --- | --- |
| zdjęcie | JPG / PNG |
| zrzut ekranu | PNG |
| logo | SVG / PDF |
| schemat | SVG / PDF |
| diagram do publikacji | SVG / PDF / TikZ |
| wykres naukowy | PDF / SVG albo dobrej jakości PNG |
| ilustracja AI | zwykle PNG / JPG |

Dobra zasada:

> Jeśli grafika składa się głównie z linii, tekstu i prostych kształtów, warto rozważyć format wektorowy lub PNG.

---

# Rozdzielczość i DPI

Rozmiar obrazu na ekranie opisujemy zwykle liczbą pikseli.

Przykład:

~~~text
1920 × 1080 px
~~~

W druku często używamy pojęcia **DPI — dots per inch**.

Jeżeli chcemy wydrukować obraz o szerokości $6\,\mathrm{in}$ z rozdzielczością $300\,\mathrm{dpi}$, potrzebujemy:

$$
6\cdot300=1800
$$

pikseli w poziomie.

Obraz o szerokości $10\,\mathrm{cm}$ ma około:

$$
\frac{10}{2.54}\approx3.94\,\mathrm{in}
$$

Przy $300\,\mathrm{dpi}$ daje to około:

$$
3.94\cdot300\approx1182
$$

piksele.

DPI ma szczególne znaczenie dla grafiki rastrowej przeznaczonej do druku.

---

# PNG, JPG, SVG i PDF

## PNG

PNG stosuje kompresję bezstratną. Dobrze nadaje się do wykresów, zrzutów ekranu i grafiki z przezroczystością.

## JPG

JPG stosuje kompresję stratną. Dobrze nadaje się do zdjęć, ale zwykle gorzej do diagramów z cienkimi liniami i tekstem.

## SVG

SVG jest tekstowym formatem wektorowym opartym na XML.

Przykład:

~~~xml
<svg
    xmlns="http://www.w3.org/2000/svg"
    width="300"
    height="120"
>
    <circle
        cx="60"
        cy="60"
        r="35"
        fill="none"
        stroke="black"
    />

    <text
        x="120"
        y="65"
        font-size="24"
    >
        wynik
    </text>
</svg>
~~~

Po otwarciu w przeglądarce zobaczymy okrąg i tekst.

## PDF

PDF może przechowywać grafikę wektorową.

Przykład komendy eksportu z Matplotlib:

~~~python
plt.savefig("plot.pdf")
~~~

Taki wykres może zachować ostre linie i tekst przy powiększaniu. Nie każdy PDF jest jednak automatycznie wektorowy. PDF może również zawierać zwykły raster.

---

# Inkscape

## Co to jest Inkscape?

**Inkscape** (https://inkscape.org/) jest edytorem grafiki wektorowej. Jego podstawowym formatem jest SVG.

Nadaje się bardzo dobrze do:

- schematów,
- ikon,
- diagramów,
- prostych ilustracji naukowych,
- składania kilku elementów,
- eksportu do SVG, PDF i PNG.

---

## Proste obiekty

W Inkscape możemy tworzyć:

- prostokąty,
- elipsy,
- linie,
- krzywe Béziera,
- tekst,
- strzałki.

Wiele dobrych diagramów technicznych powstaje z bardzo prostego zestawu:

~~~text
prostokąt + strzałka + tekst
~~~

---

## Wyrównanie i odstępy

Przy schematach bardzo ważne są:

- **Align** — wyrównanie,
- **Distribute** — równomierne rozłożenie,
- **Snap** — przyciąganie do punktów i prowadnic.

Trzy prawie równo ustawione elementy wyglądają gorzej niż trzy dokładnie wyrównane.

---

## Grupowanie

Kilka elementów można połączyć w grupę i potem wspólnie przesuwać. Skrót klawiszowy to `Ctrl+G`. Rozgrupowanie odbywa się skrótem `Ctrl+Shift+G`.

Przykład:

~~~text
[okrąg] + [tekst "A"]
          ↓
        grupa
~~~

Po zgrupowaniu można przesuwać całość jako jeden obiekt.

---

## Warstwy

Przy większym rysunku wygodny może być podział:

~~~text
warstwa 1 — tło
warstwa 2 — główny diagram
warstwa 3 — opisy
warstwa 4 — adnotacje
~~~

Warstwy ułatwiają ukrywanie i blokowanie fragmentów grafiki.

---

## Krzywe i węzły

Ścieżka wektorowa składa się z węzłów i odcinków lub krzywych między nimi.

Warto umieć:

- dodać węzeł,
- przesunąć węzeł,
- zmienić kształt krzywej,
- zamknąć ścieżkę.

Skróty klawiszowe przy pracy z krzywymi i węzłami:

- `N` — dodaj węzeł,
- `F1` — przesuwanie węzłów,
- `F2` — edycja krzywych,
- `Shift+Ctrl+C` — zamknij ścieżkę.
  
---

# Tekst w grafice

Tekst powinien być czytelny w **docelowym rozmiarze** grafiki.

Rysunek może wyglądać dobrze na całym ekranie, ale po zmniejszeniu do szerokości $8\,\mathrm{cm}$ podpisy mogą stać się nieczytelne.

Dlatego grafikę warto obejrzeć również w takim rozmiarze, w jakim trafi do raportu lub prezentacji.

---

# Eksport

Typowy workflow:

~~~text
diagram.svg
    ↓
eksport
    ↓
diagram.pdf
diagram.png
~~~

Mamy możliwość wyboru formatu w zależności od potrzeb: SVG zachowujemy jako źródło edytowalne, PDF może trafić do LaTeX-a, PNG może być użyty na stronie WWW lub w prezentacji.

---

## Dobre materiały o Inkscape

- [Inkscape — Tutorials](https://inkscape.org/learn/tutorials/)
- [Inkscape — Learn](https://inkscape.org/learn/)
- [Inkscape Manual](https://inkscape-manuals.readthedocs.io/)

---

# AI i grafika

## Gdzie AI jest użyteczne?

Generatywne modele obrazu mogą dobrze sprawdzić się przy:

- ilustracjach koncepcyjnych,
- ikonach,
- grafice promocyjnej,
- wariantach stylistycznych,
- prostych infografikach,
- inspiracji wizualnej,
- edycji istniejących ilustracji.

---

## Ilustracja to nie wynik naukowy

AI nie powinno być traktowane jako źródło danych naukowych.

Jeżeli model wygeneruje wykres, mapę, zdjęcie aparatury albo strukturę techniczną, nie wolno zakładać, że szczegóły są poprawne tylko dlatego, że obraz wygląda realistycznie.

Bezpieczniejszy przykład:

~~~text
Wygeneruj minimalistyczną ilustrację koncepcyjną pokazującą przepływ:
dane → analiza → wynik.
~~~

Ryzykowny przykład:

~~~text
Wygeneruj wykres wyników eksperymentu, którego danych nie posiadamy.
~~~

---

# Dobry prompt do obrazu

Prompt graficzny również może być specyfikacją.

Przykład:

~~~text
Cel:
ilustracja koncepcyjna do slajdu o analizie danych.

Kompozycja:
laptop po lewej,
wykres liniowy po prawej,
między nimi jedna strzałka.

Styl:
minimalistyczna grafika, jasne tło, bez fotorealizmu.

Ograniczenia:
bez dodatkowego tekstu, bez logo, bez znaków wodnych, bez liczb udających dane.

Format:
poziomy 16:9.
~~~

To dużo bardziej kontrolowane niż:

~~~text
zrób fajną grafikę o danych
~~~

---

# Iteracja i review grafiki AI

Typowy workflow:

~~~text
prompt
  ↓
obraz 1
  ↓
ocena
  ↓
konkretna poprawka
  ↓
obraz 2
  ↓
kontrola
~~~

Jeśli obraz AI jest częścią projektu, warto zachować:

~~~text
ai_prompt.md
ai_image.png
ai_review.md
~~~

Dzięki temu trzy lata temu można było już tworzyć widowiskowe grafiki: 

- [https://www.instagram.com/remigiuszdurka2024/](https://www.instagram.com/remigiuszdurka2024/).

Aktualnie możliwe jest generowanie grafiki, zaznaczanie fragmentów, edycja elementów — coś, co kiedyś wymagało biegłości Photoshopa, a teraz można zrobić w kilka sekund przy pomocy AI.


---

# IrfanView

## Po co proste narzędzie?

Nie każda operacja wymaga rozbudowanego edytora.

Czasem chcemy tylko:

- sprawdzić wymiary,
- zmienić format,
- zmniejszyć rozdzielczość,
- przyciąć obraz,
- wykonać tę samą operację na wielu plikach.

Do takich zadań wygodny jest **IrfanView**.

---

## Skalowanie

Załóżmy, że mamy obraz:

~~~text
2400 × 1600 px
~~~

a potrzebujemy wersji o szerokości:

~~~text
1200 px
~~~

Przy zachowaniu proporcji wysokość wyniesie:

$$
1600\cdot\frac{1200}{2400}=800
$$

czyli:

~~~text
1200 × 800 px
~~~

**Instrukcja:** Menu "Image" → "Resize/Resample" i wprowadź nowe wymiary.

## Konwersja

Zmiana nazwy:

~~~text
obraz.jpg → obraz.png
~~~

nie jest konwersją formatu.

Program musi rzeczywiście odczytać dane w jednym formacie i zapisać je w drugim.

**Instrukcja:** Menu "File" → "Save As" i wybierz nowy format pliku.

---

## Operacje wsadowe

**Batch processing** oznacza wykonanie tej samej operacji na wielu plikach.

Przykład:

~~~text
image01.png
image02.png
image03.png
      ↓
zmniejsz do szerokości 800 px
      ↓
small_01.png
small_02.png
small_03.png
~~~

To bardzo praktyczne przy przygotowaniu wielu grafik do strony lub prezentacji.

**Instrukcja:** Menu "File" → "Batch Conversion/Rename" i wybierz operację oraz pliki do przetworzenia.

Opcje z menu "Batch Conversion/Rename" pozwalają na wybór formatu docelowego, zmianę rozmiaru, dodanie prefiksów lub sufiksów do nazw plików i inne operacje wsadowe.

Z zaawansowanymi opcjami można również ustawić filtry, zmienić jakość kompresji i inne parametry przetwarzania wsadowego, w tym zamianę na czarno-białe lub dodanie podpisów do obrazów.

---

## Dobre materiały o IrfanView

- [IrfanView](https://www.irfanview.com/)
- [IrfanView — FAQ](https://www.irfanview.com/faq.htm)

---

# TikZ

## Co to jest TikZ?

**TikZ** jest warstwą składniową pakietu PGF do tworzenia grafiki bezpośrednio w TeX-u.

Zamiast rysować diagram myszką, opisujemy go tekstowo.

Przykład:

~~~latex
\begin{tikzpicture}

\node (data) at (0,0) {Dane};
\node (analysis) at (3,0) {Analiza};
\node (result) at (6,0) {Wynik};

\draw[->] (data) -- (analysis);
\draw[->] (analysis) -- (result);

\end{tikzpicture}
~~~

Efekt logiczny:

~~~text
Dane → Analiza → Wynik
~~~

---

## Minimalny dokument TikZ

~~~latex
\documentclass{standalone}

\usepackage{tikz}

\begin{document}

\begin{tikzpicture}

\draw (0,0) circle (1);

\end{tikzpicture}

\end{document}
~~~

Po kompilacji otrzymamy mały PDF z okręgiem.

---

## Węzły

~~~latex
\node (A) at (0,0) {A};
\node (B) at (3,0) {B};

\draw[->] (A) -- (B);
~~~

Nazwy `A` i `B` pozwalają później odwoływać się do położenia węzłów.

---

## Style

Zamiast powtarzać wygląd każdego węzła, możemy zdefiniować styl.

~~~latex
\begin{tikzpicture}[
    box/.style={
        draw,
        rounded corners,
        minimum width=2.5cm,
        minimum height=1cm
    }
]

\node[box] (a) at (0,0) {Dane};
\node[box] (b) at (4,0) {Wynik};

\draw[->] (a) -- (b);

\end{tikzpicture}
~~~

Zmiana definicji `box` zmienia wszystkie węzły korzystające z tego stylu.

---

# TikZiT

**TikZiT** jest graficznym edytorem wybranych diagramów TikZ.

Dobrze nadaje się do diagramów typu:

- węzły,
- krawędzie,
- połączenia,
- powtarzalne style.

Workflow:

~~~text
edycja wizualna
      ↓
kod TikZ
      ↓
LaTeX
      ↓
PDF
~~~

Materiały:

- [TikZiT](https://tikzit.github.io/)
- [PGF/TikZ na CTAN](https://ctan.org/pkg/pgf)

---

# Inkscape czy TikZ?

| Sytuacja | Dobry wybór |
| --- | --- |
| swobodny diagram z wieloma kształtami | Inkscape |
| logo lub ikona | Inkscape |
| diagram związany z matematyką | TikZ |
| grafika wersjonowana razem z kodem | TikZ |
| szybka ręczna korekta położenia | Inkscape |
| diagram węzły–krawędzie | TikZ / TikZiT |

Do niedawna nie było jednego narzędzia najlepszego do wszystkiego.Tera AI może wygenerować zarówno grafikę rastrową, jak i wektorową, a nawet kod TikZ.