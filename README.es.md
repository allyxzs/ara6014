# Guía de Ferias y Mercados de la Ciudad · ARA 6014

![demo](assets/demo.gif)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md)

[![CI](https://github.com/allyxzs/ara6014/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara6014/actions/workflows/ci.yml)

<img src="assets/logo.svg" width="84" align="right" alt="Guía de Ferias y Mercados de la Ciudad logo">

**Guía de mercados municipales y mercados de abastos.** Crystal, local-first, trilingual (EN/PT/ES).

## Qué hace

Guía de mercados municipales y mercados de abastos. La demo es offline y determinista: misma entrada, misma salida, siempre.

- Enseña el primer paso seguro, no todo el manual: quien llega aprende haciendo una rutina bien hecha, con la guía abierta y ayuda profesional nombrada para las decisiones que la necesitan.
- El precio de la feria tiene memoria: el mismo puesto, la misma lista, mes tras mes, muestra lo que realmente se encareció.
- El progreso es información, no presión: una semana de ciudad más lenta es un dato para el plan, y la vida real marca el ritmo antes que cualquier plazo. Para decisiones de salud o emergencia, busca un profesional calificado o servicios de emergencia.
- Todo queda en este dispositivo: exporta una copia JSON local bajo tu control; nada sobre tus vecinos, tu casa o ti se envía a ningún lugar.

![Screenshot](assets/print.png)

## Cómo ejecutarlo

Necesitas [Crystal](https://crystal-lang.org/install/) 1.10+ (sin shards, solo stdlib).

```sh
make demo     # deterministic demo
make serve    # web UI + API
make check    # format, specs, demo, chart diff, build
```

Luego abre <http://127.0.0.1:60140> — EN por defecto, PT/ES en el selector (preferencia guardada).

## Ejemplo real (demo determinista)

Entradas (ver `exemplo/entrada.json`):

- **Temas por aprender (puestos y precios de la feria)** = `56.0`
- **Temas ya cubiertos** = `14.0`
- **Temas por semana** = `1.0`
- **Semanas de estudio** = `8.0`

Salidas:

- **Temas restantes**: `42.0`
- **Necesario por semana**: `5.25`
- **Proyección de cubiertos**: `22.0`
- **Progreso hasta aquí (%)**: `25.0`

```console
$ ./bin/ara6014 demo
City Fairs & Markets Guide
{"agent": "ara6014", "name": "City Fairs & Markets Guide", "inputs": [56.0, 14.0, 1.0, 8.0], "result": [42.0, 5.25, 22.0, 25.0]}
$ ./bin/ara6014 calculate 56.0 14.0 1.0 8.0 1
```

![Cifra principal por ritmo](assets/grafico.svg)

## API

| Route | Description |
|---|---|
| `GET /` | Interfaz web trilingüe |
| `GET /api/health` | `{"ok":true,"agent":"ara6014","port":60140}` |
| `GET /api/demo` | Demo determinista en JSON |
| `POST /api/calculate` | `{"a":..,"b":..,"c":..,"d":..,"variant":1}` → result JSON |

## Arquitectura

Programa Crystal único: núcleo de cálculo puro, CLI y `HTTP::Server` de la stdlib ligado solo a `127.0.0.1`. La página trilingüe (EN por defecto, PT, ES, preferencia guardada en `localStorage`) va incrustada en el binario; la misma fórmula corre en el navegador, la CLI y `POST /api/calculate`, y los specs fijan los tres a los mismos números.

## Privacidad

Local y privado: sin cuenta, sin nube, sin telemetría, sin peticiones externas. Tus vecinos, tu casa y tus notas nunca salen de esta máquina; exportar e importar son archivos JSON locales bajo tu control.

## Límites honestos

Herramienta educativa y local: sin cuentas, sin rastreo, nada sale de este dispositivo y ningún dato de vecinos o de tu casa se envía a ningún lugar. No reemplaza a un profesional calificado ni a los servicios de emergencia y no da recomendación personalizada de salud o seguridad. Salud y emergencia son solo educativos: en una emergencia, llama a los servicios de emergencia. El precio de la feria tiene memoria: el mismo puesto, la misma lista, mes tras mes, muestra lo que realmente se encareció.

## Pruebas

`make check` ejecuta `crystal tool format --check`, `crystal spec` (matemática del núcleo con caso verificado a mano, factor de ritmo, validación, límites educativos en los tres idiomas, export/import local, página trilingüe, ejemplo de accesibilidad - enlace de salto, foco visible, aria-live, movimiento reducido, texto alternativo - READMEs enlazados, gráfico determinista), la demo, diff del gráfico y build limpio.

## Licencia

MIT © 2026 allyxzs. Parte de la familia ARA (60xx · Barrio, Ciudad y Vida Urbana).
