$(call PKG_INIT_BIN, 1.33.1)
$(PKG)_SOURCE:=$(pkg)-v$($(PKG)_VERSION).tar.gz
$(PKG)_HASH:=20ba8695d87187787b27128ac3aab9b09aa29ca6b508c48542e0f7d50ec9322b
$(PKG)_SITE:=https://github.com/netdata/netdata/releases/download/v$($(PKG)_VERSION)
### WEBSITE:=https://www.netdata.cloud/
### CHANGES:=https://github.com/netdata/netdata/releases
### CVSREPO:=https://github.com/netdata/netdata

$(PKG)_BINARY:=$($(PKG)_DIR)/netdata
$(PKG)_TARGET_BINARY:=$($(PKG)_DEST_DIR)/usr/sbin/netdata
$(PKG)_INSTALL_DIR:=$($(PKG)_DIR)/_install

$(PKG)_DEPENDS_ON += libuv zlib e2fsprogs

$(PKG)_REBUILD_SUBOPTS += FREETZ_PACKAGE_NETDATA_FULL

$(PKG)_CONFIGURE_ENV += CFLAGS="$(TARGET_CFLAGS) -ffunction-sections -fdata-sections"
$(PKG)_CONFIGURE_ENV += LDFLAGS="-Wl,--gc-sections"

$(PKG)_CONFIGURE_OPTIONS += --localstatedir=/var
$(PKG)_CONFIGURE_OPTIONS += --libdir=/usr/lib
$(PKG)_CONFIGURE_OPTIONS += --libexecdir=/usr/lib
$(PKG)_CONFIGURE_OPTIONS += --with-zlib
$(PKG)_CONFIGURE_OPTIONS += --with-math
$(PKG)_CONFIGURE_OPTIONS += --without-libcap
$(PKG)_FEATURES_DISABLED := \
    x86-sse lto ebpf https dbengine compression ml cloud unit-tests \
    plugin-nfacct plugin-freeipmi plugin-cups plugin-xenstat \
    backend-prometheus-remote-write
$(PKG)_CONFIGURE_OPTIONS += $(foreach feature,$($(PKG)_FEATURES_DISABLED),--disable-$(feature))


$(PKG_SOURCE_DOWNLOAD)
$(PKG_UNPACKED)
$(PKG_CONFIGURED_CONFIGURE)

$($(PKG)_BINARY): $($(PKG)_DIR)/.configured
	$(SUBMAKE) -C $(NETDATA_DIR)

# default: binary, apps plugin and a trimmed dashboard
# full:    everything "make install" puts into usr/lib/netdata and usr/share/netdata
$($(PKG)_TARGET_BINARY): $($(PKG)_BINARY)
	$(SUBMAKE1) -C $(NETDATA_DIR) install \
		DESTDIR="$(FREETZ_BASE_DIR)/$(NETDATA_INSTALL_DIR)"
	$(RM) -r $(NETDATA_DEST_DIR)/usr/lib/netdata $(NETDATA_DEST_DIR)/usr/share/netdata
	mkdir -p $(NETDATA_DEST_DIR)/usr/sbin $(NETDATA_DEST_DIR)/usr/lib $(NETDATA_DEST_DIR)/usr/share
ifeq ($(strip $(FREETZ_PACKAGE_NETDATA_FULL)),y)
	cp -a $(NETDATA_INSTALL_DIR)/usr/lib/netdata $(NETDATA_DEST_DIR)/usr/lib/
	cp -a $(NETDATA_INSTALL_DIR)/usr/share/netdata $(NETDATA_DEST_DIR)/usr/share/
	cd $(NETDATA_DEST_DIR)/usr/lib/netdata/plugins.d && \
		for f in apps.plugin perf.plugin slabinfo.plugin cgroup-network; do \
			[ ! -f $$f ] || $(TARGET_STRIP) $$f; \
		done
else
	mkdir -p \
		$(NETDATA_DEST_DIR)/usr/lib/netdata/plugins.d \
		$(NETDATA_DEST_DIR)/usr/lib/netdata/conf.d \
		$(NETDATA_DEST_DIR)/usr/share/netdata
	cp $(NETDATA_INSTALL_DIR)/usr/lib/netdata/plugins.d/apps.plugin $(NETDATA_DEST_DIR)/usr/lib/netdata/plugins.d/
	cp $(NETDATA_INSTALL_DIR)/usr/lib/netdata/conf.d/apps_groups.conf $(NETDATA_DEST_DIR)/usr/lib/netdata/conf.d/
	cp -a $(NETDATA_INSTALL_DIR)/usr/share/netdata/web $(NETDATA_DEST_DIR)/usr/share/netdata/
	cd $(NETDATA_DEST_DIR)/usr/share/netdata/web && \
		$(RM) -r old demo*html fonts/*.svg fonts/*.ttf fonts/*.woff \
		images/*.png images/*.gif images/*.ico static/css/*.map static/js/*.map
	$(TARGET_STRIP) $(NETDATA_DEST_DIR)/usr/lib/netdata/plugins.d/apps.plugin
endif
	$(INSTALL_BINARY_STRIP)

$(pkg):

$(pkg)-precompiled: $($(PKG)_TARGET_BINARY)


$(pkg)-clean:
	-$(SUBMAKE) -C $(NETDATA_DIR) clean
	$(RM) -r $(NETDATA_INSTALL_DIR)

$(pkg)-uninstall:
	$(RM) -r \
		$(NETDATA_TARGET_BINARY) \
		$(NETDATA_DEST_DIR)/usr/lib/netdata \
		$(NETDATA_DEST_DIR)/usr/share/netdata

$(PKG_FINISH)
