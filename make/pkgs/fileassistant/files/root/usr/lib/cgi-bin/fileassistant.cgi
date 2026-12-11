#!/bin/sh

. /usr/lib/libmodcgi.sh

sec_begin "File assistant"
cgi_print_textline_p "root" "$FILEASSISTANT_ROOT" 50/255 "Folder: "
cat << HTML
<p><a href="/cgi-bin/fileassistant/index.cgi">Open file manager</a></p>
HTML
sec_end
