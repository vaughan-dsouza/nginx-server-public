#!/bin/bash
set -e  # fail fast

echo "[*] Starting PHP server..."
php -S 0.0.0.0:8000 -t "$HOME/public-server" router.php > /dev/null 2>&1 &
PHP_PID=$!

CLEANED_UP=0
cleanup() {
    if [ $CLEANED_UP -eq 1 ]; then
        return
    fi
    CLEANED_UP=1

    echo ""
    echo "[*] Stopping servers..."
    kill $PHP_PID 2>/dev/null
    pkill -P $$ nginx 2>/dev/null || true
    exit 0
}

trap cleanup SIGINT EXIT

echo "[*] Starting Nginx with SSL..."
nginx -c "$PWD/nginx.conf" -p "$PWD" -e "$PWD/logs/error.log" -g "daemon off;"
