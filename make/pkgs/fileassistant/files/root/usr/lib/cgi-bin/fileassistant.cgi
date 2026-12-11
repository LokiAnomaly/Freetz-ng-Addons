#!/bin/sh

. /usr/lib/libmodcgi.sh

sec_begin "File assistant"
cgi_print_textline_p "root" "$FILEASSISTANT_ROOT" 50/255 "$(lang de:"Ordner" en:"Folder"): "
cat << HTML
<p><a href="/cgi-bin/fileassistant/index.cgi">$(lang de:"Dateimanager &ouml;ffnen" en:"Open file manager")</a></p>
HTML
sec_end
