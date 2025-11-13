#!/bin/sh
set -e

# Run DB migrations then start gunicorn
echo "Running migrations..."
flask db upgrade

echo "Starting gunicorn..."
exec gunicorn --bind 0.0.0.0:5000 app:app
