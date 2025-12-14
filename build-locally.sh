#!/bin/bash

. ./env.sh

ENV_TAG=dev
IMAGE_NAME=${COMPONENT}.${ENV_TAG}



echo "Docker build step..."
docker build \
        --build-arg IMAGE=${DOCKER_REPO_URL}/${IMAGE_NAME}:${IMAGE_VERSION} \
        -t ${DOCKER_REPO_URL}/${IMAGE_NAME}:${IMAGE_VERSION} \
        -f Dockerfile \
        .

        # --progress plain \
