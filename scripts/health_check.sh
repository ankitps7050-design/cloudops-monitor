#!/bin/bash

if curl -f --max-time 5 http://localhost:8000/health/
then
    echo "Application is healthy!"
else
    echo "Application is down!"
    exit 1
fi
