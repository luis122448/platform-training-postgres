# PostgreSQL 17 for Platform Training (own database, independent from Smart-Shell).
# Pinned to the major version: rebuilding only picks up minor/security patches.
FROM postgres:17

LABEL maintainer=luis122448

# Init scripts run only on an empty data directory (first start of the PVC).
COPY ./src/scripts/docker /docker-entrypoint-initdb.d

RUN chown -R postgres:postgres /docker-entrypoint-initdb.d \
    && chmod -R 755 /docker-entrypoint-initdb.d

EXPOSE 5432
