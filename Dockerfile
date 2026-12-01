FROM alpine:latest

RUN apk add --no-cache rsgain flock su-exec

ENV CRON_SCHEDULE="0 10 * * *" \
    RSGAIN_ARGS="-S -m MAX" \
    RSGAIN_PATH="/music"

RUN mkdir -p /var/spool/cron/crontabs /var/log && \
    touch /var/log/cron.log
	
RUN chgrp -R 0 /var/log/cron.log && \
    chmod -R g=u /var/log/cron.log

COPY cron.sh /
COPY entry.sh /
RUN chmod +x /cron.sh /entry.sh

ENTRYPOINT ["/entry.sh"]
CMD ["tail","-fn0","/var/log/cron.log"]
