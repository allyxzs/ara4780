CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4780-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4780 demo
grafico:
	./bin/ara4780 grafico assets/grafico.svg
serve:
	./bin/ara4780 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4780 demo
	./bin/ara4780 grafico /tmp/ara4780-grafico.svg
	diff assets/grafico.svg /tmp/ara4780-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4780-bin
clean:
	rm -f bin/ara4780-bin
