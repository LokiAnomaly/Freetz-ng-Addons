#!/bin/sh
# All paths from the browser are relative to FILEASSISTANT_ROOT and must stay in it.

. /usr/lib/libmodcgi.sh
[ -r /mod/etc/conf/fileassistant.cfg ] && . /mod/etc/conf/fileassistant.cfg

reply() {   # status, text
    printf 'Status: %s\r\nContent-Type: text/plain; charset=UTF-8\r\nCache-Control: no-store\r\nX-Fileassistant: 1\r\n\r\n%s\n' "$1" "$2"
}
die() { reply "$1" "$2"; exit 0; }
ok()  { reply '200 OK' 'ok'; exit 0; }

BASE=$(readlink -f "${FILEASSISTANT_ROOT:-/var/media/ftp}")
[ -d "$BASE" ] || die '404 Not Found' 'The configured folder does not exist.'
# outside the storage folder this is root access to the system
case "$BASE/" in
    /var/media/ftp/*) ;;
    *) [ "$sec_level" -eq 0 ] || die '403 Forbidden' 'Folders outside /var/media/ftp need Freetz security level 0.' ;;
esac
BASE=${BASE%/}

inside() {  # resolved path
    case "$1/" in "$BASE"/*) return 0 ;; esac
    return 1
}
good_name() {
    case $1 in ''|.|..|*/*|*'
'*) return 1 ;; esac
    return 0
}

op=$(cgi_param op)
DIR=$(readlink -f "$BASE$(cgi_param path)")
[ -n "$DIR" ] && inside "$DIR" && [ -d "$DIR" ] || die '404 Not Found' 'No such folder.'
DIR=${DIR%/}

if [ "$op" = list ]; then
    printf 'Content-Type: text/plain; charset=UTF-8\r\nCache-Control: no-store\r\nX-Fileassistant: 1\r\n\r\n'
    # names come from the shell glob: BusyBox ls may print umlauts as "?"
    for f in "${DIR}"/* "${DIR}"/.[!.]* "${DIR}"/..?*; do
        [ -e "$f" ] || [ -L "$f" ] || continue
        n=${f##*/}
        case $n in *'	'*|*'
'*) continue ;; esac
        t=f; [ -d "$f" ] && t=d
        set -f; set -- $(ls -ldn "$f"); set +f
        printf '%s\t%s\t%s\t%s\t%s\n' "$t" "$1" "$5" "$6 $7 $8" "$n"
    done
    exit 0
fi

# everything below changes something or hands out a file: POST with CSRF token
csrf_require_post

name=$(cgi_param name)
good_name "$name" || die '400 Bad Request' 'Invalid name.'
FILE="$DIR/$name"

case $op in
    download)
        real=$(readlink -f "$FILE")
        [ -n "$real" ] && inside "$real" && [ -f "$real" ] || die '404 Not Found' 'No such file.'
        # still URL-encoded on purpose, only safe characters are accepted
        enc=${QUERY_STRING##*&dl=}; enc=${enc%%&*}
        case $enc in ''|*[!A-Za-z0-9%._~-]*) enc=download ;; esac
        printf 'Content-Type: application/octet-stream\r\nContent-Disposition: attachment; filename*=UTF-8'"''"'%s\r\nX-Content-Type-Options: nosniff\r\n\r\n' "$enc"
        exec cat "$real"
        ;;
    upload)
        [ -d "$FILE" ] && die '409 Conflict' 'A folder with this name exists.'
        case $CONTENT_LENGTH in ''|*[!0-9]*) die '400 Bad Request' 'No length.' ;; esac
        tmp="$DIR/.upload.$$"
        trap 'rm -f "$tmp"' EXIT
        head -c "$CONTENT_LENGTH" > "$tmp" || die '500 Internal Server Error' 'Write failed (disk full or read-only?).'
        [ "$(wc -c < "$tmp")" -eq "$CONTENT_LENGTH" ] || die '500 Internal Server Error' 'Upload incomplete.'
        mv -f "$tmp" "$FILE" || die '500 Internal Server Error' 'Cannot save the file.'
        ok
        ;;
    mkdir)
        mkdir "$FILE" 2>/dev/null && ok
        die '409 Conflict' 'Cannot create the folder.'
        ;;
    delete)
        [ -e "$FILE" ] || [ -L "$FILE" ] || die '404 Not Found' 'Not found.'
        rm -rf "$FILE" 2>/dev/null && ok
        die '500 Internal Server Error' 'Cannot delete.'
        ;;
    rename)
        new=$(cgi_param new)
        good_name "$new" || die '400 Bad Request' 'Invalid new name.'
        [ -e "$DIR/$new" ] || [ -L "$DIR/$new" ] && die '409 Conflict' 'The new name already exists.'
        mv "$FILE" "$DIR/$new" 2>/dev/null && ok
        die '500 Internal Server Error' 'Cannot rename.'
        ;;
    chmod)
        mode=$(cgi_param mode)
        case $mode in [0-7][0-7][0-7]|[0-7][0-7][0-7][0-7]) ;; *) die '400 Bad Request' 'Mode must be octal, e.g. 755.' ;; esac
        real=$(readlink -f "$FILE")
        [ -n "$real" ] && inside "$real" || die '404 Not Found' 'Not found.'
        chmod "$mode" "$real" 2>/dev/null && ok
        die '500 Internal Server Error' 'Cannot change the mode (not supported on FAT/NTFS).'
        ;;
    *) die '400 Bad Request' 'Unknown action.' ;;
esac
