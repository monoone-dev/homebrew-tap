Sprawdzam, co jest w katalogu roboczym, żeby pogłębić analizę.
Kontynuuję od spójności wersji i zależności między repozytoriami, bo da się to sprawdzić bez uruchamiania buildów.
Wersje `@surface-one` zostały obcięte przez `awk`. Pobieram pełne wersje, wersje Node z `.nvmrc` oraz `rust-version`.
## Spójność wersji i zależności między repozytoriami

Sprawdziłem manifesty, pliki `rust-toolchain.toml` i `.nvmrc` oraz `CHANGELOG.md` w `surface-one`. Niczego nie budowałem ani nie uruchamiałem.

### 1. `@surface-one` jest rozjechany
Najnowsza wersja to **0.33.0** (20.12). Konsumenci używają różnych wersji:

| Konsument | Używana wersja | Zaległość |
|---|---|---|
| index-one (web), monoone-console | 0.33.0 | brak |
| index-one/io-mobile, rig-one/rig-mobile | 0.32.0 | 1 wydanie |
| **rig-one (desktop)** | **0.31.2** | 0.31.3, 0.31.4, 0.32.0, 0.33.0 |
| **ivy-one** | **0.16.0** (vendorowane `.tgz`, `file:`) | ponad 17 wydań |

- **ivy-one** nie bierze paczek z GitHub Packages. Ma wersję 0.16.0 w `vendor/surface-one/`, więc ominęły go wszystkie poprawki z ostatnich ~2 miesięcy.
- **rig-one** ma desktop na 0.31.2, a mobile na 0.32.0. W jednym repo są więc dwie wersje tokenów.

### 2. Toolchainy Rust różnią się, a w poprzedniej analizie pomyliłem pola

| Repo | Pin w `rust-toolchain.toml` | `rust-version` (MSRV) |
|---|---|---|
| rig-one | 1.98.1 | 1.96 |
| index-one | 1.98.1 | 1.77 (komentarz w pliku przyznaje, że graf zależności wymaga ≥ 1.85) |
| index-one-server | 1.96.1 | 1.87 (spike `s12-speech`: 1.88) |
| ivy-one | 1.94.0 | brak |

- W poprzedniej analizie wymieniłem tylko `rust-version`. Realnie kompilatory różnią się mniej: rig-one i index-one używają 1.98.1, serwer 1.96.1, a ivy-one 1.94.0.
- **index-one deklaruje MSRV 1.77, a nie zbuduje się na niczym poniżej 1.85.** Ta deklaracja jest nieprawdziwa.
- Edycje: 19 manifestów ma `2021`, 5 ma `2024`, a 29 dziedziczy z workspace'u. Nie sprawdzałem, które repo ma które.
- `index-one` buduje się z `index-one-server/crates/index-one-protocol`. Pin 1.98.1 vs 1.96.1 oznacza, że ten crate jest kompilowany dwoma różnymi kompilatorami.

### 3. Node
- `.nvmrc` ma `24` (wszystkie repa). Wersje `24.18.0` są dosłownie przypięte w index-one, ivy-one i surface-one.
- `engines` jest w sześciu repach. Strony `index-one-landing-page` (`>=22.12`) i oba serwery NestJS (`>=22`) dopuszczają Node 22, mimo że `.nvmrc` mówi 24. To niegroźne, ale CI i produkcja mogą się różnić.

### 4. Zależności ścieżkowe poza repo
Dokładnie dwie, obie z `index-one` do `index-one-server/crates/index-one-protocol`:
- `index-one/crates/index-one-core/Cargo.toml:89`
- `index-one/src-tauri/Cargo.toml:112`

Potwierdza to wcześniejszą obserwację. Pozostałe ścieżki w skanie prowadzą do crate'ów wewnątrz tego samego repo.

### Proponowane kroki
1. Zaktualizować `@surface-one` w rig-one (desktop) do 0.33.0 i ujednolicić mobile.
2. Zdecydować, czy ivy-one wraca do GitHub Packages. Tarballe 0.16.0 pewnie powstały z braku dostępu do rejestru.
3. Poprawić MSRV w index-one albo usunąć to pole.
4. Rozważyć wspólny pin Rust dla repozytoriów, które współdzielą `index-one-protocol`.

Wskaż, co zrobić dalej: mogę przygotować aktualizację `@surface-one` w rig-one albo przejść do przeglądu bezpieczeństwa `index-one-server`. Niczego nie zmieniałem w kodzie.