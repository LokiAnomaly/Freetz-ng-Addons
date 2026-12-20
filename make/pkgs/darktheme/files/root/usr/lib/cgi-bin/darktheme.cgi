#!/bin/sh

. /usr/lib/libmodcgi.sh

# Language handling is done here on purpose instead of relying on Freetz's
# build-time language substitution, so the page does not depend on that step having run
# for this package. Order: Freetz build language, AVM bootloader language,
# browser Accept-Language, then English.
dt_lang() {
    _l=$(sed -n "s/^export FREETZ_TYPE_LANGUAGE=//p" /etc/options.cfg 2>/dev/null | head -n 1 | tr -d "'\"" | cut -c1-2)
    [ -n "$_l" ] || _l=$(sed -n 's/^language[ 	][ 	]*//p' /proc/sys/urlader/environment 2>/dev/null | head -n 1 | cut -c1-2)
    [ -n "$_l" ] || _l=$(printf '%s' "$HTTP_ACCEPT_LANGUAGE" | cut -c1-2)
    printf '%s' "${_l:-en}"
}
DT_LANG=$(dt_lang)
# T "deutscher Text" "English text"
T() { case "$DT_LANG" in de) printf '%s' "$1" ;; *) printf '%s' "$2" ;; esac; }

check "$DARKTHEME_ENABLED" yes:auto "*":man

sec_begin "$(T 'Starttyp' 'Start type')"

cat << EOF
<p>
<input id="e1" type="radio" name="enabled" value="yes"$auto_chk><label for="e1">$(T 'Automatisch' 'Automatic')</label>
<input id="e2" type="radio" name="enabled" value="no"$man_chk><label for="e2">$(T 'Manuell' 'Manual')</label>
</p>
EOF

sec_end

sec_begin "$(T 'Dark theme' 'Dark theme')"

cat << EOF
<table border="0">
<tr>
	<td>$(T 'CSS-Verzeichnis' 'CSS directory'):</td>
	<td><input type="text" name="src" size="50" maxlength="255" value="$(html "$DARKTHEME_SRC")"></td>
</tr>
</table>
<p style="font-size:smaller">
$(T 'Standard ist /usr/share/darktheme (im Image). Ein Verzeichnis auf USB/NAS erlaubt Anpassungen ohne neues Image; es braucht dieselben Dateien. Nach &Auml;nderungen im Browser Strg+F5 dr&uuml;cken.' 'Default is /usr/share/darktheme (inside the image). A directory on USB/NAS allows CSS tweaks without a new image; it needs the same files. Press Ctrl+F5 in the browser after changes.')
</p>
<pre style="font-size:smaller">$(html "$(DT_SRC="$DARKTHEME_SRC" sh /usr/share/darktheme/darktheme-apply status 2>&1)")</pre>
EOF

sec_end
