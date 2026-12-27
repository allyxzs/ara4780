# Contemporary Circus Planner · ARA 4780

![demo](assets/demo.gif)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md)

[![CI](https://github.com/allyxzs/ara4780/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara4780/actions/workflows/ci.yml)

<img src="assets/logo.svg" width="84" align="right" alt="Contemporary Circus Planner logo">

**Local contemporary circus planner with goals, tasks, deadlines and on-device reminders.** Crystal, local-first, trilingual (EN/PT/ES).

## What it does

Local contemporary circus planner with goals, tasks, deadlines and on-device reminders. The demo is offline and deterministic: same input, same output, every time.

- A premiere date becomes a weekly number: scenes left divided by rehearsal weeks. Adjust the pace, never the warm-up or the rest day.
- Circus is risk made readable: train progressions, check rigging with qualified people, and never let applause talk you into a trick you have not landed tired.
- Progress is information, not pressure: a slower rehearsal week is data for the plan, and rest and warm-up come before speed to the premiere.
- Everything stays on this device: export a local JSON backup you control; nothing about your productions or you is sent anywhere.

![Screenshot](assets/print.png)

## Run it

You need [Crystal](https://crystal-lang.org/install/) 1.10+ (no shards, stdlib only).

```sh
make demo     # deterministic demo
make serve    # web UI + API
make check    # format, specs, demo, chart diff, build
```

Then open <http://127.0.0.1:47800> — EN by default, PT/ES in the selector (preference saved).

## Real example (deterministic demo)

Inputs (see `exemplo/entrada.json`):

- **Planned circus acts** = `52.0`
- **Already done** = `13.0`
- **Done per week** = `1.0`
- **Weeks in the plan** = `7.0`

Outputs:

- **Still to do**: `39.0`
- **Needed per week**: `5.57`
- **Projected by the deadline**: `20.0`
- **Progress so far (%)**: `25.0`

```console
$ ./bin/ara4780 demo
Contemporary Circus Planner
{"agent": "ara4780", "name": "Contemporary Circus Planner", "inputs": [52.0, 13.0, 1.0, 7.0], "result": [39.0, 5.57, 20.0, 25.0]}
$ ./bin/ara4780 calculate 52.0 13.0 1.0 7.0 1
```

![Headline figure by pace](assets/grafico.svg)

## API

| Route | Description |
|---|---|
| `GET /` | Trilingual web UI |
| `GET /api/health` | `{"ok":true,"agent":"ara4780","port":47800}` |
| `GET /api/demo` | Deterministic demo as JSON |
| `POST /api/calculate` | `{"a":..,"b":..,"c":..,"d":..,"variant":1}` → result JSON |

## Architecture

Single Crystal program: pure calculation core, CLI, and a stdlib `HTTP::Server` bound to `127.0.0.1` only. The trilingual page (EN default, PT, ES, preference saved in `localStorage`) is embedded in the binary; the same formula runs in the browser, the CLI and `POST /api/calculate`, and specs pin all three to the same numbers.

## Privacy

Local-first and private: no account, no cloud, no telemetry, no external requests. Your stage data never leaves this machine; export and import are local JSON files you control.

## Honest limits

Educational, local-first tool: no accounts, no tracking, nothing leaves this device. Protected plays and texts appear only as short excerpts with credit; check performance rights before staging any work that is not yours. Circus is risk made readable: train progressions, check rigging with qualified people, and never let applause talk you into a trick you have not landed tired.

## Tests

`make check` runs `crystal tool format --check`, `crystal spec` (core math with a hand-checked case, pace factor, validation, educational limits in the three languages, local export/import, trilingual page, accessibility example - skip link, visible focus, aria-live, reduced motion, alt text - linked READMEs, deterministic chart), the demo, a chart diff and a clean build.

## License

MIT © 2026 allyxzs. Part of the ARA family (47xx · Theatre, Stage & Performance).
