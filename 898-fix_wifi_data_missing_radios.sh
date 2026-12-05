# Protect WLAN capability getters when WLAN data is unavailable.

WIFI_DATA="${FILESYSTEM_MOD_DIR}/usr/www/all/js3/data/wifi.data.js"

if [ ! -f "$WIFI_DATA" ]; then
    echo2 "wifi.data.js not found, skipping WLAN GUI compatibility patch"
    return 0
fi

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

echo1 "patched WLAN capability getters in wifi.data.js"
