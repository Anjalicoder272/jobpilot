#!/usr/bin/env bash
# Render build step: install packages, collect admin static files, apply database migrations,
# then add the demo data (safe to rerun: it skips anything that already exists).
set -o errexit
pip install -r requirements.txt
python manage.py collectstatic --no-input
python manage.py migrate --no-input
python manage.py seed_demo
