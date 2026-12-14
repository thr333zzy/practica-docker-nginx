#!/bin/sh
set -eu
port="${PORT:-80}"
sed -i "s/listen[[:space:]]*80;/listen ${port};/" /etc/nginx/conf.d/default.conf
sed -i "s/listen[[:space:]]*\[::\]:80;/listen [::]:${port};/" /etc/nginx/conf.d/default.conf
