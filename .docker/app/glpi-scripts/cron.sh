#!/bin/sh
set -eu

# Use the same user as the app container, which owns the shared GLPI files.
usermod --non-unique --uid "${HOST_UID:-1000}" www-data
groupmod --non-unique --gid "${HOST_GID:-1000}" www-data

# Wait for the app container to populate the shared GLPI volume.
while [ ! -f /var/www/glpi/front/cron.php ]; do
    echo "Waiting for GLPI files in /var/www/glpi..."
    sleep 5
done

exec busybox crond -f -l 0 -L /dev/stdout
