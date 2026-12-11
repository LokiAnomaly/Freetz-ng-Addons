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
#path { width: 60%; max-width: 40em; }
#fa [hidden] { display: none !important; }
#fa .box { display: flex; border: 1px solid #8886; }
#ln, #ta { margin: 0; padding: 6px; font: 13px/18px monospace; height: 60vh; box-sizing: border-box; }
#ln { overflow: hidden; text-align: right; opacity: .5; border: 0; border-right: 1px solid #8886; background: none; color: inherit; }
#ta { flex: 1; min-width: 0; border: 0; resize: vertical; white-space: pre; background: transparent; color: inherit; }
@media (max-width: 640px) { #fa .opt { display: none; } #fa .act { white-space: normal; } }
</style>
<div id="fa">
<p><button id="up">&#8593; Up</button> <input type="text" id="path" autocapitalize="off" spellcheck="false"> <button id="go">Go</button> <span id="msg"></span></p>
<div id="browser">
<p><button id="mkdir">New folder</button> <button id="newfile">New file</button> <input type="file" id="file" multiple> <button id="send">Upload</button></p>
<table><tbody id="list"></tbody></table>
</div>
<div id="ed" hidden>
<p><strong id="title"></strong></p>
<div class="box"><pre id="ln"></pre><textarea id="ta" wrap="off" spellcheck="false" autocapitalize="off" autocomplete="off"></textarea></div>
<p><button id="save">Save</button> <button id="hex">Hex mode</button> <button id="nums">Line numbers</button> <button id="close">Close</button></p>
</div>
</div>
<script>
(function () {
    var api = '/cgi-bin/fileassistant/api.cgi';
    var cwd = '', names = [], busy = false;   /* cwd = the folder shown on screen */
    function $(id) { return document.getElementById(id); }
    function url(op, extra, path) {
        var u = api + '?op=' + op + '&path=' + encodeURIComponent((path === undefined ? cwd : path) || '/');
        for (var k in extra) u += '&' + k + '=' + encodeURIComponent(extra[k]);
        return u;
    }
    function setBusy(on, text) { busy = on; $('msg').textContent = on ? text || 'Loading...' : ''; }
    function request(method, u, body, done, fail, binary) {
        var x = new XMLHttpRequest();
        x.open(method, u);
        if (binary) x.responseType = 'arraybuffer';
        if (method === 'POST') x.setRequestHeader('X-CSRF-Token', document.querySelector('meta[name="csrf-token"]').content);
        if (body) {
            x.setRequestHeader('Content-Type', 'application/octet-stream');
            x.upload.onprogress = function (e) { $('msg').textContent = Math.round(100 * e.loaded / e.total) + ' %'; };
        }
        x.onload = function () {
            var text = binary ? new TextDecoder().decode(x.response) : x.responseText;
            if (!x.getResponseHeader('X-Fileassistant')) {   /* login page or CSRF error */
                alert(x.status === 200 ? 'Session expired, reloading.' : text);
                location.reload();
            } else if (x.status !== 200) {
                setBusy(false); alert(text); fail();
            } else done(binary ? new Uint8Array(x.response) : text);
        };
        x.onerror = function () { setBusy(false); alert('Connection failed.'); };
        x.send(body);
    }
    function act(op, extra) {
        if (busy) return;
        setBusy(true, 'Working...');
        var again = function () { setBusy(false); load(); };
        request('POST', url(op, extra), null, again, again);
    }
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
    function download(name) {
        var enc = encodeURIComponent(name).replace(/[!'()*]/g, function (c) { return '%' + c.charCodeAt(0).toString(16); });
        csrfPost(url('download', {name: name}) + '&dl=' + enc);
    }

    /* ---- editor ---- */
    var ed = null;   /* {name, hex, crlf, dirty} */
    /* text mode only if saving gives back the same bytes */
    function asText(bytes) {
        var s;
        try { s = new TextDecoder('utf-8', {fatal: true, ignoreBOM: true}).decode(bytes); } catch (e) { return null; }
        if (s.indexOf('\0') >= 0) return null;
        var crlf = s.indexOf('\r') >= 0;
        if (crlf && /\r(?!\n)|(^|[^\r])\n/.test(s)) return null;   /* mixed line endings */
        return {s: s.replace(/\r\n/g, '\n'), crlf: crlf};
    }
    function asHex(bytes) {
        var out = [], i;
        for (i = 0; i < bytes.length; i++) out.push((bytes[i] < 16 ? '0' : '') + bytes[i].toString(16) + (i % 16 === 15 ? '\n' : ' '));
        return out.join('').trim();
    }
    function editorBytes() {
        var v = $('ta').value;
        if (!ed.hex) return new TextEncoder().encode(ed.crlf ? v.replace(/\n/g, '\r\n') : v);
        v = v.replace(/\s+/g, '');
        if (v.length % 2 || /[^0-9a-f]/i.test(v)) { alert('Invalid hex: use pairs of 0-9 and a-f.'); return null; }
        var b = new Uint8Array(v.length / 2);
        for (var i = 0; i < b.length; i++) b[i] = parseInt(v.substr(2 * i, 2), 16);
        return b;
    }
    function numbers() {
        var n = $('ta').value.split('\n').length, out = [], i;
        for (i = 0; i < n; i++) out.push(ed.hex ? ('0000000' + (16 * i).toString(16)).slice(-8) : i + 1);
        $('ln').textContent = out.join('\n') + '\n\n';
        $('ln').scrollTop = $('ta').scrollTop;
    }
    function show(bytes, hex) {
        var t = hex ? null : asText(bytes);
        ed.hex = !t;
        ed.crlf = !!t && t.crlf;
        $('ta').value = t ? t.s : asHex(bytes);
        $('hex').textContent = ed.hex ? 'Text mode' : 'Hex mode';
        $('title').textContent = (ed.dirty ? '* ' : '') + (cwd + '/' + ed.name);
        numbers();
    }
    function openFile(name) {
        if (busy) return;
        setBusy(true);
        request('POST', url('read', {name: name}), null, function (bytes) {
            setBusy(false);
            ed = {name: name, dirty: false};
            $('browser').hidden = true;
            $('ed').hidden = false;
            show(bytes, false);
        }, function () {}, true);
    }
    function closeEditor() {
        if (!ed) return true;
        if (ed.dirty && !confirm('Discard unsaved changes?')) return false;
        ed = null;
        $('ed').hidden = true;
        $('browser').hidden = false;
        return true;
    }
    $('ta').oninput = function () { ed.dirty = true; $('title').textContent = '* ' + cwd + '/' + ed.name; numbers(); };
    $('ta').onscroll = function () { $('ln').scrollTop = this.scrollTop; };
    $('nums').onclick = function () { $('ln').hidden = !$('ln').hidden; };
    $('close').onclick = function () { if (!busy && closeEditor()) load(); };
    $('hex').onclick = function () {
        var b = editorBytes();
        if (!b) return;
        if (ed.hex && !asText(b)) { alert('This is not plain UTF-8 text, editing stays in hex mode.'); return; }
        show(b, !ed.hex);
    };
    $('save').onclick = function () {
        if (busy) return;
        var b = editorBytes();
        if (!b) return;
        setBusy(true, 'Saving...');
        request('POST', url('save', {name: ed.name}), new Blob([b]), function () {
            setBusy(false);
            ed.dirty = false;
            $('title').textContent = cwd + '/' + ed.name;
            $('msg').textContent = 'Saved.';
        }, function () {});
    };
    window.addEventListener('beforeunload', function (e) { if (ed && ed.dirty) { e.preventDefault(); e.returnValue = ''; } });

    function row(f) {
        var tr = el('tr'), name = el('td', undefined, 'nm'), a = el('a', (f.dir ? '\uD83D\uDCC1 ' : '\uD83D\uDCC4 ') + f.name);
        a.href = '#';
        a.onclick = function (e) {
            e.preventDefault();
            if (f.dir) { load(cwd + '/' + f.name); return; }
            if (Number(f.size) <= 524288) openFile(f.name); else download(f.name);
        };
        name.appendChild(a);
        tr.appendChild(name);
        tr.appendChild(el('td', f.dir ? '' : size(f.size), 'opt'));
        tr.appendChild(el('td', f.date, 'opt'));
        tr.appendChild(el('td', f.perms, 'opt'));
        var act_ = el('td', undefined, 'act');
        if (!f.dir) act_.appendChild(button('Download', function () { download(f.name); }));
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
    function load(path) {
        if (busy) return;   /* ignore taps while a folder is still loading */
        if (!closeEditor()) return;
        if (path === undefined) path = cwd;
        setBusy(true);
        request('GET', url('list', {}, path), null, function (text) {
            setBusy(false);
            cwd = path;
            var files = text.split('\n').filter(Boolean).map(function (line) {
                var c = line.split('\t');
                return {dir: c[0] === 'd', perms: c[1], size: c[2], date: c[3], name: c[4]};
            });
            files.sort(function (a, b) { return (b.dir - a.dir) || a.name.localeCompare(b.name); });
            names = files.map(function (f) { return f.name; });
            $('path').value = cwd || '/';
            $('up').disabled = !cwd;
            $('list').textContent = '';
            files.forEach(function (f) { $('list').appendChild(row(f)); });
        }, function () {
            $('path').value = cwd || '/';
            /* shown folder is gone: back to the top, once */
            if (path === cwd && cwd) load('');
        });
    }
    function go() {
        var parts = [];
        $('path').value.split('/').forEach(function (s) {
            if (s === '..') parts.pop(); else if (s && s !== '.') parts.push(s);
        });
        load(parts.length ? '/' + parts.join('/') : '');
    }
    $('go').onclick = go;
    $('path').onkeydown = function (e) { if (e.key === 'Enter') { e.preventDefault(); go(); } };
    $('newfile').onclick = function () {
        if (busy) return;
        var n = prompt('File name');
        if (!n) return;
        if (names.indexOf(n) >= 0) { alert('This name already exists.'); return; }
        setBusy(true, 'Working...');
        var again = function () { setBusy(false); load(); };
        request('POST', url('upload', {name: n}), new Blob([]), again, again);
    };
    $('up').onclick = function () { load(cwd.replace(/\/[^\/]*$/, '')); };
    $('mkdir').onclick = function () { var n = prompt('Folder name'); if (n) act('mkdir', {name: n}); };
    $('send').onclick = function () {
        if (busy) return;
        var queue = Array.prototype.slice.call($('file').files);
        (function next() {
            var f = queue.shift();
            if (!f) { $('file').value = ''; setBusy(false); load(); return; }
            if (names.indexOf(f.name) >= 0 && !confirm('Overwrite ' + f.name + '?')) return next();
            setBusy(true, 'Uploading...');
            request('POST', url('upload', {name: f.name}), f, next, function () { load(); });
        })();
    };
    load();
})();
</script>
HTML
cgi_end
