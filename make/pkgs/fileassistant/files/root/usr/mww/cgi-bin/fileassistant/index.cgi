#!/bin/sh

. /usr/lib/libmodcgi.sh

cgi_begin "File assistant"
cat << 'HTML'
<style>
#fa table { width: 100%; border-collapse: collapse; }
#fa td { padding: 4px 6px; border-bottom: 1px solid #8884; text-align: left; }
#fa .nm { word-break: break-all; }
#fa .act { white-space: nowrap; text-align: right; }
#fa button { margin: 0 2px; }
@media (max-width: 640px) { #fa .opt { display: none; } #fa .act { white-space: normal; } }
</style>
<div id="fa">
<p><button id="up">&#8593; Up</button> <strong id="where"></strong></p>
<p><button id="mkdir">New folder</button> <input type="file" id="file" multiple> <button id="send">Upload</button> <span id="msg"></span></p>
<table><tbody id="list"></tbody></table>
</div>
<script>
(function () {
    var api = '/cgi-bin/fileassistant/api.cgi';
    var cwd = '', names = [];
    function $(id) { return document.getElementById(id); }
    function url(op, extra) {
        var u = api + '?op=' + op + '&path=' + encodeURIComponent(cwd || '/');
        for (var k in extra) u += '&' + k + '=' + encodeURIComponent(extra[k]);
        return u;
    }
    function request(method, u, body, done) {
        var x = new XMLHttpRequest();
        x.open(method, u);
        if (method === 'POST') x.setRequestHeader('X-CSRF-Token', document.querySelector('meta[name="csrf-token"]').content);
        if (body) {
            x.setRequestHeader('Content-Type', 'application/octet-stream');
            x.upload.onprogress = function (e) { $('msg').textContent = Math.round(100 * e.loaded / e.total) + ' %'; };
        }
        x.onload = function () {
            if (!x.getResponseHeader('X-Fileassistant')) {   /* login page or CSRF error */
                alert(x.status === 200 ? 'Session expired, reloading.' : x.responseText);
                location.reload();
            } else if (x.status !== 200) {
                alert(x.responseText); load();
            } else done(x.responseText);
        };
        x.onerror = function () { alert('Connection failed.'); };
        x.send(body);
    }
    function act(op, extra) { request('POST', url(op, extra), null, load); }
    function el(tag, text, cls) {
        var e = document.createElement(tag);
        if (text !== undefined) e.textContent = text;
        if (cls) e.className = cls;
        return e;
    }
    function button(label, fn) { var b = el('button', label); b.onclick = fn; return b; }
    function size(n) {
        var u = ['B', 'KB', 'MB', 'GB'], i = 0;
        n = Number(n);
        while (n >= 1024 && i < 3) { n /= 1024; i++; }
        return (i ? n.toFixed(1) : n) + ' ' + u[i];
    }
    function row(f) {
        var tr = el('tr'), name = el('td', undefined, 'nm'), a = el('a', (f.dir ? '\uD83D\uDCC1 ' : '\uD83D\uDCC4 ') + f.name);
        a.href = '#';
        a.onclick = function (e) {
            e.preventDefault();
            if (f.dir) { cwd += '/' + f.name; load(); return; }
            var enc = encodeURIComponent(f.name).replace(/[!'()*]/g, function (c) { return '%' + c.charCodeAt(0).toString(16); });
            csrfPost(url('download', {name: f.name}) + '&dl=' + enc);
        };
        name.appendChild(a);
        tr.appendChild(name);
        tr.appendChild(el('td', f.dir ? '' : size(f.size), 'opt'));
        tr.appendChild(el('td', f.date, 'opt'));
        tr.appendChild(el('td', f.perms, 'opt'));
        var act_ = el('td', undefined, 'act');
        act_.appendChild(button('Rename', function () {
            var n = prompt('New name', f.name);
            if (n && n !== f.name) act('rename', {name: f.name, 'new': n});
        }));
        act_.appendChild(button('Chmod', function () {
            var m = prompt('Mode (octal)', f.dir ? '755' : '644');
            if (m) act('chmod', {name: f.name, mode: m});
        }));
        act_.appendChild(button('Delete', function () {
            if (confirm('Delete ' + f.name + (f.dir ? ' and everything in it?' : '?'))) act('delete', {name: f.name});
        }));
        tr.appendChild(act_);
        return tr;
    }
    function load() {
        request('GET', url('list'), null, function (text) {
            var files = text.split('\n').filter(Boolean).map(function (line) {
                var c = line.split('\t');
                return {dir: c[0] === 'd', perms: c[1], size: c[2], date: c[3], name: c[4]};
            });
            files.sort(function (a, b) { return (b.dir - a.dir) || a.name.localeCompare(b.name); });
            names = files.map(function (f) { return f.name; });
            $('where').textContent = cwd || '/';
            $('up').disabled = !cwd;
            $('list').textContent = '';
            files.forEach(function (f) { $('list').appendChild(row(f)); });
        });
    }
    $('up').onclick = function () { cwd = cwd.replace(/\/[^\/]*$/, ''); load(); };
    $('mkdir').onclick = function () { var n = prompt('Folder name'); if (n) act('mkdir', {name: n}); };
    $('send').onclick = function () {
        var queue = Array.prototype.slice.call($('file').files);
        (function next() {
            var f = queue.shift();
            if (!f) { $('file').value = ''; $('msg').textContent = ''; load(); return; }
            if (names.indexOf(f.name) >= 0 && !confirm('Overwrite ' + f.name + '?')) return next();
            request('POST', url('upload', {name: f.name}), f, next);
        })();
    };
    load();
})();
</script>
HTML
cgi_end
