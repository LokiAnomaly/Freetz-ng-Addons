# Disable wland on boxes with physically disabled WLAN.
# Without a radio wland never reports to the AVM watchdog (handle "wland"),
# which then panics the box after ~160 s.

UNIT="${FILESYSTEM_MOD_DIR}/lib/systemd/system/wifi.service"

if [ ! -f "$UNIT" ]; then
	echo2 "wifi.service not found, skipping wland disable patch"
	return 0
fi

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

echo1 "disabled wland start in wifi.service (WLAN physically disabled)"
