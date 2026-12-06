# 07. Zadania: Grafika użytkowa i naukowa

Ideą jest to, aby przećwiczyć pracę z grafiką rastrową, wektorową, narzędziami AI oraz TikZiT, a na koniec umieścić wszystkie pliki wynikowe oraz źródłowe w odpowiednich miejscach na GitHubie.

1. `01_Printscreen` - czyli zrzut ekranu i kadrowanie (PrintScreen + Paint / IrfanView): Wejdź na stronę Wydziału Fizyki i Astronomii UWr ([https://wfa.uwr.edu.pl/](https://wfa.uwr.edu.pl/)) i wykonaj zrzut ekranu (`PrintScreen`) ze zdjęciem wydziału z drona. Otwórz zrzut w programie Paint lub IrfanView i starannie go przytnij tak, aby zostało samo zdjęcie — **bez loga, menu strony oraz ramek przeglądarki**. Zapisz gotowy obraz jako plik `wfia.png`.

2. `02_Panorama` - czyli łączenie obrazów w IrfanView. Korzystając z funkcji **Image → Create Panorama image** w IrfanView, połącz przygotowane fragmenty obrazu w folderze, krok po kroku (najpierw w poziomie lub w pionie, a następnie łącząc powstałe pasy w jedną całość), tak aby uzyskać spójny obraz bez przerw i w odpowiedniej kolejności. Zachowaj tylko obraz końcowy pod nazwą `panorama.png`.

3. `03_Batch` - Przetwarzanie wsadowe w IrfanView (**Batch Conversion/Rename**). Przetwórz jednocześnie 10 zdjęć z folderu za pomocą narzędzia **File → Batch Conversion/Rename** (nie edytuj plików ręcznie pojedynczo!). W ustawieniach zaawansowanych skonfiguruj:
   - obrócenie każdego obrazu o **90 stopni w prawo**,
   - zmniejszenie rozmiaru każdego obrazu **o połowę** (50% szerokości i wysokości),
   - dodanie podpisu tekstowego **`Copyright`**,
   - zamianę kolorów na **czarno-białe**.
   - możesz pliki nadpisać lub zapisać pod nowymi nazwami w tym sam folderze.

4. `04_SVG` - Poproś AI o napisanie czystego `kodu SVG`, który narysuje **czerwony okrąg**, wewnątrz niego **niebieski kwadrat**, a na samym środku umieści słowo **„Fizyka”**. Utwórz nowy plik tekstowy (`.txt`), wklej do niego wygenerowany kod, zapisz, a następnie **zmień rozszerzenie pliku na `fizyka.svg`**. Otwórz plik w przeglądarce internetowej i sprawdź, czy geometria oraz wyśrodkowanie napisu wyświetlają się poprawnie.

5. `05_AI_graphics` - Poproś AI o urządzenie wnętrza pokoju (`fill the room based on what you know about me`) na podstawie tego, **co wie o Tobie i Twoich zainteresowaniach**. Załącz do AI obraz `empty.jpg` który możesz znaleźć w folderze z zadaniami i po wszystkim zapisz efekt w postaci pliku `room.png`.

6. `06_AI_iconographics` - Przetłumacz polskojęzyczną infografikę i użyj AI do przetłumaczenia wszystkich umieszczonych na niej napisów na **język angielski**, zachowując oryginalny styl, kolorystykę oraz układ graficzny. Złącz horyzontalnie w IrfanView oryginalną i nową wersję w jeden plik `iconographic.png`, używając funkcji **Image → Create Panorama image**.

7. `07_AI_translation` - Przetłumacz przy pomocy AI polskojęzyczną infografikę naukową na **język angielski**, pilnując poprawności merytorycznej terminów i zapisów. Następnie, wzorując się na jej stylu i układzie, wygeneruj **analogiczną infografikę poświęconą innemu polskiemu naukowcowi w języku angielskim** i efekt zapisz w pliku `nauka_v2.png`. W razie potrzeby użyj IrfanView do połączenia oryginalnej i nowej wersji w jeden plik.

8. `08_AI_handwritten` - Wykorzystaj AI do przygotowania grafiki `notatka.png` przypominającej **odręczne notatki studenta na kartce papieru** poświęcone **prawom Kirchhoffa** w analizie obwodów elektrycznych. Sprawdź, czy schematy obwodów są zgodne z przykładem wewnątrz folderu, kierunki prądów oraz wszystkie równania są poprawne fizycznie i czytelne.

9. `09_AI_poster` - Zaprojektuj przy użyciu AI **plakat konferencyjny** konferencji [https://indico.global/event/16474/](https://indico.global/event/16474/). Zadbaj o wyraźny tytuł, czytelną strukturę sekcji, obecność wykresów lub schematów koncepcyjnych oraz brak zniekształconego tekstu czy zmyślonych danych. Wynik zapisz w pliku `poster.png`.

10. `10_AI_TikZiT` - Uzupełnij przy użyciu AI `Geometria_analityczna.tex` o przynajmniej **20 rysunków/wykresów** wykonanych w technologii **TikZiT** (z użyciem spójnego pliku stylów `.tikzstyles`). Osadź wygenerowane pliki `.tikz` bezpośrednio w kodzie LaTeX-a, skompiluj dokument i załącz zarówno wszystkie pliki źródłowe (optymalnie jeden plik `final.tex`), jak i wynikowy plik `final.pdf`.
