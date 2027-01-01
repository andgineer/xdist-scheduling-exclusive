#!make
unexport CONDA_PREFIX  # if conda is installed, it will mess with the virtual env

.HELP: version ## Show the current version
version:
	@python -c "from xdist_scheduling_exclusive.__about__ import __version__; print(__version__)"

.HELP: ver-bug ## Release the current commit as the next patch version (DRY_RUN=1 only previews)
ver-bug:
	python scripts/release.py bug $(if $(DRY_RUN),--dry-run)

.HELP: ver-feature ## Release the current commit as the next minor version (DRY_RUN=1 only previews)
ver-feature:
	python scripts/release.py feature $(if $(DRY_RUN),--dry-run)

.HELP: ver-release ## Release the current commit as the next major version (DRY_RUN=1 only previews)
ver-release:
	python scripts/release.py release $(if $(DRY_RUN),--dry-run)

.HELP: reqs  ## Upgrade requirements including pre-commit
reqs:
	pre-commit autoupdate
	bash ./scripts/compile_requirements.sh
	uv pip install -r requirements.dev.txt

.HELP: help  ## Display this message
help:
	@grep -E \
		'^.HELP: .*?## .*$$' $(MAKEFILE_LIST) | \
		sort | \
		awk 'BEGIN {FS = ".HELP: |## "}; {printf "\033[36m%-19s\033[0m %s\n", $$2, $$3}'
