CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4995-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4995 demo
grafico:
	./bin/ara4995 grafico assets/grafico.svg
serve:
	./bin/ara4995 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4995 demo
	./bin/ara4995 grafico /tmp/ara4995-grafico.svg
	diff assets/grafico.svg /tmp/ara4995-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4995-bin
clean:
	rm -f bin/ara4995-bin
