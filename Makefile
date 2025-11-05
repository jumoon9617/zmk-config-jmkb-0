CONFIG_DIR = config

SRCS_LEFT = $(shell find $(CONFIG_DIR) -type f ! -name "*_right*")
SRCS_RIGHT = $(shell find $(CONFIG_DIR) -type f ! -name "*_left*")

TARGET_LEFT = ../zmk/app/build/left/zephyr/zmk.uf2
TARGET_RIGHT = ../zmk/app/build/right/zephyr/zmk.uf2

.PHONY: build build-reset clean

build: $(TARGET_LEFT) $(TARGET_RIGHT)

build-reset:
	docker exec -w /workspaces/zmk/app -it $(container_name) west build -d build/reset -b seeeduino_xiao_ble -- -DSHIELD=settings_reset
	docker exec -w /workspaces/zmk/app -it $(container_name) cp build/reset/zephyr/zmk.uf2 build/settings_reset.uf2

$(TARGET_LEFT): $(SRCS_LEFT)
	docker exec -w /workspaces/zmk/app -it $(container_name) west build -d build/left -b seeeduino_xiao_ble -S studio-rpc-usb-uart -- -DSHIELD=jmkb_left -DZMK_CONFIG="/workspaces/zmk-config/config" -DCONFIG_ZMK_STUDIO=y -DCONFIG_ZMK_STUDIO_LOCKING=n
	docker exec -w /workspaces/zmk/app -it $(container_name) cp build/left/zephyr/zmk.uf2 build/jmkb_left.uf2

$(TARGET_RIGHT): $(SRCS_RIGHT)
	docker exec -w /workspaces/zmk/app -it $(container_name) west build -d build/right -b seeeduino_xiao_ble -- -DSHIELD=jmkb_right -DZMK_CONFIG="/workspaces/zmk-config/config"
	docker exec -w /workspaces/zmk/app -it $(container_name) cp build/right/zephyr/zmk.uf2 build/jmkb_right.uf2

clean:
	docker exec -it $(container_name) rm -rf /workspaces/zmk/app/build
	