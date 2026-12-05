#!/bin/bash

set -e

cd "$(dirname "$0")/.."

source env1/bin/activate

export DJANGO_SECRET_KEY=$(python -c "from django.core.management.utils import get_random_secret_key; print(get_random_secret_key())")

python manage.py test

echo "All tests passed successfully!"
