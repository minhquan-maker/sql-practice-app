#!/bin/sh
cd "$(dirname "$0")" || exit 1
# Cho máy khác cùng WiFi vào: HOST=0.0.0.0. Chỉ mình bạn: HOST=127.0.0.1 sh start.command
export HOST="${HOST:-0.0.0.0}"
echo "Người khác vào: http://$(ipconfig getifaddr en0 || ipconfig getifaddr en1):3131"
(sleep 3; open http://localhost:3131) &
exec node server.mjs
