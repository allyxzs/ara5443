# 🧸 ARA 5443 · Guia · Brinquedos Educativos

[![CI](https://github.com/allyxzs/ara5443/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5443/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara5443/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara5443/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara5443/)

## Sobre
Agent local-first e trilíngue para **Brinquedos Educativos** no papel de **Guia**. Registre momentos e monte a retrospectiva.

- 🧸 Fundamentos de brinquedos educativos
- 🧸 Plano semanal de brinquedos educativos
- 🧸 Checklist de brinquedos educativos
- 🧸 Notas de brinquedos educativos

## Print
![ARA 5443 screenshot](docs/screenshot.png)

## Demonstração
![ARA 5443 demo](docs/demo.gif)

## Como usar
Abra a página ao vivo, escolha English, Português ou Español (a escolha fica salva) e use as ferramentas da página. Suas entradas são salvas automaticamente neste navegador.

## Privacidade e limites
Tudo roda localmente: os dados ficam no seu navegador (localStorage), sem contas e sem rastreamento. Nenhum dado de crianças sai deste aparelho; conteúdo educativo seguindo segurança infantil.

## Desenvolvimento
Crystal is the primary language: the tested core lives in `src/ara5443.cr` with specs in `spec/ara5443_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
