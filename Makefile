.DEFAULT_GOAL := help


CURRENT_USER ?= $(shell id --user --name)
CURRENT_GROUP ?= $(shell id --group --name)
TARGET_DIR ?= .

DOCKER_ODOO_SERVICE ?= web
DOCKER_ODOO_ADDONS_DIR ?= /mnt/extra-addons


# ------------------------------------------------------------------------------
# ODOO.CONF
# ------------------------------------------------------------------------------


# Archivo de configuración por defecto
ODOO_CONF_FILE ?= config/odoo.conf

# Verificar si existe el archivo de configuración
ifeq ($(wildcard $(ODOO_CONF_FILE)),)
    $(error Archivo de configuración $(ODOO_CONF_FILE) no encontrado)
endif

# Función para leer variables del archivo conf
define function-read_conf
$(shell grep -E '^$(1) *=' $(ODOO_CONF_FILE) | cut -d'=' -f2- | sed 's/^[[:space:]]*//;s/[[:space:]]*$$//')
endef

# Leer la variable db_name del archivo conf
DB_NAME ?= $(call function-read_conf,db_name)

# Validar que db_name no esté vacía
ifeq ($(DB_NAME),)
    $(error La variable db_name no está definida en $(ODOO_CONF_FILE))
endif



# ------------------------------------------------------------------------------
# UX
# ------------------------------------------------------------------------------
_RESET  := \033[0m
_BOLD   := \033[1m
_GREEN  := \033[32m
_YELLOW := \033[33m
_CYAN   := \033[36m
_RED    := \033[31m


function-require-vars = $(foreach var,$1,$(if $($(var)),,$(error Falta variable $(var) )))




# ============================================================
#  HELP
# ============================================================

.PHONY: help
help:  ## Show this help
	@$(info -------------------------------- make $@ --------------------------------)
	@echo ""
	@echo "$(_BOLD)Usage:$(_RESET) make $(_CYAN)<target>$(_RESET)"
	@echo ""
	@grep -E '^[a-zA-Z_-]+:.*##' $(MAKEFILE_LIST) \
		| awk 'BEGIN {FS = ":.*##"}; {printf "  $(_CYAN)%-18s$(_RESET) %s\n", $$1, $$2}'
	@echo ""


# ============================================================
#  env
# ============================================================

.PHONY: setup
setup:  ## Setup
	@$(info -------------------------------- make $@ --------------------------------)
	touch .env
	touch odoo_pg_pass


# ============================================================
#  env
# ============================================================

.PHONY: up
up:  ## docker compose up -d
	@$(info -------------------------------- make $@ --------------------------------)
	docker compose up -d

.PHONY: down
down:  ## docker compose down
	@$(info -------------------------------- make $@ --------------------------------)
	docker compose down

.PHONY: down-v
down-v:  ## docker compose down --volumes
	@$(info -------------------------------- make $@ --------------------------------)
	docker compose down --volumes



.PHONY: logs
logs:  ## docker compose logs -f
	@$(info -------------------------------- make $@ --------------------------------)
	docker compose logs -f


.PHONY: ps
ps:  ## docker ps
	@$(info -------------------------------- make $@ --------------------------------)
	docker ps


# ============================================================
#  odoo
# ============================================================


.PHONY: shell
shell:  ## docker compose exec $(DOCKER_ODOO_SERVICE) /bin/bash
	@$(info -------------------------------- make $@ --------------------------------)
	docker compose exec $(DOCKER_ODOO_SERVICE) /bin/bash



.PHONY: install
install:  ## docker compose exec $(DOCKER_ODOO_SERVICE) /entrypoint.sh odoo -i $(MODULO) -d $(DB_NAME) --stop-after-init
	@$(info -------------------------------- make $@ --------------------------------)
	$(call function-require-vars, MODULO)
	docker compose exec $(DOCKER_ODOO_SERVICE) /entrypoint.sh odoo -i $(MODULO) -d $(DB_NAME) --stop-after-init



.PHONY: update
update:  ## docker compose exec $(DOCKER_ODOO_SERVICE) /entrypoint.sh odoo -u $(MODULO) -d $(DB_NAME) --stop-after-init
	@$(info -------------------------------- make $@ --------------------------------)
	$(call function-require-vars, MODULO)
	docker compose exec $(DOCKER_ODOO_SERVICE) /entrypoint.sh odoo -u $(MODULO) -d $(DB_NAME) --stop-after-init


.PHONY: scaffold
scaffold:  ## docker compose exec $(DOCKER_ODOO_SERVICE) /entrypoint.sh odoo scaffold $(MODULO) $(DOCKER_ODOO_ADDONS_DIR)
	@$(info -------------------------------- make $@ --------------------------------)
	$(call function-require-vars, MODULO)
	docker compose exec $(DOCKER_ODOO_SERVICE) /entrypoint.sh odoo scaffold $(MODULO) $(DOCKER_ODOO_ADDONS_DIR)



# ============================================================
#  git
# ============================================================


.PHONY: git-submodule-add
git-submodule-add:  ## git submodule add -b $(BRANCH) $(URL) $(DIR)
	@$(info -------------------------------- make $@ --------------------------------)
	$(call function-require-vars, URL DIR BRANCH)
	git submodule add -b $(BRANCH) $(URL) $(DIR)



.PHONY: git-submodule-update
git-submodule-update:  ## git submodule update --init --recursive
	@$(info -------------------------------- make $@ --------------------------------)
	git submodule update --init --recursive




# ============================================================
#  util
# ============================================================


.PHONY: chown
chown:  ## sudo chown -R $(CURRENT_USER):$(CURRENT_GROUP) $(TARGET_DIR)
	@$(info -------------------------------- make $@ --------------------------------)
	sudo chown -R $(CURRENT_USER):$(CURRENT_GROUP) $(TARGET_DIR)




