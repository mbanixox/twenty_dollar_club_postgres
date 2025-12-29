FROM postgres:17.7-alpine3.23

ENV PGDATA=/data/postgres

COPY init.sh /init.sh
RUN chmod +x /init.sh

ENTRYPOINT ["/init.sh"]
