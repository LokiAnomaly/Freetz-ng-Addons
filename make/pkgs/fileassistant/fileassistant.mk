# Files-only package: a few shell CGIs, nothing to download or compile.
$(call PKG_INIT_BIN, 1.0)
$(PKG_UNPACKED)
$(PKG_CONFIGURED_NOP)

$(pkg):

$(pkg)-precompiled:

$(pkg)-clean:

$(pkg)-uninstall:

$(PKG_FINISH)
