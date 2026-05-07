# SpiderWire — dev shortcuts for the gss-ctrl CLI.

PORT     ?= /dev/ttyUSB0
ADDR     ?= 0x0A
QTY      ?= 28
SPEED    ?= 15
PCT      ?= 50
INTERVAL ?= 1.0
HEARTBEAT ?= 3.5

PYTHON ?= uv run python

.PHONY: install test lint build scan poll read fan blower light help

help:
	@echo "Dev:"
	@echo "  make install                       Install deps + dev extras (uv sync --extra dev)"
	@echo "  make test                          Run pytest suite"
	@echo "  make lint                          Run ruff"
	@echo "  make build                         Build wheel + sdist into dist/"
	@echo ""
	@echo "Bus operations:"
	@echo "  make scan    PORT=/dev/ttyUSB0      Scan bus for devices"
	@echo "  make poll    PORT=/dev/ttyUSB0      Master mode (poll + heartbeat)"
	@echo "  make read    PORT=... ADDR=0x0A QTY=28"
	@echo "  make fan     PORT=... ADDR=0x04 SPEED=15"
	@echo "  make light   PORT=... PCT=50"
	@echo "  make blower  PORT=... PCT=40"

install:
	uv sync --extra dev

test:
	uv run pytest -q

lint:
	uv run ruff check .

build:
	uv run python -m build

scan:
	$(PYTHON) -m gss_ctrl_pc $(PORT) scan -v

poll:
	$(PYTHON) -m gss_ctrl_pc $(PORT) poll -v --interval $(INTERVAL) --heartbeat $(HEARTBEAT)

read:
	$(PYTHON) -m gss_ctrl_pc $(PORT) read $(ADDR) $(QTY) -v

fan:
	$(PYTHON) -m gss_ctrl_pc $(PORT) fan $(ADDR) $(SPEED) -v

light:
	$(PYTHON) -m gss_ctrl_pc $(PORT) light $(PCT) -v

blower:
	$(PYTHON) -m gss_ctrl_pc $(PORT) blower $(PCT) -v
