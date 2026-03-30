.PHONY: clean build

all: clean build

dev: 
	@mkdir -p logs
	@latexmk -pdf -f -interaction=nonstopmode main.tex 2>&1 | tee logs/latexmk-dev.log
build:
	@mkdir -p logs
	@latexmk -pdf -f -interaction=nonstopmode main.tex 2>&1 | tee logs/latexmk-build.log

clean:
	@echo "Cleaning up temporary files from the LaTeX project..."
	@latexmk -C >/dev/null 2>&1 || true
	@for ext in aux bbl bcf blg fdb_latexmk fls log out run.xml synctex.gz toc lof lot nav snm vrb; do \
		find . -type f -name "*.$$ext" -exec rm -v {} +; \
	done
