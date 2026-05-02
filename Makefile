FILE := cv
DOCKER_IMAGE := texlive/texlive:latest

.PHONY: pdf clean

pdf:
	@if command -v pdflatex >/dev/null 2>&1; then \
		pdflatex -interaction=nonstopmode $(FILE).tex; \
	else \
		docker run --rm -v "$(PWD):/workspace" -w /workspace $(DOCKER_IMAGE) \
			pdflatex -interaction=nonstopmode $(FILE).tex; \
	fi

clean:
	rm -f $(FILE).pdf $(FILE).aux $(FILE).log $(FILE).out
