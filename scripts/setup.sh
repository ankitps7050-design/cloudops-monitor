#!/bin/bash

set -e

cd "$(dirname "$0")/.."

python3.14 -m venv env1
source env1/bin/activate

pip install -r requirements.txt

export DJANGO_SECRET_KEY=$(python -c "from django.core.management.utils import get_random_secret_key; print(get_random_secret_key())")

python manage.py migrate
python manage.py check

echo "Setup completed successfully!"
