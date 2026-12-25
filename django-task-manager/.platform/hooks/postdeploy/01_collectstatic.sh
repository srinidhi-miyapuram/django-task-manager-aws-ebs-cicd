#!/bin/bash
set -e

# Move to the deployed Django application directory
cd /var/app/current

# Activate Elastic Beanstalk Python virtual environment
source /var/app/venv/*/bin/activate

# Collect static files
python manage.py collectstatic --noinput

echo "Django static files collected successfully"
