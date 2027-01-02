# Garmin Connect IQ Store Listing — Tasks (To-Do List)

> Ready-to-paste copy and metadata for the **Garmin Connect IQ Developer Portal**.  
> Target release: **v1.0.0** · Supported devices: **130** · App UUID: `ca141fdf4b4b4afd916c9b34b322fec6`

---

## Metadata, Category & Tags

- **App Name:** `Tasks` (manifest `@Strings.AppName`)
- **App Type:** `Watch App` (`watch-app`)
- **Primary Category:** `Productivity` / `Utilities`
- **Secondary Tags / Keywords:** `tasks`, `todo`, `to-do`, `checklist`, `notes`, `list`, `reminders`, `productivity`, `offline`, `instinct`, `amoled`, `mip`
- **Price:** `Free`
- **Minimum API Level:** `3.0.0`
- **Supported Devices:** `130` Garmin watches (round MIP & AMOLED, rectangular Venu Sq, monochrome subscreen Instinct series)
- **Version:** `1.0.0`

---

## Short Description (EN)

> *Max ~100–140 chars for store summary card*

Fast, offline To-Do List on your wrist. Add tasks on your watch or via Garmin Connect settings, view notes, and check off items with a tap.

## Krótki opis (PL)

Szybka, w pełni lokalna lista zadań (To-Do) na nadgarstek. Dodawaj zadania na zegarku lub w ustawieniach telefonu, przeglądaj notatki i odhaczaj jednym kliknięciem.

---

## Full Description (EN)

**Tasks** is a lightweight, fast, and distraction-free To-Do List built for Garmin watches. Keep your daily checklist, shopping list, or workout reminders right on your wrist — with zero accounts, zero internet required, and instant local storage.

### Key Features
- **Quick Task List (`Menu2`):** Browse all your tasks with clear `To do` / `Done` status indicators.
- **On-Watch & Phone Input:**
  - Add new tasks directly on supported watches using **Add task** (`TextPicker`).
  - Configure up to **10 preset tasks with detailed notes** via **App Settings** in Garmin Connect / Connect IQ on your phone.
- **Detailed View & Notes:** Tap or press **Select** on any task to read its full wrapped title and optional note.
- **Effortless Controls:**
  - **Tap / Select** on the detail screen to toggle `To do` / `Done`.
  - **Hold** on the detail screen to delete a single task.
  - **Clear done** in the main menu to remove all completed tasks at once.
- **Optimized for Every Screen:** Sharp vector `LauncherIcon` and adaptive layouts for color MIP/AMOLED watches, rectangular Venu Sq displays, and 1-bit monochrome Instinct displays (including subscreen cutout awareness).

### Permissions & Privacy
- **Zero Permissions Required:** This app declares **no** network, background, location, or sensor permissions (`<iq:permissions/>`).
- **100% Local & Private:** All tasks and notes are stored strictly locally on your watch (`Application.Storage` / `Application.Properties`). Nothing is ever transmitted off your device.

---

## Pełny opis (PL)

**Tasks** to lekka, szybka i czytelna lista zadań (*To-Do List*) stworzona specjalnie dla zegarków Garmin. Miej listę spraw, zakupów lub przypomnień treningowych zawsze na nadgarstku — bez zakładania konta, bez internetu i z natychmiastowym zapisem w pamięci zegarka.

### Główne funkcje
- **Przejrzysta lista zadań (`Menu2`):** Szybki podgląd wszystkich zadań wraz ze statusem `To do` / `Done`.
- **Dodawanie na zegarku i z telefonu:**
  - Dodawaj nowe zadania bezpośrednio na zegarkach wspierających klawiaturę ekranową (**Add task** / `TextPicker`).
  - Zarządzaj maksymalnie **10 zadaniami z własnymi notatkami** w ustawieniach aplikacji w Garmin Connect / Connect IQ na telefonie.
- **Ekran szczegółów i notatek:** Stuknij lub naciśnij **Select** na zadaniu, aby przeczytać jego pełną, zawijaną nazwę oraz opcjonalną notatkę.
- **Wygodna obsługa przyciskami i dotykiem:**
  - **Dotyk / Select** na ekranie szczegółów przełącza status ukończenia zadania.
  - **Przytrzymanie (`Hold`)** na ekranie szczegółów usuwa wybrane zadanie.
  - **Clear done** w menu głównym szybko usuwa wszystkie ukończone pozycje.
- **Dopasowanie do każdego ekranu:** Ostre wektorowe ikony `LauncherIcon` oraz czytelny układ dla kolorowych ekranów MIP/AMOLED, prostokątnych Venu Sq oraz 1-bitowych wyświetlaczy monochromatycznych z serii Instinct (z uwzględnieniem wycięcia subscreen).

### Uprawnienia i prywatność
- **Brak uprawnień sieciowych:** Aplikacja nie wymaga żadnych uprawnień (`<iq:permissions/>`) — nie korzysta z internetu, GPS ani czujników.
- **100% lokalnie:** Wszystkie zadania i notatki są przechowywane wyłącznie w pamięci zegarka (`Application.Storage` / `Application.Properties`). Żadne dane nie są zbierane ani wysyłane.

