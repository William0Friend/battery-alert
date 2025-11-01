PREFIX=$(HOME)/.local
BIN_DIR=$(PREFIX)/bin
SYSTEMD_USER_DIR=$(HOME)/.config/systemd/user

install:
	mkdir -p $(BIN_DIR) $(SYSTEMD_USER_DIR)
	cp battery-alert.sh $(BIN_DIR)/
	chmod +x $(BIN_DIR)/battery-alert.sh
	cp battery-alert.service battery-alert.timer $(SYSTEMD_USER_DIR)/
	systemctl --user daemon-reload
	systemctl --user enable --now battery-alert.timer
	@echo "✅ Installed! Low-battery alerts active (5–1%)."

uninstall:
	systemctl --user disable --now battery-alert.timer || true
	rm -f $(BIN_DIR)/battery-alert.sh
	rm -f $(SYSTEMD_USER_DIR)/battery-alert.service $(SYSTEMD_USER_DIR)/battery-alert.timer
	systemctl --user daemon-reload
	@echo "🧹 Uninstalled battery alert."
