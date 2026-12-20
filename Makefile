.PHONY: build validate publish

build:
	/home/tom/.local/bin/mkdocs build --strict

validate:
	PYTHONPATH=/home/tom/github/wellmanifest/project-ssot/src python3 -m project_ssot validate ssot/project.ssot.json

publish: validate
	bash deploy/publish-plesk.sh
