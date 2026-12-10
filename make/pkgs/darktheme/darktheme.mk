# Files-only package: nothing to download or compile, the payload is everything
# under files/root. If your tree's package scaffolding differs, copy the target
# block from another files-only package, e.g. make/pkgs/syslogd-cgi/syslogd-cgi.mk
$(call PKG_INIT_BIN, 1.0)
$(PKG_UNPACKED)
$(PKG_CONFIGURED_NOP)

$(pkg):

$(pkg)-precompiled:

$(pkg)-clean:

$(pkg)-uninstall:

$(PKG_FINISH)
