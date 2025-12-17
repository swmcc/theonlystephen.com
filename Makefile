APP_NAME=theonlystephen.com

GREEN := $(shell tput -Txterm setaf 2)
RESET := $(shell tput -Txterm sgr0)

.DEFAULT_GOAL := help

# -----------------------------
# 🧩 Local Development
# -----------------------------

local.run: ## Run the Astro dev server
	@echo "$(GREEN)==> Running $(APP_NAME) dev server...$(RESET)"
	npm run dev

local.install: ## Install dependencies
	@echo "$(GREEN)==> Installing dependencies...$(RESET)"
	npm install

local.build: ## Build the site for production
	@echo "$(GREEN)==> Building $(APP_NAME)...$(RESET)"
	npm run build

local.preview: ## Preview the production build
	@echo "$(GREEN)==> Previewing production build...$(RESET)"
	npm run preview

local.check: ## Run Astro type checking
	@echo "$(GREEN)==> Running Astro check...$(RESET)"
	npm run astro check

# -----------------------------
# 🧹 Cleanup
# -----------------------------

clean: ## Clean build artifacts and caches
	@echo "$(GREEN)==> Cleaning build artifacts...$(RESET)"
	rm -rf dist node_modules/.astro .astro
	@echo "$(GREEN)==> Cleanup complete$(RESET)"

# -----------------------------
# 🚀 Production & Deployment
# -----------------------------

production.build: local.build ## Build for production

production.deploy: ## Deploy to production (push to main)
	@echo "$(GREEN)==> Deploying to production...$(RESET)"
	git push origin main

production.logs: ## Show recent GitHub Actions runs
	gh run list --limit 5

production.status: ## Show current GitHub Actions status
	gh run view

# -----------------------------
# 🧰 Meta
# -----------------------------

help: ## Show all available make targets
	@echo "$(GREEN)Available targets:$(RESET)"
	@grep -E '^[a-zA-Z0-9_.-]+:.*?## .*$$' $(MAKEFILE_LIST) \
		| sort \
		| awk 'BEGIN {FS = ":.*?## "}; {printf "  %-25s %s\n", $$1, $$2}'
