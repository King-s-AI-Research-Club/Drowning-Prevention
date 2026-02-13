SHELL := /bin/bash

VENV := .venv
PY := $(VENV)/bin/python
PIP := $(VENV)/bin/pip

.PHONY: setup venv run clean doctor

setup:
	@echo "Installing minimal system deps..."
	@brew install python@3.11 ffmpeg

doctor:
	@command -v python3 >/dev/null || (echo "Missing python3"; exit 1)
	@command -v ffmpeg >/dev/null || (echo "Missing ffmpeg"; exit 1)

venv:
	@if [ ! -d "$(VENV)" ]; then \
		echo "Creating virtual environment..."; \
		python3 -m venv $(VENV); \
	fi
	@$(PIP) install --upgrade pip
	@echo "Installing Python dependencies..."
	@$(PIP) install -r requirements.txt

run:
	@$(VENV)/bin/python main.py

clean:
	rm -rf $(VENV)