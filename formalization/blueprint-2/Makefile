# Both editions run from a sibling of the same pinned Lake package.
export PYTHONDONTWRITEBYTECODE := 1
include ../blueprint/Makefile

PORT ?= 8000

.PHONY: serve
serve:
	@if [ ! -f web/index.html ] || [ ! -f web/dep_graph_document.html ]; then \
		$(MAKE) web; \
	fi
	@test -f web/index.html && test -f web/dep_graph_document.html || { \
		echo "Blueprint 2 web build did not produce the homepage and dependency graph." >&2; \
		exit 1; \
	}
	python3 -u -m http.server --bind 127.0.0.1 --directory "$(CURDIR)/web" "$(PORT)"
