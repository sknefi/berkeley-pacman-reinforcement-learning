LOCAL_PYTHON := $(wildcard .venv-runtime/python/bin/python3)
PYTHON ?= $(if $(LOCAL_PYTHON),$(LOCAL_PYTHON),python3)
VENV ?= $(if $(filter .venv-runtime/%,$(PYTHON)),.venv-tk,.venv)
VENV_PYTHON := $(VENV)/bin/python
VENV_READY := $(VENV)/.requirements-installed
PACMAN_DEMO_ARGS := -l smallGrid -p GreedyAgent -f -n 1

.DEFAULT_GOAL := pacman

.PHONY: setup pacman check-tk gui gui-demo gridworld q1 q2 q3 q4 q5 q6 q7 q8 q9 test

setup: $(VENV_READY)

$(VENV_PYTHON):
	$(PYTHON) -m venv "$(VENV)"

$(VENV_READY): requirements.txt $(VENV_PYTHON)
	"$(VENV_PYTHON)" -m pip --disable-pip-version-check install -r "$<"
	touch "$@"

pacman: setup
	"$(VENV_PYTHON)" -B pacman.py -t $(PACMAN_DEMO_ARGS)

check-tk: setup
	@"$(VENV_PYTHON)" -B -c 'import tkinter' >/dev/null 2>&1 || { \
		printf '%s\n' 'Grafické okno potrebuje Python s podporou Tkinter.'; exit 1; \
	}

gui: check-tk
	"$(VENV_PYTHON)" -B pacman.py

gui-demo: check-tk
	"$(VENV_PYTHON)" -B pacman.py $(PACMAN_DEMO_ARGS)

gridworld: setup
	"$(VENV_PYTHON)" -B gridworld.py -g BookGrid -a random -t -q -k 1

q1 q2 q3 q4 q5 q6 q7 q8 q9: setup
	"$(VENV_PYTHON)" -B autograder.py -q $@ --no-graphics

test: setup
	"$(VENV_PYTHON)" -B autograder.py --no-graphics
