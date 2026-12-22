CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara3864-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara3864 demo
grafico:
	./bin/ara3864 grafico assets/grafico.svg
serve:
	./bin/ara3864 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara3864 demo
	./bin/ara3864 grafico /tmp/ara3864-grafico.svg
	diff assets/grafico.svg /tmp/ara3864-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara3864-bin
clean:
	rm -f bin/ara3864-bin
