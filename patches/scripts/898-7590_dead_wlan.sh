# Sourced by fwmod (bash) from patches/scripts/ - do not run directly.
#
# Dead WLAN on the 7590: on some boxes the WLAN hardware dies physically.
# Once it does, two things break, and both halves below are needed:
#
#   1. The JS3 GUI calls WLAN capability getters in wifi.data.js that
#      assume radio data exists. With no radio they throw. The getters
#      below get a null-check (former 898): they return false instead
#      of crashing.
#
#   2. wland never reports to the AVM watchdog (handle "wland"), which
#      then panics the box after ~160 s. wifi.service is therefore
#      replaced by a sleep loop (former 899). This breaks WLAN ON
#      PURPOSE - it is only correct when the radio is already dead.
#
# GUARD - both conditions must hold, otherwise this script returns
# immediately and nothing is touched:
#
#   a) explicit opt-in in .config (no menuconfig entry yet):
#          FREETZ_PATCH_7590_DEAD_WLAN=y
#      There is deliberately no default: a healthy 7590 must never
#      get its wland replaced by accident.
#   b) the box really is a 7590 (W5 or W6). A stray opt-in line in a
#      .config for another model must not disable its WLAN.
#
# Each section skips itself if its target file is absent (other
# firmware layouts), validates all replacements before modifying
# anything, and verifies the result afterwards. Unexpected contents
# abort the build (exit 1) instead of shipping a half-patched image.

[ "$FREETZ_PATCH_7590_DEAD_WLAN" == "y" ] || return 0
{ [ "$FREETZ_TYPE_7590_W5" == "y" ] || [ "$FREETZ_TYPE_7590_W6" == "y" ]; } || return 0

# ---------------------------------------------------------------------------
# 1) WLAN capability getters in wifi.data.js (former 898)
# ---------------------------------------------------------------------------

WIFI_DATA="${FILESYSTEM_MOD_DIR}/usr/www/all/js3/data/wifi.data.js"

if [ -f "$WIFI_DATA" ]; then
    wifi_old=(
        "return X[0x0][Rn(0x11a)]==='1';"
        "return X[0x0][RM(0x99)]==='1';"
        "return X[0x0][pj(0x111)]==='1';"
        "return X[0x0][pP(0xed)]==='1';"
    )

    wifi_new=(
        "return !!(X&&X[0x0]&&X[0x0][Rn(0x11a)]==='1');"
        "return !!(X&&X[0x0]&&X[0x0][RM(0x99)]==='1');"
        "return !!(X&&X[0x0]&&X[0x0][pj(0x111)]==='1');"
        "return !!(X&&X[0x0]&&X[0x0][pP(0xed)]==='1');"
    )

    # Validate all four replacements before modifying anything.
    for n in 0 1 2 3; do
        old="${wifi_old[$n]}"
        new="${wifi_new[$n]}"

        old_count=$(grep -F -o -- "$old" "$WIFI_DATA" | wc -l)
        new_count=$(grep -F -o -- "$new" "$WIFI_DATA" | wc -l)

        if [ "$old_count" -eq 1 ] && [ "$new_count" -eq 0 ]; then
            continue
        elif [ "$old_count" -eq 0 ] && [ "$new_count" -eq 1 ]; then
            continue
        else
            echo2 "unexpected wifi.data.js contents at getter index $n"
            exit 1
        fi
    done

    # Apply only replacements that have not already been applied.
    for n in 0 1 2 3; do
        old="${wifi_old[$n]}"
        new="${wifi_new[$n]}"

        if grep -Fq -- "$old" "$WIFI_DATA"; then
            OLD="$old" NEW="$new" perl -0pi \
                -e 's/\Q$ENV{OLD}\E/$ENV{NEW}/g' "$WIFI_DATA" \
                || exit 1
        fi
    done

    # Verify final state.
    for n in 0 1 2 3; do
        old_count=$(grep -F -o -- "${wifi_old[$n]}" "$WIFI_DATA" | wc -l)
        new_count=$(grep -F -o -- "${wifi_new[$n]}" "$WIFI_DATA" | wc -l)

        if [ "$old_count" -ne 0 ] || [ "$new_count" -ne 1 ]; then
            echo2 "wifi.data.js patch verification failed at getter index $n"
            exit 1
        fi
    done

    echo1 "patched WLAN capability getters in wifi.data.js (dead WLAN, 7590)"
else
    echo2 "wifi.data.js not found, skipping WLAN GUI compatibility patch"
fi

# ---------------------------------------------------------------------------
# 2) wifi.service: replace wland with a sleep loop (former 899)
# ---------------------------------------------------------------------------

UNIT="${FILESYSTEM_MOD_DIR}/lib/systemd/system/wifi.service"

if [ -f "$UNIT" ]; then
    unit_old=(
        "ExecStart=/usr/bin/wland"
        "ExecReload=/bin/kill -HUP \$MAINPID"
    )

    unit_new=(
        "ExecStart=/bin/sh -c 'while :; do sleep 3600; done'"
        "ExecReload=/bin/true"
    )

    # Validate all replacements before modifying anything.
    for n in 0 1; do
        old="${unit_old[$n]}"
        new="${unit_new[$n]}"
        old_count=$(grep -F -o -- "$old" "$UNIT" | wc -l)
        new_count=$(grep -F -o -- "$new" "$UNIT" | wc -l)
        if [ "$old_count" -eq 1 ] && [ "$new_count" -eq 0 ]; then
            continue
        elif [ "$old_count" -eq 0 ] && [ "$new_count" -eq 1 ]; then
            continue
        else
            echo2 "unexpected wifi.service contents at line index $n"
            exit 1
        fi
    done

    # Apply only replacements that have not already been applied.
    for n in 0 1; do
        old="${unit_old[$n]}"
        new="${unit_new[$n]}"
        if grep -Fq -- "$old" "$UNIT"; then
            OLD="$old" NEW="$new" perl -0pi \
                -e 's/\Q$ENV{OLD}\E/$ENV{NEW}/g' "$UNIT" \
                || exit 1
        fi
    done

    # Verify final state.
    for n in 0 1; do
        old_count=$(grep -F -o -- "${unit_old[$n]}" "$UNIT" | wc -l)
        new_count=$(grep -F -o -- "${unit_new[$n]}" "$UNIT" | wc -l)
        if [ "$old_count" -ne 0 ] || [ "$new_count" -ne 1 ]; then
            echo2 "wifi.service patch verification failed at line index $n"
            exit 1
        fi
    done

    echo1 "disabled wland start in wifi.service (dead WLAN, 7590)"
else
    echo2 "wifi.service not found, skipping wland disable patch"
fi
