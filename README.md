
# CloudOps Monitor

## Project Overview

CloudOps Monitor is a Django-based Cloud and DevOps
portfolio project designed to demonstrate application
deployment, containerization, CI/CD automation,
cloud infrastructure and monitoring.

## Implemented Technologies

- Python
- Django
- HTML and Bootstrap
- Git and GitHub
- SQLite

## Current Features

- Application dashboard
- Health Check API
- Automated testing
- Environment-based secret configuration
- Dependency management
- Version control using Git and GitHub

## Upcoming DevOps Integrations

- Linux and Shell Scripting
- Docker
- Jenkins CI/CD
- AWS Cloud
- Ansible
- Prometheus and Grafana
- Kubernetes

## Installation

Install dependencies:

    pip install -r requirements.txt

Generate a development secret key in PowerShell:

    $env:DJANGO_SECRET_KEY = (python -c "import secrets; print(secrets.token_hex(32))")

Apply migrations:

    python manage.py migrate

Start the application:

    python manage.py runserver

## Application Endpoints

Dashboard: http://127.0.0.1:8000/

Health Check: http://127.0.0.1:8000/health/

## Automated Testing

    python manage.py test

## CI/CD Automation

Jenkins is configured to automatically detect changes in the GitHub repository using Poll SCM and execute the CI/CD pipeline.

## Project Status

Under active development.

## Author

Ankit Kumar Pandey
