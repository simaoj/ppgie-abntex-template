# Template de Tese e Projeto de Tese (PPGIE/UFRGS)

Este repositório foi preparado como **template** LaTeX.

## Como usar

1. Preencha os metadados em `dados.tex`.
2. Escreva seus capítulos em `chapters/` (use os arquivos `1-introducao.tex` até `5-conclusao.tex` como base).
3. Atualize `pre/resumo.tex` e `pre/abstract.tex`.
4. Adicione suas referências em `referencias.bib`.

## Requisitos

- `make`
- distribuição LaTeX com `pdflatex`, `latexmk` e `biber`
- compilação com `--shell-escape` habilitada (já configurada em `latexmkrc`)

No macOS, a forma mais simples é instalar o MacTeX (inclui `pdflatex`, `latexmk` e `biber`) e garantir que o `make` esteja disponível nas Command Line Tools do Xcode.

No Linux (Debian/Ubuntu), você pode instalar com:

```bash
sudo apt update
sudo apt install -y make latexmk texlive-full biber
```

No Windows, recomendamos usar WSL (Ubuntu), pois os comandos `make` deste projeto seguem o fluxo Unix/Linux.

Instalação do WSL (PowerShell como administrador):

```powershell
wsl --install
```

Depois, no terminal do Ubuntu (WSL), siga os mesmos passos de instalação do Linux (Debian/Ubuntu) mostrados acima.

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