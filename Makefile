# make             build the examples and the examiner report
# make DOC=thesis  build thesis.pdf
EXAMPLES = example-kol example-kol-phd example-kol-phd-autoreferat example-kas
DOC ?=
LATEXMK = latexmk -lualatex -interaction=nonstopmode -halt-on-error

ifeq ($(DOC),)
all: $(EXAMPLES:=.pdf) examiner-report.pdf
else
all: $(DOC).pdf
endif

example-kol-phd.pdf example-kol-phd-autoreferat.pdf: example-kol-phd-meta.tex

%.pdf: %.tex upolthesis.cls upolthesis-*.def
	$(LATEXMK) $*
	./upol-count.sh $*
	$(LATEXMK) -g $*

examiner-report.pdf: examiner-report.tex
	$(LATEXMK) examiner-report

clean:
	latexmk -c $(or $(DOC),$(EXAMPLES) examiner-report)
	rm -f *.chars *.bbl *.run.xml

.PHONY: all clean
