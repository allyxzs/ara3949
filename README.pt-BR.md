# Guia de Seguros Pessoais · ARA 3949

![demo](assets/demo.gif)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md)

<img src="assets/logo.svg" width="84" align="right" alt="Guia de Seguros Pessoais logo">

**Guia interativo de seguros pessoais com exemplos calculados, armadilhas comuns e perguntas frequentes.** Crystal, local-first, trilingual (EN/PT/ES).

## O que faz

Guia interativo de seguros pessoais com exemplos calculados, armadilhas comuns e perguntas frequentes. A demo é offline e determinística: mesma entrada, mesma saída, sempre.

- Exemplos calculados mostram cada passo: mude um número por vez e observe o resultado.
- Armadilha comum: taxa fixa mensal baixa pode comer silenciosamente a parte de juros do exemplo.
- Juros compostos versus simples é a lição inteira: compare as duas saídas.
- As perguntas frequentes aqui são educativas, nunca recomendação para o seu caso.

![Print da interface](assets/print.png)

## Como rodar

Você precisa do [Crystal](https://crystal-lang.org/install/) 1.10+ (sem shards, só stdlib).

```sh
make demo     # deterministic demo
make serve    # web UI + API
make check    # format, specs, demo, chart diff, build
```

Depois abra <http://127.0.0.1:39490> — EN by default, PT/ES in the selector (preference saved).

## Exemplo real (demo determinística)

Entradas (see `exemplo/entrada.json`):

- **Valor do exemplo calculado** = `1000.0`
- **Taxa mensal do exemplo (%)** = `0.33`
- **Meses no exemplo** = `12.0`
- **Taxa fixa mensal do exemplo** = `10.0`

Saídas:

- **Valor final do exemplo (composto)**: `1040.33`
- **Parte de juros do exemplo**: `40.33`
- **Taxas fixas no exemplo**: `120.0`
- **Comparação com juros simples**: `1039.6`

```console
$ ./bin/ara3949 demo
Personal Insurance Guide
{"agent": "ara3949", "name": "Personal Insurance Guide", "inputs": [1000.0, 0.33, 12.0, 10.0], "result": [1040.33, 40.33, 120.0, 1039.6]}
$ ./bin/ara3949 calculate 1000.0 0.33 12.0 10.0 3
```

![Figura principal por variante](assets/grafico.svg)

## API

| Route | Description |
|---|---|
| `GET /` | Trilingual web UI |
| `GET /api/health` | `{"ok":true,"agent":"ara3949","port":39490}` |
| `GET /api/demo` | Deterministic demo as JSON |
| `POST /api/calculate` | `{"a":..,"b":..,"c":..,"d":..,"variant":1}` → result JSON |

## Arquitetura

Programa Crystal único: núcleo de cálculo puro, CLI e `HTTP::Server` da stdlib só em `127.0.0.1`. A página trilíngue (EN padrão, PT, ES, preferência salva em `localStorage`) vai embutida no binário; a mesma fórmula roda no navegador, na CLI e no `POST /api/calculate`, e os specs prendem os três aos mesmos números.

## Privacidade

Local e privado: sem conta, sem nuvem, sem telemetria, sem requisições externas. Seus números financeiros nunca saem desta máquina; exportação e importação são arquivos JSON locais que você controla.

## Limites honestos

Ferramenta educativa de organização apenas: sem recomendação financeira personalizada, sem conectar conta bancária, sem promessa de retorno e sem recomendação de produto, investimento, empréstimo, imposto ou seguro para o seu caso. Cada número é digitado por você, as taxas são premissas que você escolhe e cenários são aritmética, não previsão. Decisões reais pedem sua própria pesquisa e, quando importa, profissional qualificado e fontes oficiais (extratos, contratos, receita, seguradora).

## Testes

`make check` roda `crystal tool format --check`, `crystal spec` (matemática do núcleo com caso financeiro conferido à mão, variante, validação, limites educativos nos três idiomas, exportação/importação locais, página trilíngue, exemplo de acessibilidade - skip link, foco visível, aria-live, movimento reduzido, textos alternativos - READMEs linkados, gráfico determinístico), a demo, diff do gráfico e build limpo.

## Licença

MIT © 2026 allyxzs. Part of the ARA family (39xx · Personal Finance & Everyday Economy).
