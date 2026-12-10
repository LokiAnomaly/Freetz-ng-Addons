#!/bin/sh

. /usr/lib/libmodcgi.sh

sec_begin "$(lang de:"Starttyp" en:"Start type")"
cgi_print_radiogroup_service_starttype "enabled" "$FILEBROWSER_ENABLED" "" "" 0
sec_end

sec_begin "File Browser"
cgi_print_textline_p "bin"     "$FILEBROWSER_BIN"     50/255 "$(lang de:"Programmdatei" en:"Program file"): "
cgi_print_textline_p "db"      "$FILEBROWSER_DB"      50/255 "$(lang de:"Datenbank" en:"Database"): "
cgi_print_textline_p "root"    "$FILEBROWSER_ROOT"    50/255 "$(lang de:"Freigegebener Ordner" en:"Folder to manage"): "
cgi_print_textline_p "address" "$FILEBROWSER_ADDRESS" 20/45  "$(lang de:"Adresse (leer = LAN-IP)" en:"Listen address (empty = LAN IP)"): "
cgi_print_textline_p "port"    "$FILEBROWSER_PORT"    6/5    "Port: "
cat << HTML
<p style="font-size:smaller">$(lang de:"File Browser wird nicht mehr gepflegt (archiviert 09/2026). Nicht aus dem Internet erreichbar machen." en:"File Browser is no longer maintained (archived 09/2026). Do not expose it to the internet.")</p>
HTML
sec_end

sec_begin "$(lang de:"Protokoll" en:"Log")"
cat << HTML
<p style="font-size:smaller">$(lang de:"Beim ersten Start steht hier das Passwort f&uuml;r den Benutzer admin. Bitte sofort &auml;ndern." en:"On the first start the password for user admin appears here. Change it right away.")</p>
<pre style="font-size:smaller">$(html "$( { grep 'randomly generated password' /var/log/filebrowser.log; tail -n 15 /var/log/filebrowser.log; } 2>/dev/null )")</pre>
HTML
sec_end
