#!/bin/bash

. ./env.sh

ENV_TAG=dev
IMAGE_NAME=${COMPONENT}.${ENV_TAG}

docker run -d --rm --name mirror-nas.dev \
    -v /etc/ssl:/etc/ssl:ro \
    -v /etc/localtime:/etc/localtime:ro \
    -v /etc/timezone:/etc/timezone:ro   \
    -v ${PWD}/logs:/logs \
    -v /mnt:/nas-mounts \
    -e CLOUD_BACKUP_USERNAME=${CLOUD_BACKUP_USERNAME} \
    -e CLOUD_BACKUP_PASSWORD=${CLOUD_BACKUP_PASSWORD} \
    -e CLOUD_BACKUP_FTP_SITE=${CLOUD_BACKUP_FTP_SITE} \
    -e CLOUD_BACKUP_FTP_FOLDER=${CLOUD_BACKUP_FTP_FOLDER} \
    -e BACKUP_SOURCE_FOLDER=/nas-mounts \
    -e BACKUP_MOUNTS="test,anna,elena,nadia,marco,fotografie,registrazioni" \
    -e LOGS_FOLDER=/logs \
    ${DOCKER_REPO_URL}/${IMAGE_NAME}:${IMAGE_VERSION} \
    tail -f /dev/null

echo "You can access the container with 'docker exec -it mirror-nas.dev bash'"
