# 🎯 Architektura Nowych Systemów - CNC Generator Pro v2.3

## 🏗️ Architektura Aplikacji

```
┌─────────────────────────────────────────────────────────────┐
│           GENERATOR GCODE PRO v2.3                          │
│                  (Jeden plik HTML)                          │
└─────────────────────────────────────────────────────────────┘
                            │
        ┌───────────────────┼───────────────────┐
        │                   │                   │
    ┌───▼────┐          ┌───▼────┐         ┌───▼────┐
    │Frontend │          │Backend │         │Storage │
    │  (HTML) │          │  (JS)  │         │(IndexDB)
    └────┬────┘          └────┬───┘         └────┬───┘
         │                    │                   │
         ├─ UI Components     ├─ Algorithms      ├─ Presets
         ├─ Panels            ├─ AI Engine       ├─ History
         ├─ Forms             ├─ Validators      └─ Cache
         └─ Animations        ├─ Calculators
                              ├─ Exporters
                              └─ Managers
```

## 📦 Moduły Systemowe

### 1. **DBManager (Baza Danych)**
```
DBManager
├── init()
│   └─ Inicjalizacja IndexedDB
├── addPreset()
│   └─ Zapis nowego presetu
├── getAllPresets()
│   └─ Pobierz wszystkie
├── searchPresets()
│   └─ Wyszukiwanie
├── deletePreset()
│   └─ Usunięcie
└── getHistory()
    └─ Historia operacji
```

### 2. **AdvancedCostCalculator**
```
AdvancedCostCalculator
├── materialCosts{}
│   ├─ steel → 0.5 $/kg
│   ├─ cast-iron → 0.4 $/kg
│   ├─ aluminum → 2.0 $/kg
│   └─ brass → 1.5 $/kg
├── toolCosts{}
│   ├─ tnmg → $15
│   ├─ dnmg → $18
│   └─ ...
├── calculateMaterialCost()
├── calculateToolWear()
├── calculateLaborCost()
├── calculateEnergyCost()
├── calculateMachineOverhead()
└── calculateTotalCost()
    └─ Zwraca: {material, tool, labor, energy, overhead, total}
```

### 3. **SafetyValidator**
```
SafetyValidator
├── validate(params, operationType)
│   ├─ Sprawdzenie prędkości
│   ├─ Sprawdzenie głębokości
│   ├─ Sprawdzenie posuwu
│   └─ Materiałowe ograniczenia
├── warnings[]
│   └─ Ostrzeżenia (non-critical)
└── errors[]
    └─ Błędy (critical)
```

### 4. **UndoRedoManager**
```
UndoRedoManager
├── history[] (max 50)
├── currentIndex
├── captureState(description)
│   └─ Zapisz stan bieżący
├── undo()
│   └─ Ctrl+Z → przejdź wstecz
├── redo()
│   └─ Ctrl+Y → przejdź do przodu
└── restoreState(state)
    └─ Przywróć zapisany stan
```

### 5. **AdvancedAIEngine**
```
AdvancedAIEngine
├── learningData[]
│   ├─ operationType
│   ├─ material
│   ├─ params
│   ├─ executionTime
│   ├─ qualityScore
│   └─ success boolean
├── analyzeMaterialPerformance()
│   ├─ avgExecutionTime
│   ├─ avgQualityScore
│   └─ successRate
├── optimizeParameters()
│   ├─ Dostosuj spindle speed
│   ├─ Dostosuj feed
│   └─ Dostosuj ap
└── predictExecutionTime()
    └─ Szacunek czasu wykonania
```

### 6. **Exporters**
```
PDFExporter
├── generatePDF()
├── generateContent()
└── downloadPDF()

exportToJSON()    → {gcode, params}
exportToCSV()     → Tabela linii
exportToTXT()     → Tekst z headerem
exportToNC()      → Format maszynowy
copyCode()        → Do schowka
```

## 🎨 UI Layer

### Panel CNC Pro
```
CNC Pro Panel (⭐)
│
├─ 🔌 Sekcja Szybkich Akcji
│  ├─ Sprawdzenie bezpieczeństwa
│  └─ Analiza kosztów
│
├─ 📥 Sekcja Eksportu (6 opcji)
│  ├─ JSON export
│  ├─ CSV export
│  ├─ TXT export
│  ├─ NC export
│  ├─ PDF export
│  └─ Kopiuj
│
├─ 💾 Menadżer Presetów
│  ├─ Input pole nazwy
│  ├─ Przycisk Zapisz
│  └─ Lista presetów
│     ├─ Wczytaj
│     └─ Usuń
│
└─ 📊 Historia Operacji
   ├─ Liczba operacji
   ├─ Undos
   ├─ Czas
   └─ Koszt
```

## 🔄 Data Flow

