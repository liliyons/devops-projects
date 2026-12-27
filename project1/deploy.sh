#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"

echo "Testing Nginx settings..."
sudo nginx -t

echo "Copying the web page..."
sudo cp app/index.html /var/www/html/index.html

echo "Reloading Nginx..."
sudo systemctl reload nginx

echo "Checking the website..."
curl -fsS http://localhost | diff - app/index.html

echo "Deployment successful"