Sprawdzam, jakie projekty są w katalogu roboczym.
W katalogu jest 17 projektów. Zbieram podstawowe dane o każdym z nich.
# Analiza projektów MonoOne

W katalogu jest **17 repozytoriów git**, wszystkie z organizacji `monoone-dev`. Wszystkie mają czyste drzewo robocze. Przejrzałem manifesty, README, dokumenty statusu, historię gita i rozmiar kodu. Nie uruchamiałem testów ani buildów, więc stanu CI nie znam.

## Produkty (aplikacje desktopowe)

| Projekt | Stack | Rozmiar | Stan |
|---|---|---|---|
| **rig-one** | Tauri 2 + Rust (17 crate'ów, edycja 2024) + React/TS | ~667k Rust, ~329k TS, 8083 commitów | v1.58.0, aktywny, ostatni merge 23.12 (`feat/teams`) |
| **index-one** | Tauri 2.11 + Rust + Angular 22 (zoneless, Nx), sidecar Swift | ~345k Rust, ~350k TS, 4367 commitów | v3.39.1, aktywny. Landing page wskazuje już v3.40.2 |
| **ivy-one** | Tauri + Rust + Angular, agent głosowy na macOS | ~156k Rust, ~54k TS, 455 commitów | Ostatni commit 16.11. Najnowsze notatki w STATUS.md są z 15.10 |
| **ivy** | Python, trening LLM (Gemma 4 E4B MLX + LoRA) | ~98k Py, 12 commitów | Badawczy. `ivy-notes` przeszedł próg SCREEN, ale nie przeszedł oceny przez sędziego Claude. `ivy-facts` i `ivy-ask` są wstrzymane |

- **rig-one** to natywne IDE dla agentów kodujących. Obsługuje Claude Code, Codex, OpenCode i Gemini CLI, ma graf kroków, pluginy WASM, serwer (`rig-server`) i funkcję teams. To największy projekt w zestawie.
- **index-one** to local-first notatki ze spotkań: nagrywa, transkrybuje przez whisper.cpp i generuje notatki Markdown. Ma lokalny serwer MCP na `127.0.0.1:8765`, szyfrowany vault SQLCipher i klienty web oraz iOS.

## Backendy i infrastruktura

- **index-one-server** (Rust, workspace z 5 crate'ami, ~519k LOC Rust, 1495 commitów) to konto, relay szyfrowanego udostępniania, billing, Ivy w chmurze i meet-bot. Ma też backend RigOne (`rig-one-backend`). Zawiera ponad 30 dokumentów projektowych (`docs/`, `Plan.md`) i katalogi prawne (`analityk-prawa`, `inzynier-zgodnosci`).
- **monoone-infrastructure** to CloudFormation, Caddy, backupy i timery dla IndexOne, Admin, Console i RigOne Remote. Jest w trakcie importu z `index-one-server/infra/`, według `docs/IMPORT.md`.
- **monoone-console-server** i **monoone-admin-server** to backendy NestJS 11 z cienką warstwą SQL (Postgres w produkcji, PGlite w dev).
- **homebrew-tap** zawiera casków dla IndexOne i RigOne. PR-y z aktualizacjami wersji są wydawane automatycznie.

## Frontendy i strony

- **monoone-console** (Nuxt 4, ~71k LOC) to wewnętrzny panel monitoringu. Ma też katalogi `agent` i `agent-windows`.
- **monoone-admin** (Nuxt 4) to panel administracyjny, rodzeństwo Console.
- **index-one-landing-page**, **rig-one-landing-page**, **monoone-landing-page** to strony na Nuxt 4 z i18n. Ostatnie zmiany: wydanie v3.40.2 (23.12), poprawki wizualne (20.12) i dane firmy (21.12).
- **rig-one-publisher** (4 commity, od 21.12) to prywatny klient Nuxt dla wydawców pluginów RigOne.
- **surface-one** (v0.33.0, ~222k LOC) to wspólny design system. Ma tokeny i komponenty Angular, Vue, React i React Native. Publikuje do GitHub Packages. Używają go ivy-one, rig-one i console.

## Zależności między projektami

```
surface-one ──► index-one, ivy-one, rig-one, monoone-console (@surface-one/*)
index-one-server ◄──► index-one (path-dep na index-one-protocol, poza repo)
index-one-server ──► rig-one-backend ──► rig-one (rig-server)
ivy ──► index-one (Ivy on-device, PR #873–875) ivy-one = osobny agent głosowy
monoone-infrastructure ──► deploy index-one-server / admin / console / RigOne Remote
*-landing-page + homebrew-tap ──► dystrybucja index-one i rig-one
```

## Obserwacje

1. **Konwencje są spójne.** Wszędzie jest `AGENTS.md`, a `CLAUDE.md` tylko go wskazuje. Commity są lintowane (commitlint), a zmiany idą przez PR-y. Prace prowadzi się przez RigOne.
2. **Aktywność jest nierówna.** Aktywne są rig-one, index-one, index-one-server, console i infrastruktura (commity z 22–23.12). `ivy-one` i `ivy` stoją od 16.11. `monoone-admin-server` (1.12) i `monoone-admin` (4.12) są rzadziej ruszane.
3. **Ścieżka `../../index-one-server/crates/index-one-protocol` w index-one jest zależnością poza repo.** Klon `index-one` bez sąsiadującego `index-one-server` się nie zbuduje. Warto to mieć na uwadze przy CI.
4. **Sekretów nie znalazłem.** Wzorce kluczy trafiły tylko w fixtury testowe, np. `sk-ant-synthetic-...` i `AKIASYNTHETIC...`. Jedyny śledzony plik o nazwie pasującej do poświadczeń to `credentials.ts` w kliencie mobilnym, czyli kod, nie sekret. To skan wzorcowy, nie pełny audyt.
5. **Dokumentacja ivy-one jest przestarzała.** `STATUS.md` kończy się na 15.10, a `ESKALACJE.md` i `DECISIONS.md` są po polsku. Przed pracą nad tym projektem trzeba sprawdzić stan w kodzie.
6. **Rust jest podzielony między cztery workspace'y.** `rig-one` ma `rust-version = 1.96`, `ivy-one` 1.94, a `index-one-server` 1.87. Może to utrudniać współdzielenie crate'ów.

Mogę pogłębić jeden z tych obszarów: architekturę rig-one lub index-one, przegląd bezpieczeństwa index-one-server, zgodność wersji i zależności między repo albo aktualność ivy-one. Który wybierasz?