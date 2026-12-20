# Freetz-ng Addons

Community addons for [Freetz-ng](https://github.com/Freetz-NG/freetz-ng) —
three packages plus one build-time firmware patch script.

> **This is an overlay repo, not a standalone firmware.** Clone it next to a
> freetz-ng checkout and copy the directories over (see [Install](#install)).
> Nothing here builds on its own.

## Contents

| Path | What it is |
|---|---|
| `make/pkgs/darktheme/` | Fluent-2 dark theme for the AVM web UI (FRITZ!OS 7.x classic + 8.x JS3), applied at boot via bind-mounts, toggleable from the Freetz web UI. |
| `make/pkgs/fileassistant/` | Small web file manager (`/usr/mww/cgi-bin/fileassistant/`), shell-only, CSRF-protected, confined to a configurable root folder. |
| `make/pkgs/netdata/` | Netdata 1.33.1 (old, OpenWrt-era release) with two CVE backports. Dashboard has **no login** — LAN only, do not port-forward. |
| `patches/scripts/898-7590_dead_wlan.sh` | Build-time: **opt-in, 7590 only** — dead-WLAN workaround: null-checks the `wifi.data.js` getters and replaces `wland` with a sleep loop. See warning below. |

## Install

```sh
# from your freetz-ng checkout root:
cp -r /path/to/Freetz-ng-Addons/make/pkgs/darktheme    make/pkgs/
cp -r /path/to/Freetz-ng-Addons/make/pkgs/fileassistant make/pkgs/
cp -r /path/to/Freetz-ng-Addons/make/pkgs/netdata      make/pkgs/
cp    /path/to/Freetz-ng-Addons/patches/scripts/*.sh   patches/scripts/
```

Then `make menuconfig` and enable the packages you want. The patch scripts
are `source`d by `fwmod` in filename order during STEP 2 (modify) — they are
**not** executed directly and need no execute bit.

### ⚠️ 898 — dead WLAN on the 7590, read before copying

On some 7590s the WLAN hardware dies physically. Once it does, `wland`
never reports to the AVM watchdog and the box panics / boot-loops after
~160 s, and the JS3 GUI crashes on WLAN capability getters that assume
radio data exists. `898-7590_dead_wlan.sh` fixes both: it null-checks the
getters in `wifi.data.js` and replaces `wland` with a sleep loop.

**It breaks WLAN on purpose** — only correct when the radio is already
dead. It is double-guarded and does nothing unless *both* hold:

```
FREETZ_PATCH_7590_DEAD_WLAN=y   # explicit opt-in, no menuconfig entry yet
```

plus a 7590 hardware type (`FREETZ_TYPE_7590_W5` or `_W6`). A stray opt-in
line in a `.config` for another model, or a healthy 7590 without the line,
leaves everything untouched. If in doubt, don't copy `898`.

### Dark theme: runtime only

There are no build-time dark-theme patches any more. The `darktheme`
package applies the theme at boot via `darktheme-apply` (bind-mounts,
`rc.darktheme`), toggleable from the Freetz web UI without rebuilding
or reflashing. The bundled `896-…` file is only a CSS data carrier for
`darktheme-apply` to extract the JS3 block from.

## Testing status

Audited against upstream Freetz-ng `master` (package/CGI/`modlibrc`/`fwmod`
conventions) on 2026-12-20. **Not yet built end-to-end** — no freetz-ng
build was run for this repo, and the netdata configure flags / patch
application against Netdata 1.33.1 still need a real build.

## License

`LICENSE` (GPL-3.0) as shipped. Note: upstream freetz-ng itself is GPL-2.0
and the Netdata patches are backports from upstream Netdata / Yocto.
Do not assume the whole repo is under one license until that is resolved.
