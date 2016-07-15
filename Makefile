SHELL = /bin/sh
RPTCOMMON_DIR = .
MAKE_RULES = $(RPTCOMMON_DIR)/Makefile
WIKI_DIR = build_tele.wiki

TARGET_FILE = notes.pdf
SRC_FILES := Test_Guide.md
WIKI_FILES := $(addprefix $(WIKI_DIR)/, $(SRC_FILES))
TEMPLATE_TEX = $(RPTCOMMON_DIR)/template.tex
DOCUMENTCLASS = report
GEOMETRY = "scale={.75586,.79265},top=30.6mm,a4paper"
PANDOC = pandoc
PANDOC_ARGS = --template=$(TEMPLATE_TEX) --latex-engine=xelatex -N \
	      -V fontsize=12pt -V papersize=a4 \
	      -V documentclass=$(DOCUMENTCLASS) \
	      -V indent --toc
WIKI_ARGS = --toc -t markdown_github

pdf : $(TARGET_FILE)

$(TARGET_FILE) : $(SRC_FILES) $(TEMPLATE_TEX) $(MAKE_RULES)
	@echo making report, please wait...
	$(PANDOC) $(PANDOC_ARGS) $(SRC_FILES) -o $@

wiki : $(WIKI_FILES) $(MAKE_RULES)

$(WIKI_DIR)/%.md: %.md $(MAKE_RULES)
	$(PANDOC) $(WIKI_ARGS) $< -o $@
	mv $@ "$(WIKI_DIR)/$(subst _, ,$<)"

.SILENT : $(TARGET_FILE)
.PHONY : pdf clean wiki
clean :
	$(RM) $(TARGET_FILE)
