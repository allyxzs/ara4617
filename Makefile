CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4617-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4617 demo
grafico:
	./bin/ara4617 grafico assets/grafico.svg
serve:
	./bin/ara4617 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4617 demo
	./bin/ara4617 grafico /tmp/ara4617-grafico.svg
	diff assets/grafico.svg /tmp/ara4617-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4617-bin
clean:
	rm -f bin/ara4617-bin
