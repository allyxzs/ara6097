CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara6097-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara6097 demo
grafico:
	./bin/ara6097 grafico assets/grafico.svg
serve:
	./bin/ara6097 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara6097 demo
	./bin/ara6097 grafico /tmp/ara6097-grafico.svg
	diff assets/grafico.svg /tmp/ara6097-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara6097-bin
clean:
	rm -f bin/ara6097-bin
