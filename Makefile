# Configuration
#--------------

PYTHON := PYTHONPATH=llm_sdk uv run python

MAIN := src

FLAKE8_EXCLUDE := .venv,venv,env,__pycache__,.git,moulinette,llm_sdk
MYPY_EXCLUDE := (\.venv|venv|env|__pycache__|\.git|moulinette|llm_sdk)

MYPY_FLAGS := --python-version 3.13 \
			  --explicit-package-bases \
			  --warn-return-any \
              --warn-unused-ignores \
              --ignore-missing-imports \
              --disallow-untyped-defs \
              --check-untyped-defs \
              --exclude '$(MYPY_EXCLUDE)'


# Rules
#------

install:
	uv sync

run:
	$(PYTHON) -m $(MAIN)

debug:
	$(PYTHON) -m pdb -m $(MAIN)

clean:
	find . -type d -name "__pycache__" -exec rm -rf {} +
	rm -rf .mypy_cache
	rm -rf .venv

lint:
	uv run flake8 src --exclude=$(FLAKE8_EXCLUDE)
	PYTHONPATH=llm_sdk MYPYPATH=llm_sdk uv run mypy src $(MYPY_FLAGS)

# lint-strict: # Optional
# 	uv run flake8 src --exclude=$(FLAKE8_EXCLUDE)
# 	PYTHONPATH=llm_sdk MYPYPATH=llm_sdk uv run mypy src --strict --ignore-missing-imports --exclude '$(MYPY_EXCLUDE)'

.PHONY: install run debug clean lint lint-strict