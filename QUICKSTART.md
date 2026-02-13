# 🚀 Szybki Start - CNC Generator Pro v3.0 ULTIMATE

## ⌨️ NOWE: Skróty Klawiszowe

Szybki dostęp do paneli za pomocą kombinacji klawiatury:

| Skrót | Panel | Opis |
|-------|-------|------|
| **Ctrl+O** | Optymalizator | AI analizuje i optymalizuje parametry |
| **Ctrl+P** | CNC Pro | Panel główny z kosztami i eksportami |
| **Ctrl+M** | Pomiary | Pomiary i adnotacje na wizualizacji 3D |
| **Ctrl+V** | Walidator | Walidacja i sprawdzenie G-Code |
| **Ctrl+H** | Pomoc | Ta strona pomocy i lista skrótów |

## 🌟 NOWE W v3.0: 8 Dodatkowych Operacji

### Rozszerzony Zestaw Operacji (16 TOTAL)

**Oryginalne 4:**
- ✅ Toczenie wzdłużne (X) - Podstawowe toczenie osiowe, idealne do redukcji średnicy.
- ✅ Toczenie poprzeczne (Z) - Cięcia poprzeczne i obróbka czołowa detalu.
- ✅ Roztaczanie - Precyzyjne poszerzanie otworów i wykończenia wewnętrzne.
- ✅ Gwintowanie - Tworzenie gwintów wewnętrznych i zewnętrznych.

**NOWE w v3.0 (12):**
- 🔥 **Frezowanie gwintu** - Frezowanie profili gwintów dla nietypowych skoków i kształtów.
- 🔥 **Szlifowanie rowka** - Dokładne tworzenie rowków na obwodzie z wysokim wykończeniem.
- 🔥 **Karbowanie** - Tworzenie regularnych wzorów (tekstur) na powierzchni dla chwytu i dekoru.
- 🔥 **Odcinanie** - Automatyczne odcinanie części z taśmy/kołnierza z optymalizacją czasu.
- 🔥 **Toczenie wielokątne** - Obróbka profili wielokątnych zamiast okrągłych.
- 🔥 **Fazowanie** - Precyzyjne fazowanie krawędzi z kontrolą promienia i kąta.
- 🔥 **Nakrastnianie** - Nakładanie tekstury/wzoru wzdłuż powierzchni dla lepszego chwytu.
- 🔥 **Toczenie mimośrodowe** - Toczenie z przesuniętą osią dla cylindrów ekscentrycznych.
- 🔥 **Wiercenie wieloetapowe** - Sekwencje wierceń i pogłębiania z kontrolą tolerancji.
- 🔥 **Toczenie stożkowe** - Obróbka stożków i powierzchni stożkowych z precyzyjnym kątem.
- 🔥 **Formowe toczenie** - Obróbka profilu przy użyciu formowanych narzędzi dla złożonych kształtów.
- 🔥 **Frezowanie czołowe** - Usuwanie materiału na czołach detali i wykańczanie powierzchni.

*(Razem: 4 + 12 = 16 operacji — kompletna paleta dla v3.0)*

## 🆕 Panel CNC Pro (⭐)

**Lokalizacja:** Prawy górny róg, przycisk z gwiazdką
**Zawiera:**
- ✅ Sprawdzanie bezpieczeństwa parametrów
- 💰 Kalkulator kosztów operacji
- 📥 6 formatów eksportu
- 💾 Menadżer presetów
- 📊 Historia operacji

## 🆕 Optymalizator Parametrów (💡)

**Nowy przycisk:** Żółta żarówka (prawy bok)
**Funkcje:**
- 🤖 AI analizuje warunki cięcia
- 📊 Sugeruje optymalną prędkość/posuw
- ⚡ Estymuje wymaganą moc maszyny
- ⏱️ Szacuje czas operacji
- ✔️ Weryfikuje bezpieczeństwo

### Jak używać Optymalizatora:

```
1. Ustaw materiał i średnicę detalu
2. Kliknij przycisk żarówki (💡)
3. System analizuje warunki
4. Wyświetla rekomendacje
5. Kliknij "Zastosuj" aby zaakceptować
```

## 🆕 Walidator G-Code (✓)

**Nowy przycisk:** Zielony znacznik (prawy bok)
**Funkcje:**
- ✓ Sprawdza składnię kodu
- ⚠️ Wskazuje potencjalne problemy
- 🔍 Analizuje skoki geometrii
- 📏 Weryfikuje sekwencję ruchów
- 🚨 Wychwytuje zawieszenia narzędzia

### Jak walidować kod:

```
1. Wygeneruj G-code (dowolną operacją)
2. Kliknij przycisk ✓ (Walidacja)
3. System sprawdza kod
4. Pokazuje błędy/ostrzeżenia
5. Możesz naprawić przed wysłaniem
```

## 📊 Rozszerzony Katalog Materiałów

### Stal (6 typów)

```
C45, C50, 42CrMo4, 34CrNiMo6, X40CrMoV5-1, 1.2344
- Każdy z danymi: gęstość, twardość, obrabiwalność
```

