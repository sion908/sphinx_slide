# Makefile configuration
SPHINXOPTS    ?=
SPHINXBUILD   ?= uv run sphinx-build
SOURCEDIR     = source
BUILDDIR      = build
REVEALJSDIR   = $(BUILDDIR)/revealjs

# List of presentations
PRESENTATIONS = 260223_ailt 260319_geeks_who_drink_in_nagasaki 260515_naite_lt 260519_engineer_plus_3 260620_pelican_hands_on 260626_naite_lt_unlearning 260908_yokatech_lt_jj 261023_aws_cbs_fukuoka 261226_jawsug_toyama_lt

.PHONY: help Makefile all-slides clean-all $(PRESENTATIONS)

# Put it first so that "make" without argument is like "make help".
help:
	@$(SPHINXBUILD) -M help "$(SOURCEDIR)" "$(BUILDDIR)" $(SPHINXOPTS) $(O)

# Build a specific presentation
$(PRESENTATIONS):
	@echo "Building $@..."
	@$(SPHINXBUILD) -M revealjs "$(SOURCEDIR)/slides/$@" "$(BUILDDIR)/$@" $(SPHINXOPTS) $(O)
	@mkdir -p $(REVEALJSDIR)/$@
	@cp -r $(BUILDDIR)/$@/revealjs/* $(REVEALJSDIR)/$@/
	@if [ -f $(REVEALJSDIR)/_static/sphinx_nekochan.css ]; then cp -f $(REVEALJSDIR)/_static/sphinx_nekochan.css $(REVEALJSDIR)/$@/_static/; fi
	@mkdir -p $(REVEALJSDIR)/slides/$@
	@if [ -d $(BUILDDIR)/$@/revealjs/_images ]; then mkdir -p $(REVEALJSDIR)/slides/$@/_images && cp -r $(BUILDDIR)/$@/revealjs/_images/* $(REVEALJSDIR)/slides/$@/_images/; fi

# Build the top-level index (HTML)
top-index:
	@echo "Building top-level index..."
	@$(SPHINXBUILD) -M html "$(SOURCEDIR)" "$(BUILDDIR)/top" $(SPHINXOPTS) $(O)
	@mkdir -p $(REVEALJSDIR)
	@cp -r $(BUILDDIR)/top/html/* $(REVEALJSDIR)/
	@mkdir -p $(REVEALJSDIR)/slides/shared
	@cp -r $(SOURCEDIR)/slides/shared/_image $(REVEALJSDIR)/slides/shared/
	@cp -r $(SOURCEDIR)/slides/shared/_static $(REVEALJSDIR)/slides/shared/
	@echo "Copying PWA files to dist..."
	@cp $(SOURCEDIR)/_static/manifest.json $(REVEALJSDIR)/manifest.json
	@mkdir -p $(REVEALJSDIR)/icons
	@cp -r $(SOURCEDIR)/_static/icons/* $(REVEALJSDIR)/icons/

# Build everything
all-slides: top-index
	@echo "Building presentations..."
	@for pres in $(PRESENTATIONS); do \
		$(MAKE) $$pres; \
	done
	@echo "All presentations and top-index built in $(REVEALJSDIR)"

# Clean all builds
clean-all:
	@rm -rf $(BUILDDIR)/*
	@echo "All builds cleaned."

# Catch-all target: route all unknown targets to Sphinx using the new
# "make mode" option.  $(O) is meant as a shortcut for $(SPHINXOPTS).
%: Makefile
	@$(SPHINXBUILD) -M $@ "$(SOURCEDIR)" "$(BUILDDIR)" $(SPHINXOPTS) $(O)
