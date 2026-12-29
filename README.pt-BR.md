# Organizador de Vida Urbana · ARA 6097

![demo](assets/demo.gif)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md)

[![CI](https://github.com/allyxzs/ara6097/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara6097/actions/workflows/ci.yml)

<img src="assets/logo.svg" width="84" align="right" alt="Organizador de Vida Urbana logo">

**Lista de pendências e recados do bairro.** Crystal, local-first, trilingual (EN/PT/ES).

## O que faz

Lista de pendências e recados do bairro. A demo é offline e determinística: mesma entrada, mesma saída, sempre.

- Escreva a pendência com o lugar junto: 'farmácia da esquina' se resolve; 'farmácia um dia' não.
- Recado entregue é relação mantida: anote quem pediu, quem recebeu e feche o ciclo no mesmo dia.
- Resolva três pendências pequenas antes de uma grande: embalo na lista do bairro é força real.
- Tudo fica neste aparelho: exporte um backup JSON local sob seu controle; nomes e notas sobre vizinhos nunca saem desta máquina.

![Screenshot](assets/print.png)

## Como rodar

Você precisa de [Crystal](https://crystal-lang.org/install/) 1.10+ (sem shards, só stdlib).

```sh
make demo     # deterministic demo
make serve    # web UI + API
make check    # format, specs, demo, chart diff, build
```

Depois abra <http://127.0.0.1:60970> — EN por padrão, PT/ES no seletor (preferência salva).

## Exemplo real (demo determinística)

Entradas (veja `exemplo/entrada.json`):

- **Pendências e recados a resolver** = `48.0`
- **Já resolvidos** = `19.0`
- **Resolvidos por semana** = `6.0`
- **Semanas para resolver** = `5.0`

Saídas:

- **Falta resolver**: `29.0`
- **Necessário por semana**: `5.8`
- **Projeção de resolvidos**: `48.0`
- **Progresso até aqui (%)**: `39.58`

```console
$ ./bin/ara6097 demo
Urban Life Organizer
{"agent":"ara6097","name":"Urban Life Organizer","inputs":[48.0,19.0,6.0,5.0],"result":[29.0,5.8,48.0,39.58]}
$ ./bin/ara6097 calculate 48.0 19.0 6.0 5.0 1
```

![Número principal por ritmo](assets/grafico.svg)

## API

| Route | Description |
|---|---|
| `GET /` | UI web trilíngue |
| `GET /api/health` | `{"ok":true,"agent":"ara6097","port":60970}` |
| `GET /api/demo` | Demo determinística em JSON |
| `POST /api/calculate` | `{"a":..,"b":..,"c":..,"d":..,"variant":1}` → JSON de resultado |

## Arquitetura

Programa Crystal único: núcleo de cálculo puro, CLI e `HTTP::Server` da stdlib ligado só em `127.0.0.1`. A página trilíngue (EN padrão, PT, ES, preferência salva em `localStorage`) vai embutida no binário; a mesma fórmula roda no navegador, na CLI e em `POST /api/calculate`, e os specs prendem os três aos mesmos números.

## Privacidade

Local e privado: sem conta, sem nuvem, sem telemetria, sem requisições externas. Seus vizinhos, sua casa e suas notas nunca saem desta máquina; exportar e importar são arquivos JSON locais sob seu controle.

## Limites honestos

Ferramenta educativa e local: sem contas, sem rastreamento, nada sai deste aparelho e nenhum dado de vizinhos ou da sua casa é enviado a lugar nenhum. Não substitui profissional habilitado nem serviços de emergência e não dá recomendação personalizada de saúde ou segurança. Saúde e emergência são só educativos: em emergência, ligue para os serviços de emergência. Recado entregue é relação mantida: anote quem pediu, quem recebeu e feche o ciclo no mesmo dia.

## Testes

`make check` roda `crystal tool format --check`, `crystal spec` (matemática do núcleo com caso conferido à mão, fator de ritmo, validação, limites educativos nos três idiomas, export/import local, página trilíngue, exemplo de acessibilidade - link de pular, foco visível, aria-live, movimento reduzido, texto alternativo - READMEs linkados, gráfico determinístico), a demo, diff do gráfico e build limpo.

## Licença

MIT © 2026 allyxzs. Part of the ARA family (60xx · Neighborhood, City & Urban Life).