### Stal Nierdzewna (4 typy)

```
304, 316, 316L, 430
- W tym materiały dla wysokotemperaturowych aplikacji
```

### Materiały Nieżelazne

```
Al 6061, Al 7075, Miedź, Mosiądz CW614N
- Zoptymalizowane dla każdego
```

### Tytanowe

```
Ti6Al4V, Ti Grade 5
- Zaawansowane parametry dla kosmicznych aplikacji
```

## 🔧 Baza Danych Narzędzi DIN

**Wbudowane narzędzia:**
- TNMG160408-SM (Sandvik)
- DNMG110408-SM (Sandvik)
- CNMG120408-SM (Sandvik)
- CCMT060204-SM (Sandvik)

**Każde narzędzie zawiera:**
- Geometria i wymiary
- Materiał ostrza (Carbide)
- Typ powłoki (TiN, TiCN, Al2O3)
- Producent
- Żywotność narzędzia

## 💾 Kalkulator Kosztów Per-Part

**Oblicza:**
- 💵 Koszt materiału
- 🔨 Koszt narzędzia (z żywotnością)
- 👷 Koszt pracy (stawka: $50/h)
- ⚙️ Narzut maszynowy ($80/h)
- ⚡ Koszt energii ($15/h)
- **🔥 RAZEM: Pełny koszt części**

### Przykład:

```
Materiał (C45, 100g):  $0.12
Narzędzie:             $1.25
Praca (2 min):         $1.67
Narzut:                $2.67
Energia:               $0.50
───────────────────────────
RAZEM PER-PART:        $6.21
```

## 🛠️ Zarządzanie Żywotnością Narzędzia

**Automatycznie śledzi:**
- ⏱️ Czas pracy każdego narzędzia
- 📊 Procent zużycia
- 🟢 Status (Good/Warning/Critical)
- 🚨 Alarm przy 70% zużycia

### Śledzenie:

```
Każda operacja aktualizuje licznik
System ostrzega przed wymianą
Pomaga planować wymianę narzędzi
Zmniejsza koszty downtime
```

## 2️⃣ Eksport Danych

Dostępne formaty w panelu Pro:
```
- JSON   → Do archiwum / integracji
- CSV    → Do Excel/Sheets
- TXT    → Czytelny format
- NC     → Gotowy do maszyny CNC
- PDF    → Profesjonalny raport
- Kopiuj → Bezpośrednio do schowka
```

## 3️⃣ Presets - Zapisywanie Konfiguracji

```javascript
// W panelu Pro:
1. Wprowadź nazwę presetu
2. Kliknij "Zapisz"
3. Preset pojawi się w liście
4. Kliknij "Wczytaj" aby przywrócić
5. Kliknij "Usuń" aby skasować
```

## 4️⃣ Walidacja Bezpieczeństwa

```javascript
// Kliknij "Sprawdź bezpieczeństwo"
// System sprawdza:
✓ Prędkość skrawania (dla materiału)
✓ Głębokość cięcia (ap > 0)
✓ Posuw (f > 0)
✓ Zgody między parametrami
```

## 5️⃣ Analiza Kosztów

```javascript
// Kliknij "Analiza kosztów"
// Wyświetla:
- Material cost      : $X.XX
- Tool cost         : $X.XX
- Labor cost        : $X.XX
- Energy cost       : $X.XX
- Overhead         : $X.XX
- TOTAL            : $X.XX
```

## 6️⃣ Baza Danych (IndexedDB)

**Automatycznie działa w tle:**
- Zapisuje presety lokalnie
- Przechowuje historię
- Działa offline
- Nie wysyła danych do sieci

## 7️⃣ Undo/Redo

```
Ctrl+Z  → Cofnij
Ctrl+Y  → Ponów
```

## 🎯 Typowy Przepływ Pracy v3.0

```
1. OTWÓRZ APLIKACJĘ
   ↓
2. WYBIERZ OPERACJĘ (Menu boczne)
   ├─ 4 Operacje podstawowe
   └─ 8 NOWYCH operacji zaawansowanych
   ↓
3. USTAW MATERIAŁ I WYMIARY
   ├─ 15 materiałów dostępnych
   ├─ Nowy katalog materiałów
   └─ Dane FIZ dla każdego
   ↓
4. OPTYMALIZUJ PARAMETRY (💡)
   ├─ Kliknij żarówkę
   ├─ AI analizuje warunki
   └─ Zaaplikuj sugestie
   ↓
5. GENEROWANIE KODU
   ├─ Kliknij przycisk generowania
   ├─ Kod pojawi się w polu GCODE
   └─ AI da rekomendacje
   ↓
6. WALIDACJA (✓)
   ├─ Kliknij znacznik
   ├─ System sprawdza kod
   └─ Napraw błędy jeśli są
   ↓
7. ANALIZA KOSZTÓW
   ├─ Całkowity koszt per-part
   ├─ Rozbicie kosztów
   └─ ROI wyliczenie
   ↓
8. EKSPORT
   ├─ 6 formatów do wyboru
   ├─ NC gotowy dla maszyny
   └─ Plik pobrany
   ↓
9. ZAPIS PRESETU
   ├─ Dla przyszłych operacji
   ├─ Wszystkie parametry
   └─ Błyskawiczny dostęp
```

