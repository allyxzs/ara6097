# Organizador de Vida Urbana · ARA 6097

![demo](assets/demo.gif)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md)

[![CI](https://github.com/allyxzs/ara6097/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara6097/actions/workflows/ci.yml)

<img src="assets/logo.svg" width="84" align="right" alt="Organizador de Vida Urbana logo">

**Lista de pendientes y recados del barrio.** Crystal, local-first, trilingual (EN/PT/ES).

## Qué hace

Lista de pendientes y recados del barrio. La demo es offline y determinística: misma entrada, misma salida, siempre.

- Escribe el pendiente con su lugar: 'farmacia de la esquina' se resuelve; 'farmacia algún día' no.
- Un recado entregado es una relación cuidada: anota quién pidió, quién recibió y cierra el ciclo el mismo día.
- Resuelve tres pendientes pequeños antes que uno grande: el impulso en la lista del barrio es una fuerza real.
- Todo queda en este dispositivo: exporta una copia JSON local bajo tu control; los nombres y notas sobre vecinos nunca salen de esta máquina.

![Screenshot](assets/print.png)

## Cómo ejecutarlo

Necesitas [Crystal](https://crystal-lang.org/install/) 1.10+ (sin shards, solo stdlib).

```sh
make demo     # deterministic demo
make serve    # web UI + API
make check    # format, specs, demo, chart diff, build
```

Luego abre <http://127.0.0.1:60970> — EN por defecto, PT/ES en el selector (preferencia guardada).

## Ejemplo real (demo determinística)

Entradas (ver `exemplo/entrada.json`):

- **Pendientes y recados por resolver** = `48.0`
- **Ya resueltos** = `19.0`
- **Resueltos por semana** = `6.0`
- **Semanas para resolverlos** = `5.0`

Salidas:

- **Falta resolver**: `29.0`
- **Necesario por semana**: `5.8`
- **Proyección de resueltos**: `48.0`
- **Progreso hasta aquí (%)**: `39.58`

```console
$ ./bin/ara6097 demo
Urban Life Organizer
{"agent":"ara6097","name":"Urban Life Organizer","inputs":[48.0,19.0,6.0,5.0],"result":[29.0,5.8,48.0,39.58]}
$ ./bin/ara6097 calculate 48.0 19.0 6.0 5.0 1
```

![Cifra principal por ritmo](assets/grafico.svg)

## API

| Route | Description |
|---|---|
| `GET /` | UI web trilingüe |
| `GET /api/health` | `{"ok":true,"agent":"ara6097","port":60970}` |
| `GET /api/demo` | Demo determinística en JSON |
| `POST /api/calculate` | `{"a":..,"b":..,"c":..,"d":..,"variant":1}` → JSON de resultado |

## Arquitectura

Programa Crystal único: núcleo de cálculo puro, CLI y `HTTP::Server` de la stdlib ligado solo a `127.0.0.1`. La página trilingüe (EN por defecto, PT, ES, preferencia guardada en `localStorage`) va incrustada en el binario; la misma fórmula corre en el navegador, la CLI y `POST /api/calculate`, y los specs fijan los tres a los mismos números.

## Privacidad

Local y privado: sin cuenta, sin nube, sin telemetría, sin peticiones externas. Tus vecinos, tu casa y tus notas nunca salen de esta máquina; exportar e importar son archivos JSON locales bajo tu control.

## Límites honestos

Herramienta educativa y local: sin cuentas, sin rastreo, nada sale de este dispositivo y ningún dato de vecinos o de tu casa se envía a ningún lugar. No reemplaza a un profesional calificado ni a los servicios de emergencia y no da recomendación personalizada de salud o seguridad. Salud y emergencia son solo educativos: en una emergencia, llama a los servicios de emergencia. Un recado entregado es una relación cuidada: anota quién pidió, quién recibió y cierra el ciclo el mismo día.

## Pruebas

`make check` ejecuta `crystal tool format --check`, `crystal spec` (matemática del núcleo con caso verificado a mano, factor de ritmo, validación, límites educativos en los tres idiomas, export/import local, página trilingüe, ejemplo de accesibilidad - enlace de salto, foco visible, aria-live, movimiento reducido, texto alternativo - READMEs enlazados, gráfico determinístico), la demo, diff del gráfico y compilación limpia.

## Licencia

MIT © 2026 allyxzs. Part of the ARA family (60xx · Neighborhood, City & Urban Life).
