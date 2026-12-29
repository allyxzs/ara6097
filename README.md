# Urban Life Organizer · ARA 6097

![demo](assets/demo.gif)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md)

[![CI](https://github.com/allyxzs/ara6097/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara6097/actions/workflows/ci.yml)

<img src="assets/logo.svg" width="84" align="right" alt="Urban Life Organizer logo">

**Neighborhood errands and notes list.** Crystal, local-first, trilingual (EN/PT/ES).

## What it does

Neighborhood errands and notes list. The demo is offline and deterministic: same input, same output, every time.

- Write the errand with its place attached: 'pharmacy on the corner' gets done; 'pharmacy someday' does not.
- A recado delivered is a relationship kept: note who asked, who received, and close the loop the same day.
- Clear three small pendências before one big one: momentum in the neighborhood list is a real force.
- Everything stays on this device: export a local JSON backup you control; names and notes about neighbors never leave this machine.

![Screenshot](assets/print.png)

## Run it

You need [Crystal](https://crystal-lang.org/install/) 1.10+ (no shards, stdlib only).

```sh
make demo     # deterministic demo
make serve    # web UI + API
make check    # format, specs, demo, chart diff, build
```

Then open <http://127.0.0.1:60970> — EN by default, PT/ES in the selector (preference saved).

## Real example (deterministic demo)

Inputs (see `exemplo/entrada.json`):

- **Errands and notes to clear** = `48.0`
- **Already cleared** = `19.0`
- **Cleared per week** = `6.0`
- **Weeks to clear them** = `5.0`

Outputs:

- **Still to clear**: `29.0`
- **Needed per week**: `5.8`
- **Projected cleared**: `48.0`
- **Progress so far (%)**: `39.58`

```console
$ ./bin/ara6097 demo
Urban Life Organizer
{"agent":"ara6097","name":"Urban Life Organizer","inputs":[48.0,19.0,6.0,5.0],"result":[29.0,5.8,48.0,39.58]}
$ ./bin/ara6097 calculate 48.0 19.0 6.0 5.0 1
```

![Headline figure by pace](assets/grafico.svg)

## API

| Route | Description |
|---|---|
| `GET /` | Trilingual web UI |
| `GET /api/health` | `{"ok":true,"agent":"ara6097","port":60970}` |
| `GET /api/demo` | Deterministic demo as JSON |
| `POST /api/calculate` | `{"a":..,"b":..,"c":..,"d":..,"variant":1}` → result JSON |

## Architecture

Single Crystal program: pure calculation core, CLI, and a stdlib `HTTP::Server` bound to `127.0.0.1` only. The trilingual page (EN default, PT, ES, preference saved in `localStorage`) is embedded in the binary; the same formula runs in the browser, the CLI and `POST /api/calculate`, and specs pin all three to the same numbers.

## Privacy

Local-first and private: no account, no cloud, no telemetry, no external requests. Your neighbors, home and notes never leave this machine; export and import are local JSON files you control.

## Honest limits

Educational, local-first tool: no accounts, no tracking, nothing leaves this device; no data about neighbors or your home is sent anywhere. It does not replace a qualified professional or emergency services and gives no personalized health or safety recommendation. Health and emergencies are educational only: in an emergency, call the emergency services. A recado delivered is a relationship kept: note who asked, who received, and close the loop the same day.

## Tests

`make check` runs `crystal tool format --check`, `crystal spec` (core math with a hand-checked case, pace factor, validation, educational limits in the three languages, local export/import, trilingual page, accessibility example - skip link, visible focus, aria-live, reduced motion, alt text - linked READMEs, deterministic chart), the demo, a chart diff and a clean build.

## License

MIT © 2026 allyxzs. Part of the ARA family (60xx · Neighborhood, City & Urban Life).