## 💡 Porady Pro

### Dla Stali (C45)

- Prędkość: 150 m/min (optymalizator sugeruje)
- Posuw: 0.25 mm/obr
- Głębokość: do 3 mm
- Koszt per-part: ~$5-8
- **Eksportuj do:** NC

### Dla Aluminium (Al 6061)

- Prędkość: 300 m/min
- Posuw: 0.35 mm/obr
- Głębokość: do 5 mm
- Koszt per-part: ~$2-4
- **Szybkość:** Najrychlejsze obrażanie

### Dla Stali Nierdzewnej (304)

- Prędkość: 60 m/min (ostrzejsze!)
- Posuw: 0.10 mm/obr
- Chłodzenie: OBOWIĄZKOWE
- Koszt per-part: ~$8-12
- **Ryzyko:** HIGH - zawsze waliduj!

### Dla Tytanu (Ti6Al4V)

- Prędkość: 30 m/min (bardzo wolno)
- Posuw: 0.08 mm/obr
- Chłodzenie: Specjalistyczne
- Koszt per-part: ~$20-30
- **Zaawansowane:** Użyj optymalizatora!

## 🤖 Optymalizator AI

**Automatycznie analizuje:**
- ✓ Typ materiału
- ✓ Średnicę detalu
- ✓ Typ operacji
- ✓ Dostępną moc maszyny
- ✓ Limity bezpieczeństwa

**Sugeruje:**
- 📊 Optymalną prędkość skrawania
- 📈 Najlepszy posuw
- ⚡ Wymaganą moc silnika
- ⏱️ Szacunkowy czas
- ✔️ Współczynnik bezpieczeństwa

## 🔒 Bezpieczeństwo

Systemy ochrony:
- ✅ Walidacja parametrów
- ✅ Walidacja G-Code
- ✅ Ostrzeżenia o ryzyku
- ✅ Limity bezpieczeństwa CNC
- ✅ Monitorowanie narzędzi
- ✅ Analiza żywotności

## 📱 Na Mobilnych

Wszystkie panele są responsywne:
- Automatycznie dostosowuje się do ekranu
- Wszystkie funkcje dostępne
- Touch-friendly przyciski
- Pełna funkcjonalność na telefonie

## 🆘 Rozwiązywanie Problemów

### Problem: Optymalizator nie działa

- **Rozwiązanie:** Sprawdź czy są ustawione parametry
- Ustaw średnicę i materiał
- Kliknij ponownie

### Problem: Walidacja wskazuje błędy

- **Rozwiązanie:** To normalne dla pierwszego kodu!
- Błędy oznaczone jako ❌
- Ostrzeżenia ⚠️ - zalecane naprawy
- Info ℹ️ - podstawowe dane

### Problem: Kalkulator kosztów ?

- **Rozwiązanie:** Zależy od ustawień maszyny
- Stawka pracy: $50/h (edytowalna w kodzie)
- Moc maszynowa: 5 kW (domyślnie)
- Może być dostosowana do Twojej maszyny

## 🎓 Edukacja

Każdy przycisk ma tooltip:
- Najechaj myszką na przycisk
- Czekaj ~1 sekundę
- Pojawi się objaśnienie

Nowe przyciski:
- 💡 = Optymalizator Parametrów
- ✓ = Walidator G-Code
- ⭐ = Panel CNC Pro

## 📊 Porównanie Wersji

| Funkcja | v2.0 | v3.0 |
|---------|------|------|
| Operacje | 4 | **16** |
| Materiały | 4 | **15** |
| Narzędzia DIN | - | **✓** |
| Kalkulator kosztów | Basis | **Per-Part** |
| Walidacja kodu | - | **✓** |
| Optymalizator AI | - | **✓** |
| Zarządzanie narzędziami | - | **✓** |
| Panel Pro | ✓ | **Enhanced** |

## 📞 Wsparcie

Jeśli masz problemy:
1. Sprawdzić konsolę (F12)
2. Czytać komunikaty o błędach
3. Spróbuj Walidatora (✓)
4. Użyj Optymalizatora (💡)
5. Wyczyść cache przeglądarki

## 🎉 Bonus Features v3.0

- **Optymalizacja AI** - Zaawansowana analiza
- **Walidacja G-Code** - Sprawdzanie przed wysłaniem
- **Per-Part Costing** - Dokładne wyliczenia
- **Tool Life Management** - Śledzenie narzędzi
- **16 operacji** - Kompletny zakres
- **15 materiałów** - Rozszerzony katalog
- **DIN Tool Database** - Profesjonalna baza
- **Offline first** - Pełny offline (nie potrzebny internet)

---

**v3.0 Ultimate Edition - Profesjonalna Klasa!** 🚀

Wersja: 3.0 Ultimate | Data: Luty 2026 | Operacje: 16 | Materiały: 15


