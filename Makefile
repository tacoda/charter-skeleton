.PHONY: help test pre-commit charter-gates charter-lint charter-hooks-test install-hooks

help: ## List targets
	@grep -E '^[a-z-]+:.*## ' $(MAKEFILE_LIST) | awk -F':.*## ' '{printf "  %-20s %s\n", $$1, $$2}'

test: ## Run the test suite (ARGS=-k name to filter)
	@python3 -m unittest discover -s tests $(ARGS)

pre-commit: charter-gates test ## The gate the git hook runs

charter-gates: ## Diff sensors: blast radius, regression test present
	@bash scripts/charter/check-diff-size.sh
	@bash scripts/charter/check-regression-test.sh

charter-lint: ## Rule frontmatter complete, CLAUDE.md references resolve
	@bash scripts/charter/charter-lint.sh

charter-hooks-test: ## Probe every Claude Code hook with fixture payloads
	@bash scripts/charter/hooks.test.sh

install-hooks: ## Install the git pre-commit hook
	@install -m 755 scripts/hooks/pre-commit .git/hooks/pre-commit && echo "installed .git/hooks/pre-commit"
