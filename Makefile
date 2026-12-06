# scripts - nothing to build; make check: the syntax of every script
.PHONY: check
check:
	for f in *.sh; do bash -n $$f || exit 1; done
	@echo "syntaxe : ok"
