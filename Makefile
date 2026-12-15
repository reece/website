# Makefile for reecehart.com (Nuxt site)

.DELETE_ON_ERROR:
.PHONY: FORCE
.PRECIOUS:
.SUFFIXES:

SHELL := /bin/zsh
.SHELLFLAGS := -e -u -o pipefail -o nullglob -c

.DEFAULT_GOAL := help
default: help

define INFO_MESSAGE
	@echo "⏩\033[1;38;5;208m$(1)\033[0m"
endef

############################################################################
#= BASIC USAGE

.PHONY: help
help: ## Display help message
	@./sbin/makefile-extract-documentation ${MAKEFILE_LIST}

############################################################################
#= SETUP

.PHONY: devready
devready: ## Prepare local dev env: install dependencies
	$(call INFO_MESSAGE, "Prepare local dev env")
	pnpm install

.PHONY: upgrade-deps
upgrade-deps: ## Upgrade installed dependencies
	$(call INFO_MESSAGE, "Upgrading dependencies")
	pnpm update

############################################################################
#= SITE

.PHONY: serve
serve: ## Serve the site with hot reload (port 3100)
	$(call INFO_MESSAGE, "Serve site for local development")
	pnpm dev

.PHONY: build
build: ## Build production output
	$(call INFO_MESSAGE, "Build production output")
	pnpm build

.PHONY: generate
generate: ## Generate static site into .output/public
	$(call INFO_MESSAGE, "Generate static site")
	pnpm generate

.PHONY: preview
preview: ## Preview the production build
	$(call INFO_MESSAGE, "Preview production build")
	pnpm preview

############################################################################
#= TESTING

.PHONY: test
test: ## Run tests
	$(call INFO_MESSAGE, "Run tests")
	pnpm test

.PHONY: test-watch
test-watch: ## Run tests in watch mode
	$(call INFO_MESSAGE, "Run tests in watch mode")
	pnpm test:watch

############################################################################
#= CLEANUP

.PHONY: clean
clean: ## Remove build output
	$(call INFO_MESSAGE, "Remove build output")
	rm -rf .output dist

.PHONY: cleaner
cleaner: clean ## Remove files and directories that are easily rebuilt
	$(call INFO_MESSAGE, "Remove files and directories that are easily rebuilt")
	rm -rf .nuxt .data node_modules/.cache

.PHONY: cleanest
cleanest: cleaner ## Remove files and directories that can be rebuilt
	$(call INFO_MESSAGE, "Remove files and directories that can be rebuilt")
	rm -rf node_modules
