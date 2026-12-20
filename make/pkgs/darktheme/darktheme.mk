# Files-only package: nothing to download or compile, the payload is
# everything under files/root. PKG_CONFIGURED_NOP marks "no configure step".
# See upstream make/pkgs/mod/mod.mk for a minimal files-only example.
$(call PKG_INIT_BIN, 1.0)
$(PKG_UNPACKED)
$(PKG_CONFIGURED_NOP)

$(pkg):

$(pkg)-precompiled:

$(pkg)-clean:

$(pkg)-uninstall:

$(PKG_FINISH)
