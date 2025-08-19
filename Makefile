DOCKER_IMAGE ?= ghcr.io/jr200/build-cache-python
DOCKER_TAG ?= local
POETRY_VERSION := 2.1.4

build:
	docker build \
		-f docker/Dockerfile \
		-t ${DOCKER_IMAGE}:${DOCKER_TAG} \
		--build-arg POETRY_VERSION=${POETRY_VERSION} \
		.

shell:
	docker run -it --rm ${DOCKER_IMAGE}:${DOCKER_TAG}