CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara3949-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara3949 demo
grafico:
	./bin/ara3949 grafico assets/grafico.svg
serve:
	./bin/ara3949 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara3949 demo
	./bin/ara3949 grafico /tmp/ara3949-grafico.svg
	diff assets/grafico.svg /tmp/ara3949-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara3949-bin
clean:
	rm -f bin/ara3949-bin
