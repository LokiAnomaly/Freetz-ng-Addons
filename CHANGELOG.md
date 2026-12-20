# Changelog

## Unreleased — dark theme runtime-only, dead-WLAN merge

- Removed build-time patch scripts `896` and `897`: superseded by the
  darktheme package / `darktheme-apply` runtime installer. The bundled
  `896-…` file remains only as a CSS data carrier for `darktheme-apply`.
- Merged `898` and `899` into `patches/scripts/898-7590_dead_wlan.sh`
  (dead WLAN on the 7590). The combined script is double-guarded:
  explicit `FREETZ_PATCH_7590_DEAD_WLAN=y` **and** a 7590 type
  (`FREETZ_TYPE_7590_W5` / `_W6`). It breaks WLAN on purpose and must
  only be enabled on a 7590 whose WLAN hardware has died.
- Removed the duplicate-source check and its CI workflow: with the
  build-time copies gone there is no duplication left to check.
  Replaced by a plain `bash -n` syntax check.

## Unreleased — GitHub-ready audit pass

- Moved the root-level patch scripts to `patches/scripts/` (the only
  place `fwmod` sources them from). Root-level copies did nothing.
  (Superseded by the entries above: 896/897 removed, 898/899 merged.)
- `darktheme-apply`: verify the extracted JS3 block, refuse unsafe
  `DT_WORK` values, fixed stale `897-dark_theme_live.sh` references.
- `rc.netdata`: `listen_address` now handles both `inet addr:` and `inet`.
- `darktheme.cgi`: status probe now honours `DARKTHEME_SRC`.
- Added `README.md`, `.gitignore`, `.gitattributes`, CI workflow.
