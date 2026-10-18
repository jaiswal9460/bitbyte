#!/bin/zsh
set -eu
cd -- "${0:A:h}"

print 'Open BitByte at http://localhost:5500/index.html'
print 'Keep this window open while using BitByte. Press Control-C to stop the server.'
exec python3 -m http.server 5500 --bind 127.0.0.1
