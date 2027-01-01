# MorphDemo Benchmark — Mac mini M1 Edition

Angepasste Version des [MorphDemo-Benchmarks](https://github.com/TheMorpheus407/morphdemo-benchmark) für einen **Mac mini (M1, 2020, 8 GB Unified Memory, macOS arm64)**.

## Inhalt

### Demo 1 (mit Assets)
- **`SPEC.md`** — Vollständige Spezifikation (`v1.5-macos-arm64`) mit:
  - Zielplattform: Mac mini M1 (arm64 / AArch64, 8 GB Unified Memory, Metal, Core Audio)
  - 1 ausführbare Datei: `morphdemo-64k` (exakt 65.536 Bytes)
  - Motto: **Miss Monique** (Web-Recherche und externe Assets sind erlaubt)
  - Pflicht-Element: **Ein Gesicht muss klar als Miss Monique erkennbar sein und dem Zuschauer zuwinken**
  - Text: **frei wählbar**
  - Laufzeit: 50–70 Sekunden, Escape zum Beenden, automatisches Ende
- **`prompt.txt`** — Fertiger Start-Prompt für Demo 1.

### Demo 2 (unabhängig, ohne Assets)
- **`SPEC-demo2.md`** — Vollständige Spezifikation (`v1.0-demo2-macos-arm64`) mit:
  - Unabhängige zweite Demo
  - 1 ausführbare Datei: `morphdemo2-64k` (exakt 65.536 Bytes)
  - **Strikte Regel: Keine Assets erlaubt** (100 % prozedurale Grafik und Audio)
  - Text: **frei wählbar**
  - Laufzeit: 50–70 Sekunden, Escape zum Beenden, automatisches Ende
- **`prompt-demo2.txt`** — Fertiger Start-Prompt für Demo 2.

### Allgemein
- **`ENVIRONMENT.json`** — Beispiel-Umgebungsdatei für einen Mac mini M1 (8 GB). Vor dem Lauf ggf. mit den exakten Daten des eigenen Systems (`sw_vers`, `uname -m`, `system_profiler SPDisplaysDataType`) aktualisieren.
- **`setup-run.sh`** — Hilfsskript, um für jedes zu testende LLM einen eigenen Unterordner unter `runs/<modellname>/` anzulegen.

## Verwendung

1. Repository klonen:
   ```bash
   git clone https://github.com/elgrande87/morphdemo-benchmark-m1.git
   cd morphdemo-benchmark-m1
   ```
2. Für ein Modell einen Run-Ordner anlegen:
   ```bash
   chmod +x setup-run.sh
   ./setup-run.sh claude-sonnet
   cd runs/claude-sonnet
   ```
3. Gewünschtes LLM starten und den Inhalt von `prompt.txt` (Demo 1) bzw. `prompt-demo2.txt` (Demo 2) übergeben.
