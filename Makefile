CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara6014-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara6014 demo
grafico:
	./bin/ara6014 grafico assets/grafico.svg
serve:
	./bin/ara6014 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara6014 demo
	./bin/ara6014 grafico /tmp/ara6014-grafico.svg
	diff assets/grafico.svg /tmp/ara6014-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara6014-bin
clean:
	rm -f bin/ara6014-bin
