#!/bin/sh

echo "Starting container ..."

echo "Setup rsgain cron job with CRON_SCHEDULE: ${CRON_SCHEDULE}"
echo "${CRON_SCHEDULE} /usr/bin/flock -n /var/run/rsgain.lock /sbin/su-exec ${PUID:-1000}:${PGID:-1000} /cron.sh >> /var/log/cron.log 2>&1" > /var/spool/cron/crontabs/root

# Make sure the file exists before we start tail, again
touch /var/log/cron.log

# start the cron deamon
crond

echo "Container started."

exec "$@"
