# MorphDemo Benchmark — Mac mini M1 Edition

Angepasste Version des [MorphDemo-Benchmarks](https://github.com/TheMorpheus407/morphdemo-benchmark) für einen **Mac mini (M1, 2020, 8 GB Unified Memory, macOS arm64)**.

## Inhalt

- **`SPEC.md`** — Vollständige Spezifikation (`v1.2-macos-arm64`) mit:
  - Zielplattform: Mac mini M1 (arm64 / AArch64, 8 GB Unified Memory, Metal, Core Audio)
  - 3 ausführbare Dateien: `morphdemo-64k` (65.536 Bytes), `morphdemo-16k` (16.384 Bytes), `morphdemo-4k` (4.096 Bytes)
  - Motto: **Miss Monique** (Web-Recherche während der Entwicklung erlaubt, keine Hinweise zur Person in der Spec)
  - Schriftzug: **ElMo Grande**
  - Laufzeit: 50–70 Sekunden, Escape zum Beenden, automatisches Ende
- **`ENVIRONMENT.json`** — Beispiel-Umgebungsdatei für einen Mac mini M1 (8 GB). Vor dem Lauf ggf. mit den exakten Daten des eigenen Systems (`sw_vers`, `uname -m`, `system_profiler SPDisplaysDataType`) aktualisieren.
- **`prompt.txt`** — Fertiger Start-Prompt für das LLM.
- **`setup-run.sh`** — Hilfsskript, um für jedes zu testende LLM einen eigenen Unterordner unter `runs/<modellname>/` anzulegen.

## Verwendung mit Mammouth Code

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
3. `mammouth` starten, per `/models` das gewünschte LLM auswählen und den Inhalt von `prompt.txt` übergeben.
