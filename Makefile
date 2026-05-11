# Loom Makefile

.PHONY: help demo demo-gif

help: ## List targets and short descriptions.
	@awk 'BEGIN {FS = ":.*?## "} /^[a-zA-Z_-]+:.*?## / { \
	  printf "  \033[1m%-18s\033[0m %s\n", $$1, $$2 \
	}' Makefile

demo: ## Print instructions for recording assets/demo.cast.
	@echo 'Run: asciinema rec --overwrite -c "bash scripts/demo.sh" assets/demo.cast'
	@echo 'Then: make demo-gif  (renders assets/demo.gif for inline README playback).'

demo-gif: ## Convert assets/demo.cast to assets/demo.gif (requires `agg`).
	@command -v agg >/dev/null 2>&1 || { \
	  echo "agg not found; install with: brew install agg"; \
	  exit 1; \
	}
	agg assets/demo.cast assets/demo.gif
	@echo "Wrote assets/demo.gif"
