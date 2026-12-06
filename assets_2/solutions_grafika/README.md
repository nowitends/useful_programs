# Rozwiązania — Grafika użytkowa i naukowa

| Zadanie | Wynik |
| --- | --- |
| 01. Zrzut | `wfia.png` — ujęcie lotnicze z filmu otwierającego [publiczną stronę WFiA UWr](https://wfa.uwr.edu.pl/), klatka z 0,5 s. |
| 02. Panorama | `panorama.png` — górny rząd z fragmentów `68` i `13`, dolny z `47` i `24`. |
| 03. Batch | Dziesięć obrazów po obrocie w prawo, przeskalowaniu do 50%, konwersji do skali szarości i dodaniu podpisu `Copyright`. |
| 04. SVG | `fizyka.svg` — czerwony okrąg, niebieski kwadrat i wyśrodkowany napis. |
| 05. Pokój | `room.png` — pokój przykładowego studenta fizyki. |
| 06. Infografika | `iconographic.png` — polska i angielska wersja grafiki o szlakach na Śnieżkę. `sniezka_en.png` zawiera samą angielską wersję. |
| 07. Nauka | `thomson_en.png` — tłumaczenie i korekta schematu oraz zapisu wyniku. `nauka_v2.png` — analogiczna infografika o Marii Skłodowskiej-Curie. Obie mają źródła SVG. |
| 08. Notatka | `notatka.png` oraz `notatka.svg` — schemat z materiałów, dwa prawa Kirchhoffa i wyliczony odczyt amperomierza. |
| 09. Plakat | `poster.png` oraz `poster.svg` — XLVI Sympozjum Maxa Borna. Schemat pokazuje związki między tematami konferencji. |
| 10. TikZiT | `final.pdf`, `final.tex`, `geometria.tikzstyles` i 24 pliki `.tikz` w `rysunki`. Polecenie `pdflatex final.tex` należy uruchomić dwukrotnie z katalogu `10_AI_TikZiT`, aby odświeżyć spis treści. |

Klatkę z filmu wyodrębniłem bezpośrednio. Panoramę, obrót wsadowy i zestawienie infografik wykonałem w Pillow. Edytowalne grafiki SVG wyeksportowałem do PNG w Inkscape. Pliki `.tikz` mają składnię TikZiT i zostały sprawdzone przez kompilację PDF w LaTeX-u.

Do przerobienia pokoju i tłumaczenia grafiki o Śnieżce użyłem wbudowanego generatora obrazów. Polecenia dla generatora dotyczyły zachowania perspektywy pokoju przy dodaniu stanowiska do nauki fizyki i programowania oraz przetłumaczenia pięciu kart szlaków przy zachowaniu oryginalnego układu, ilustracji, dystansów, stopni trudności i czasów przejścia.

## Źródła do zadań 07 i 09

- [Eksperymenty J. J. Thomsona, American Institute of Physics](https://history.aip.org/exhibits/electron/jj1897.htm).
- [Wykład noblowski Pierre’a Curie o substancjach promieniotwórczych](https://www.nobelprize.org/uploads/2018/06/pierre-curie-lecture.pdf) i [lista laureatów Fundacji Noblowskiej](https://www.nobelprize.org/prizes/lists/all-nobel-prizes/all/).
- [Ogłoszenie organizatora XLVI Sympozjum Maxa Borna](https://wfa.uwr.edu.pl/en/wydarzenia/xlvi-sympozjum-maxa-borna/) i [program w Indico](https://indico.global/event/16474/).
