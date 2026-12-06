# scripts - nothing to build; make check: the syntax of every script
.PHONY: check
check:
	for f in *.sh; do bash -n $$f || exit 1; done
	@echo "syntaxe : ok"

# make deb: the package osmo-banc-scripts into dist/ (Ubuntu 24.04; needs dpkg-dev and debhelper).
# Built in a copy: nothing is left beside the repository. -d: nothing is compiled, no build-essential needed.
.PHONY: deb
deb:
	@command -v dpkg-buildpackage >/dev/null || { echo "sudo apt install dpkg-dev debhelper"; exit 1; }
	@D="$$(mktemp -d)" && mkdir "$$D/src" \
	  && tar --exclude=./dist --exclude=./.git -cf - . | tar -C "$$D/src" -xf - \
	  && (cd "$$D/src" && dpkg-buildpackage -us -uc -b -d >"$$D/build.log" 2>&1 || { tail -20 "$$D/build.log"; exit 1; }) \
	  && mkdir -p dist && cp "$$D"/osmo-banc-scripts_*.deb dist/ && rm -r "$$D"
	@ls -1 dist/osmo-banc-scripts_*.deb
