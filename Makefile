.PHONY: all build install clean sync

TS_DIR  := ts
QM_DIR  := qm
UP_DIR  := upstream

all: build

build:
	@echo "==> Compiling translations..."
	@mkdir -p $(QM_DIR)
	@for f in $(TS_DIR)/*.ts; do \
		name=$$(basename "$$f" .ts); \
		lrelease "$$f" -qm "$(QM_DIR)/$$name.qm"; \
	done
	@echo "==> Done: $$(ls $(QM_DIR)/*.qm | wc -l) .qm files generated"
	@ls -lh $(QM_DIR)/*.qm

install:
	@if [ ! -d /opt/teamspeak3/translations ]; then \
		echo "Error: /opt/teamspeak3/translations not found. TS3 not installed?"; \
		exit 1; \
	fi
	@echo "==> Installing to /opt/teamspeak3/translations/"
	sudo cp $(QM_DIR)/*_zh.qm /opt/teamspeak3/translations/
	@echo "==> Done."

clean:
	rm -f $(QM_DIR)/*.qm
	@echo "==> Cleaned $(QM_DIR)/"

sync:
	@if [ ! -d /opt/teamspeak3/translations ]; then \
		echo "Error: /opt/teamspeak3/translations not found"; \
		exit 1; \
	fi
	cp /opt/teamspeak3/translations/*.qm $(UP_DIR)/
	@echo "==> Synced upstream .qm files from TS3 installation"