---

## What's New — v1.0.0

**EN:**
- Initial public release (`v1.0.0`) supporting **130 Garmin watches**.
- Task identification by unique `:id` so tasks with identical titles toggle independently.
- Dedicated 1-bit monochrome color handling and subscreen cutout layout adjustments for Instinct 2 / 2S / 2X / E / Crossover and Descent G1.
- Improved empty list hint (`EmptyHint`), conditional `Add task` visibility for devices with `TextPicker`, and conditional `Clear done` visibility when completed tasks exist.

**PL:**
- Pierwsze publiczne wydanie (`v1.0.0`) wspierające **130 zegarków Garmin**.
- Identyfikacja zadań po unikalnym `:id` — zadania o tej samej nazwie są przełączane niezależnie.
- Obsługa 1-bitowych ekranów monochromatycznych oraz dopasowanie układu pod wycięcie subscreen na zegarkach Instinct 2 / 2S / 2X / E / Crossover oraz Descent G1.
- Czytelna podpowiedź przy pustej liście (`EmptyHint`), ukrywanie `Add task` na zegarkach bez `TextPicker` oraz ukrywanie `Clear done`, gdy brak ukończonych zadań.

---

## Supported Devices (130)

- **Approach:** `approachs50`, `approachs62`, `approachs7042mm`, `approachs7047mm`
- **D2:** `d2air`, `d2airx10`, `d2charlie`, `d2delta`, `d2deltapx`, `d2deltas`, `d2mach1`, `d2mach2`, `d2mach2pro`
- **Descent:** `descentg1`, `descentg2`, `descentmk1`, `descentmk2`, `descentmk2s`, `descentmk343mm`, `descentmk351mm`
- **Enduro:** `enduro`, `enduro3`
- **Epix:** `epix2`, `epix2pro42mm`, `epix2pro47mm`, `epix2pro51mm`
- **Fenix:** `fenix5`, `fenix5plus`, `fenix5s`, `fenix5splus`, `fenix5x`, `fenix5xplus`, `fenix6`, `fenix6pro`, `fenix6s`, `fenix6spro`, `fenix6xpro`, `fenix7`, `fenix7pro`, `fenix7pronowifi`, `fenix7s`, `fenix7spro`, `fenix7x`, `fenix7xpro`, `fenix7xpronowifi`, `fenix843mm`, `fenix847mm`, `fenix8pro47mm`, `fenix8solar47mm`, `fenix8solar51mm`, `fenix943mm`, `fenix947mm`, `fenix9pro43mm`, `fenix9pro47mm`, `fenix9pro51mm`, `fenix9prosolar47mm`, `fenix9prosolar51mm`, `fenixchronos`, `fenixe`
- **Forerunner:** `fr55`, `fr70`, `fr165`, `fr165m`, `fr170`, `fr170m`, `fr245`, `fr245m`, `fr255`, `fr255m`, `fr255s`, `fr255sm`, `fr265`, `fr265s`, `fr57042mm`, `fr57047mm`, `fr645`, `fr645m`, `fr745`, `fr935`, `fr945`, `fr945lte`, `fr955`, `fr965`, `fr970`
- **Instinct:** `instinct2`, `instinct2s`, `instinct2x`, `instinct3amoled45mm`, `instinct3amoled50mm`, `instinct3solar45mm`, `instinctcrossover`, `instinctcrossoveramoled`, `instincte40mm`, `instincte45mm`
- **Legacy:** `legacyherocaptainmarvel`, `legacyherofirstavenger`, `legacysagadarthvader`, `legacysagarey`
- **MARQ:** `marq2`, `marq2aviator`, `marqadventurer`, `marqathlete`, `marqaviator`, `marqcaptain`, `marqcommander`, `marqdriver`, `marqexpedition`, `marqgolfer`
- **Venu:** `venu`, `venu2`, `venu2plus`, `venu2s`, `venu3`, `venu3s`, `venu441mm`, `venu445mm`, `venud`, `venusq`, `venusq2`, `venusq2m`, `venusqm`, `venux1`
- **Vivoactive:** `vivoactive3`, `vivoactive3d`, `vivoactive3m`, `vivoactive3mlte`, `vivoactive4`, `vivoactive4s`, `vivoactive5`, `vivoactive6`

---

## Pre-Submit Checklist

- [ ] **Export `.iq`:** `monkeyc -e -r -f monkey.jungle -o bin/Garmin-to-do-list.iq -y <path-to-developer_key.der> -w`
- [ ] **Verify Version:** Set version to `1.0.0` in the Connect IQ Developer Portal.
- [ ] **Upload Screenshots:** Attach simulator screenshots (e.g., `fenix7`, `venu3`, `venusq`, `instinct2`).
- [ ] **Paste Descriptions & What's New:** Copy EN & PL descriptions and `v1.0.0` release notes above.
- [ ] **Set Category & Tags:** Select **Productivity / Utilities**, price **Free**, and add tags above.
- [ ] **Privacy Disclosure:** Confirm no network permissions are used (`100% local`).
