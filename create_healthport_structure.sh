#!/usr/bin/env bash

set -e

PROJECT_ROOT="healthPort"
BACKEND_DIR="$PROJECT_ROOT/backend"
ORACLE_DIR="$PROJECT_ROOT/oracle"

# List of apps you anticipate
APPS=("patients" "staff" "appointments" "medical_records" "billing" "inventory")

# Create root and backend directories
mkdir -p "$BACKEND_DIR"
mkdir -p "$ORACLE_DIR"

# Top-level files
touch "$PROJECT_ROOT/docker-compose.yml"
touch "$PROJECT_ROOT/.gitignore"
touch "$PROJECT_ROOT/README.md"

# Backend specific files
pushd "$BACKEND_DIR" > /dev/null

touch Dockerfile
touch docker-compose.override.yml
touch requirements.txt
touch manage.py

# Django project folder
DJANGO_PROJECT_DIR="healthport"
mkdir -p "$DJANGO_PROJECT_DIR"
pushd "$DJANGO_PROJECT_DIR" > /dev/null

touch __init__.py
touch asgi.py
touch wsgi.py

# settings subdir
mkdir -p settings
pushd settings > /dev/null
touch __init__.py base.py development.py production.py
popd

# urls and common utils
touch urls.py
mkdir -p common
touch common/__init__.py
touch common/utils.py

popd  # leave Django project folder

# Apps
mkdir -p apps
pushd apps > /dev/null

for app in "${APPS[@]}"; do
  mkdir -p "$app"
  pushd "$app" > /dev/null

  mkdir -p migrations
  touch migrations/__init__.py

  touch __init__.py
  touch admin.py
  touch apps.py
  touch models.py
  touch views.py
  touch serializers.py
  touch urls.py
  touch forms.py

  mkdir -p tests
  touch tests/__init__.py

  mkdir -p templates/"$app"
  # you can also precreate a placeholder HTML
  touch templates/"$app"/index.html

  mkdir -p static/"$app"/css
  mkdir -p static/"$app"/js
  mkdir -p static/"$app"/images

  popd
done

popd  # leave apps

# Global templates & static for backend
mkdir -p templates
touch templates/base.html
touch templates/layout.html

mkdir -p static/css
mkdir -p static/js
mkdir -p static/images

# .env file for sensitive config
touch .env

popd  # leave backend

# Oracle folder (for scripts, init files if any)
pushd "$ORACLE_DIR" > /dev/null
# For example, you may want an init script
touch init.sql
popd

echo "Structure created under '$PROJECT_ROOT'."
