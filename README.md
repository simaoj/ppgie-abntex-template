# Template de Tese/Dissertação (PPGIE/UFRGS)

Este repositório foi preparado como **template** LaTeX.

## Como usar

1. Preencha os metadados em `dados.tex`.
2. Escreva seus capítulos em `chapters/` (use os arquivos `1-introducao.tex` até `5-conclusao.tex` como base).
3. Atualize `pre/resumo.tex` e `pre/abstract.tex`.
4. Adicione suas referências em `referencias.bib`.

## Compilação

```bash
make build
```

Para compilação durante escrita (com log em `logs/latexmk-dev.log`):

```bash
make dev
```

Para limpar e compilar em sequência:

```bash
make all
```

Para limpar arquivos gerados:

```bash
make clean
```