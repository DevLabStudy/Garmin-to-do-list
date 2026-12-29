# Tasks — Lista zadań dla zegarków Garmin

> **Wersja testowa (`v1.0.0-beta`)** — pierwsze publiczne wydanie testowe. Jeśli znajdziesz błąd lub masz uwagi dotyczące wyglądu/działania na swoim zegarku, zgłoś je w zakładce **Issues**.

Prosta, szybka i czytelna lista zadań (*To-Do List*) bezpośrednio na nadgarstku. Pozwala przeglądać zadania, sprawdzać ich pełny opis z notatkami oraz odhaczać ukończone pozycje jednym kliknięciem.

## Funkcje

- Przejrzysta lista zadań dopasowana do ekranów zegarków (w tym 1-bitowych ekranów **Instinct 2 / 2S** oraz kolorowych **Fenix / Forerunner / Venu**)
- Podgląd pełnej nazwy zadania oraz opcjonalnej notatki
- Oznaczanie zadań jako ukończone (lub cofanie) dotykiem albo przyciskiem **Select**
- Dodawanie nowych zadań bezpośrednio z zegarka (**Add task**) lub z poziomu ustawień w aplikacji Garmin Connect / Connect IQ
- Usuwanie pojedynczych zadań (przytrzymanie na ekranie szczegółów) oraz szybkie czyszczenie ukończonych (**Clear done**)
- Do 10 zadań z własnymi notatkami, zapisywanych lokalnie na urządzeniu
- Ostre, wektorowe ikony `LauncherIcon` (w tym dedykowana kontrastowa ikona czarno-biała dla serii Instinct)

## Obsługiwane zegarki

Aplikacja wspiera ponad 130 modeli zegarków Garmin (wyłącznie zegarki — bez liczników rowerowych i ręcznych GPS), w tym m.in.:
- **Instinct**: Instinct 2, Instinct 2S / Solar, Instinct 2X, Instinct 3, Instinct E, Instinct Crossover
- **Fenix**: cała seria Fenix 5 (`fenix5`, `fenix5s`, `fenix5x`, `plus`), Fenix 6, Fenix 7, Fenix 8, Fenix 9, Fenix E
- **Forerunner**: 55, 165, 170, 245, 255, 265, 570, 645, 745, 935, 945, 955, 965, 970
- **Venu / Vivoactive / MARQ / Epix / Descent / Approach / D2 / Enduro**

## Instalacja wersji testowej (Sideload `.prg`)

1. Pobierz plik `.prg` (np. `Tasks_instinct2s.prg` dla Instinct 2S) z sekcji **Releases**.
2. Podłącz zegarek Garmin kablem USB do komputera.
3. Skopiuj plik `.prg` do katalogu `GARMIN/APPS/` w pamięci zegarka.
4. Odłącz zegarek bezpiecznie od komputera — aplikacja **Tasks** pojawi się na liście aplikacji.

> **Paczka `.iq`**: w wydaniu załączony jest również plik `Garmin-to-do-list.iq` przeznaczony do dystrybucji przez Garmin Connect IQ Store.

## Budowanie ze źródeł (`monkeyc`)

Wymagany jest **Garmin Connect IQ SDK** oraz własny klucz deweloperski (`developer_key.der`):

```bash
# Pojedynczy zegarek (np. Instinct 2S)
monkeyc -d instinct2s -f monkey.jungle -o bin/Tasks_instinct2s.prg -y D:/developer_key -w

# Paczka sklepowo-wydaniowa (.iq) dla wszystkich obsługiwanych zegarków
monkeyc -e -r -f monkey.jungle -o bin/Garmin-to-do-list.iq -y D:/developer_key -w
```

## Licencja

Copyright © 2026 **DevLabStudy**. Wszelkie prawa zastrzeżone (*All Rights Reserved* — szczegóły w pliku [LICENSE](LICENSE)).
