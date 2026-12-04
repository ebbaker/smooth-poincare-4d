# All three blueprints share the Lake project and the leanblueprint installation.
export PYTHONDONTWRITEBYTECODE := 1
include ../blueprint/Makefile

PORT ?= 8000

.PHONY: serve
serve:
	@if [ ! -f web/index.html ] || [ ! -f web/dep_graph_document.html ]; then \
		$(MAKE) web; \
	fi
	@test -f web/index.html && test -f web/dep_graph_document.html
	python3 -u -m http.server --bind 127.0.0.1 --directory "$(CURDIR)/web" "$(PORT)"
