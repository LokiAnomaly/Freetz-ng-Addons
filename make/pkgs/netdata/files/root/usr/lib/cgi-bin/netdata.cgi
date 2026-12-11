#!/bin/sh

. /usr/lib/libmodcgi.sh

sec_begin "Start type"
cgi_print_radiogroup_service_starttype "enabled" "$NETDATA_ENABLED" "" "" 0
sec_end

sec_begin "Netdata"
cgi_print_textline_p "address" "$NETDATA_ADDRESS" 20/45 "Listen address (empty = LAN IP): "
cgi_print_textline_p "port"    "$NETDATA_PORT"    6/5   "Port: "
cgi_print_textline_p "every"   "$NETDATA_EVERY"   4/3   "Collect every (seconds): "
cgi_print_textline_p "history" "$NETDATA_HISTORY" 6/6   "Samples kept in RAM: "
cgi_print_textline_p "apps"    "$NETDATA_APPS"    4/3   "Per-process charts (yes/no): "
cgi_print_textline_p "health"  "$NETDATA_HEALTH"  4/3   "Health alarms (yes/no, full install only): "
cgi_print_textline_p "extras"  "$NETDATA_EXTRAS"  4/3   "Additional plugins (yes/no, full install only): "
cat << HTML
<p><a id="nd-open" href="#" target="_blank" rel="noopener">Open dashboard</a></p>
<script>
(function () {
    var port = parseInt('$(html "$NETDATA_PORT")', 10) || 19999;
    document.getElementById('nd-open').href = 'http://' + location.hostname + ':' + port + '/';
})();
</script>
<p style="font-size:smaller">The dashboard has no login. Do not forward this port.</p>
HTML
sec_end
