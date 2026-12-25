# PolyglotData: mapa de conceitos

Base pessoal de conceitos de tecnologia, publicada em polyglotdata.com com o [Quartz](https://quartz.jzhao.xyz).

## Escrever

As páginas ficam em `content/`, uma por conceito. A inicial é `content/index.md`. Cada página começa assim:

```markdown
---
title: "Nome do conceito"
date: 2026-12-25
description: "Uma frase que resume a página"
tags: ["ia", "dados"]
---
```

Para ligar uma página a outra: `[Contexto](contexto.md)`. O mapa e a lista de quem aponta para a página são montados sozinhos.

## Ver no computador

Requer Node 22.22 ou mais novo. Na primeira vez, ou depois de baixar o projeto de novo:

```bash
npm ci
```

Para abrir o site em http://localhost:8080, atualizando a cada alteração salva:

```bash
npx quartz build --serve --port 8080
```

## Publicar

Primeiro, guardar as alterações na `master`:

```bash
git add content
git commit -m "Descreva a mudança"
git push origin master
```

Depois, enviar o site para polyglotdata.com:

```bash
./publicar.sh
```

Para só ver o que mudaria, sem publicar: `./publicar.sh --teste`.

## Configuração

Título, cores, idioma e recursos ficam em `quartz.config.yaml`.

## Histórico

A versão anterior do site, feita com Pelican, está no histórico do Git e no arquivo morto.
