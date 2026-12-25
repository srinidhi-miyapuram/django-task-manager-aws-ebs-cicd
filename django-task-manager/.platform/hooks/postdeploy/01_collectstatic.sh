# This script is executed after the application and web server have been set up in elastic beanstalk and the application version has been deployed. You can use this hook to run any commands that are required after deployment, such as collecting static files, running database migrations, or restarting services.


#!/bin/bash
set -e

# Move to the deployed Django application directory
cd /var/app/current

# Activate Elastic Beanstalk Python virtual environment
source /var/app/venv/*/bin/activate

# Collect static files
python manage.py collectstatic --noinput

echo "Django static files collected successfully"
