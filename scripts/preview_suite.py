#!/usr/bin/env python3
"""Preview the six built Zaryob sites together on a loopback address."""
import argparse
from functools import partial
from http.server import SimpleHTTPRequestHandler, ThreadingHTTPServer
from io import BytesIO
from pathlib import Path
import re
from urllib.parse import urlsplit

ROOT = Path(__file__).resolve().parents[1]
MOUNTS = {f'/{name}': ROOT.parent / name / '_site'
          for name in ['execmap', 'wire', 'kilavuzlar', 'syscall', 'pin-atlas']}
ROOT_URL_ATTRIBUTE = re.compile(r'(\b(?:href|src|poster)=")(/[^"]*)"')


class SuiteHandler(SimpleHTTPRequestHandler):
    def translate_path(self, path):
        pathname = urlsplit(path).path
        self.mount = None
        for prefix, directory in MOUNTS.items():
            if pathname == prefix or pathname.startswith(prefix + '/'):
                self.directory = str(directory)
                self.mount = (prefix, directory)
                return super().translate_path(pathname[len(prefix):] or '/')

        # Fallback to sub-site directory using Referer if asset is not in main site
        local_target = (ROOT / '_site' / pathname.lstrip('/')).resolve()
        if not local_target.exists():
            referer = getattr(self, 'headers', None)
            ref_val = referer.get('Referer') if referer else None
            if ref_val:
                ref_path = urlsplit(ref_val).path
                for prefix, directory in MOUNTS.items():
                    if ref_path == prefix or ref_path.startswith(prefix + '/'):
                        sub_target = (directory / pathname.lstrip('/')).resolve()
                        if sub_target.exists():
                            self.directory = str(directory)
                            return super().translate_path(pathname)

            # Safety fallback: if asset uniquely exists in one sub-site, serve from there
            candidates = []
            for prefix, directory in MOUNTS.items():
                sub_target = (directory / pathname.lstrip('/')).resolve()
                if sub_target.is_file():
                    candidates.append((directory, sub_target))
            if len(candidates) == 1:
                self.directory = str(candidates[0][0])
                return super().translate_path(pathname)

        self.directory = str(ROOT / '_site')
        return super().translate_path(path)

    def end_headers(self):
        # A preview serves files that change between reloads; a cached stylesheet or
        # script beside fresh HTML shows a page that never existed.
        if 'Cache-Control' not in {line.split(b':', 1)[0].decode().strip() for line in getattr(self, '_headers_buffer', [])}:
            self.send_header('Cache-Control', 'no-store')
        super().end_headers()

    def prefix_mount_urls(self, text, prefix, directory):
        """Point a baseurl-less sub-site build at its own mount for local assets.

        The deployments build with ``--baseurl /<site>``, so their HTML keeps
        root-absolute URLs such as ``/app.js``. Served under ``/<site>/`` here the
        entry module would otherwise resolve its neighbours against the shared
        root and collide with the other sites' same-named modules.
        """
        def replace(match):
            value = match.group(2)
            if value.startswith('//') or value.startswith(prefix + '/'):
                return match.group(0)
            target = directory / value.split('?', 1)[0].split('#', 1)[0].lstrip('/')
            if target.is_file():
                return f'{match.group(1)}{prefix}{value}"'
            return match.group(0)
        return ROOT_URL_ATTRIBUTE.sub(replace, text)

    def send_head(self):
        path = Path(self.translate_path(self.path))
        if path.is_dir() and urlsplit(self.path).path.endswith('/'):
            path /= 'index.html'
        if path.is_file() and path.suffix in {'.html', '.json'}:
            # Production links stay absolute in each standalone build. Only the
            # local response maps them to this combined preview's origin.
            origin = f'http://127.0.0.1:{self.server.server_port}'
            text = path.read_text().replace('https://zaryob.github.io', origin)
            if path.suffix == '.html' and self.mount:
                text = self.prefix_mount_urls(text, *self.mount)
            data = text.encode()
            self.send_response(200)
            self.send_header('Content-Type', self.guess_type(str(path)) + '; charset=utf-8')
            self.send_header('Content-Length', str(len(data)))
            self.send_header('Cache-Control', 'no-store')
            self.end_headers()
            return BytesIO(data)
        return super().send_head()


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--port', type=int, default=4180)
    args = parser.parse_args()
    for name in ['zaryob.github.io', 'kilavuzlar', 'syscall', 'pin-atlas', 'execmap', 'wire']:
        if not (ROOT.parent / name / '_site/index.html').is_file():
            raise SystemExit(f'Build {name} before starting this preview.')
    server = ThreadingHTTPServer(('127.0.0.1', args.port), partial(SuiteHandler, directory=str(ROOT / '_site')))
    print(f'Zaryob preview: http://127.0.0.1:{args.port}', flush=True)
    try:
        server.serve_forever()
    except KeyboardInterrupt:
        server.server_close()


if __name__ == '__main__':
    main()
