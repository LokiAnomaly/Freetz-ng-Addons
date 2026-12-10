# Files-only package: init script and web page. The File Browser binary is too
# big for the box's flash and lives on USB/NAS storage (see build-binary.sh).
$(call PKG_INIT_BIN, 1.0)
$(PKG_UNPACKED)
$(PKG_CONFIGURED_NOP)

$(pkg):

$(pkg)-precompiled:

$(pkg)-clean:

$(pkg)-uninstall:

$(PKG_FINISH)
