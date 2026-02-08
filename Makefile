VIRTUAL_ENV := .venv
RUN := . $(VIRTUAL_ENV)/bin/activate ;


clean:
	rm -rf $(VIRTUAL_ENV) .cache


install: venv
	$(RUN) pip install -r requirements.txt


venv:
	python -m venv $(VIRTUAL_ENV) --prompt "mmlu"


run: install
	$(RUN) python mmlu_score_trend_analysis.py
