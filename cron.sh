#!/bin/sh

echo "Starting rsgain at $(date '+%Y-%m-%d %H:%M:%S')"
/usr/bin/rsgain easy ${RSGAIN_ARGS} "${RSGAIN_PATH}"
echo "Finished rsgain at $(date '+%Y-%m-%d %H:%M:%S')"