```
┌─ USER INPUT ─────────────────────────────────┐
│                                              │
│  1. Użytkownik ustawia parametry             │
│     └─ diameter, ap, feed, material          │
│                                              │
│  2. Kliknięcie przycisku akcji               │
│     └─ Generate / Validate / Export          │
│                                              │
├─ PROCESSING LAYER ───────────────────────────┤
│                                              │
│  3. Walidacja (SafetyValidator)              │
│     └─ Czy parametry bezpieczne?             │
│                                              │
│  4. Obliczenia (CostCalculator)              │
│     └─ Koszt operacji                        │
│                                              │
│  5. Generowanie (generateXCode)              │
│     └─ GCODE dla maszyny                     │
│                                              │
│  6. AI Analiza (AdvancedAIEngine)            │
│     └─ Rekomendacje                          │
│                                              │
├─ OUTPUT LAYER ──────────────────────────────┤
│                                              │
│  7. Zapis (DBManager.addToHistory)           │
│     └─ Historia w IndexedDB                  │
│                                              │
│  8. Eksport (Exporters)                      │
│     └─ JSON/CSV/PDF/NC/TXT                   │
│                                              │
│  9. Wyświetl (UI update)                     │
│     └─ GCODE textarea + notyfikacja          │
│                                              │
└──────────────────────────────────────────────┘
```

## 💾 Storage Schema (IndexedDB)

```
CNCGeneratorPro Database
│
├── Presets Store
│   ├── id (PK)
│   ├── name
│   ├── material
│   ├── diameter
│   ├── workpieceLength
│   ├── toolType
│   ├── toolRadius
│   └── timestamp (Index)
│
└── History Store
    ├── id (PK)
    ├── operationType (Index)
    ├── material
    ├── params{}
    ├── result (GCODE)
    ├── timestamp (Index)
    └── success boolean
```

## 🎯 Workflow Operacyjny

```
START
  │
  ├─► Wybór operacji (toczenie, wiercenie)
  │
  ├─► Ustawienie parametrów
  │    └─ UndoRedoManager.captureState("params set")
  │
  ├─► [Panel Pro] Sprawdzenie bezpieczeństwa
  │    └─ SafetyValidator.validate()
  │    └─ Wyświetl warnings/errors
  │
  ├─► [Panel Pro] Analiza kosztów (opcjonalnie)
  │    └─ AdvancedCostCalculator.calculateTotalCost()
  │
  ├─► Generowanie GCODE
  │    └─ generateXCode() / generateZCode() / ...
  │
  ├─► AI Analiza
  │    └─ AdvancedAIEngine.analyzeMaterialPerformance()
  │    └─ Wyświetl rekomendacje
  │
  ├─► [Panel Pro] Eksport
  │    ├─ Wybierz format (NC dla maszyny)
  │    └─ exportToNC() / exportToJSON() / ...
  │    └─ Download pliku
  │
  ├─► [Panel Pro] Zapis presetu (opcjonalnie)
  │    └─ DBManager.addPreset()
  │    └─ Zapisz w IndexedDB
  │
  └─► DBManager.addToHistory()
       └─ Historia w bazie
       
END
```

## 🔌 Integracje Klawiszowych

```
┌─ Keyboard Shortcuts ──────────────────┐
│                                       │
│  Ctrl+Z      → UndoRedoManager.undo   │
│  Ctrl+Y      → UndoRedoManager.redo   │
│  Esc         → closeAllPanels()       │
│  F12         → Zablokowany            │
│  Ctrl+C      → Zablokowany            │
│  Ctrl+A      → Zablokowany            │
│                                       │
└───────────────────────────────────────┘
```

## 📊 Metryki Systemu

```
Performance:
├─ DBManager init time       < 100ms
├─ Cost calculation          < 50ms
├─ Validation                < 30ms
├─ PDF generation            < 200ms
└─ Export time               < 100ms

Memory:
├─ Presets (100 items)       ~2MB
├─ History (500 entries)     ~5MB
└─ AI learningData           ~3MB

Storage:
├─ IndexedDB limit           Available
├─ Local storage             5MB per domain
└─ Session storage           Nie używane
```

## 🛡️ Security Layers

```
Protection:
├─ Input validation
│  └─ SafetyValidator
├─ Output sanitization
│  └─ escapeHtml()
├─ DevTools blocking
│  └─ Anti-debugger
├─ Copy protection
│  └─ contextmenu block
└─ XSS prevention
   └─ No innerHTML with user input
```

## 🚀 Optimization Features

```
Optimizations:
├─ CSS animations (GPU)
├─ Lazy loading
├─ Event delegation
├─ Throttling/Debouncing
├─ IndexedDB indexing
├─ CSS3 transforms
├─ Hardware acceleration
└─ Async operations
```

## 📈 Skalowanie

```
Current:
├─ Max presets       : 1000+
├─ Max history       : 10000+
├─ AI learning       : Unlimited
└─ Users            : 1 (local)

Future:
├─ Cloud sync
├─ Multi-user
├─ Real-time collab
└─ Global patterns
```

---

**Architektura zaprojektowana dla:**
- ✅ Wydajności (< 100ms operacji)
- ✅ Niezawodności (zero data loss)
- ✅ Skalowalności (10000+ operacji)
- ✅ Bezpieczeństwa (multi-layer)
- ✅ Użyteczności (intuicyjny UI)

---

Wersja: 2.3 Pro | Sierpień 2026
