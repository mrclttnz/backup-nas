#!/bin/bash

. ./env.sh

IMAGE_NAME=${COMPONENT}

docker push ${DOCKER_REPO_URL}/${IMAGE_NAME}:${IMAGE_VERSION}
