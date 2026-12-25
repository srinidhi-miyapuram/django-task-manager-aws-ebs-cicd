#!/bin/bash
set -e

echo "Starting Django migrations"

cd /var/app/current

source /var/app/venv/*/bin/activate

python manage.py migrate --noinput

echo "Migrations completed"
