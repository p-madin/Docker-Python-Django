#!/bin/bash
echo "sleeping for 10 seconds";
sleep 10
echo "finished sleeping for 10 seconds";

python manage.py migrate --noinput
python manage.py collectstatic --noinput

python manage.py createsuperuser --noinput --username $DJANGO_SUPERUSER_USERNAME --email $DJANGO_SUPERUSER_EMAIL || true
DJANGO_SUPERUSER_PASSWORD=$DJANGO_SUPERUSER_PASSWORD python manage.py changepassword $DJANGO_SUPERUSER_USERNAME
gunicorn --bind 0.0.0.0:8000 app.wsgi:application