FROM debian:12-slim

# Imposta la directory di lavoro all'interno del container
WORKDIR /app

# Aggiorna la lista dei pacchetti, installa lftp e pulisce la cache di apt
RUN apt-get update && \
    apt-get install -y lftp vim-tiny cron && \
    rm -rf /var/lib/apt/lists/*

COPY mirror-cloud-mount-nas /usr/bin/mirror-cloud-mount-nas
COPY mirror-cloud-nas /usr/bin/mirror-cloud-nas
RUN chmod +x /usr/bin/mirror-cloud-mount-nas /usr/bin/mirror-cloud-nas

# Setup cron job
COPY mirror-nas-cron /etc/cron.d/mirror-nas-cron
RUN chmod 0644 /etc/cron.d/mirror-nas-cron

COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

ENTRYPOINT ["/entrypoint.sh"]
CMD ["tail", "-f", "/dev/null"]