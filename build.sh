#!/bin/sh
set -eu

DOCKERHUB_PLATFORMS="${DOCKERHUB_PLATFORMS:-linux/amd64}"
RUN_PLATFORM="${RUN_PLATFORM:-linux/amd64}"
# A docker-container builder has its own resolver and ignores the daemon's
# registry-mirrors, so the mirror list has to be handed to it at creation.
BUILDKIT_CONFIG="${BUILDKIT_CONFIG:-$HOME/.config/buildkit/buildkitd.toml}"
# Each name stands for Dockerfile/dockerfile.<name> and for the tag
# leafok/lbbs-<name>:combo. It is the same list as env.IMAGES and both build
# matrices in .github/workflows, so a new image has to be added there as well.
IMAGES="solr apache php bbsd innbbsd inn2"

git submodule update --init

if ! docker buildx ls | grep -q multi-platform-builder; then
    if [ -f "$BUILDKIT_CONFIG" ]; then
        docker buildx create --use --name multi-platform-builder \
            --platform="$DOCKERHUB_PLATFORMS" --config="$BUILDKIT_CONFIG"
    else
        docker buildx create --use --name multi-platform-builder --platform="$DOCKERHUB_PLATFORMS"
    fi
else
    docker buildx use multi-platform-builder
fi

docker buildx inspect multi-platform-builder --bootstrap

# Pass 1: build once for every target platform to populate the BuildKit cache.
# A multi-platform result can neither be loaded nor used locally, hence no
# --load / --push here.
for image in $IMAGES; do
    docker buildx build . --platform="$DOCKERHUB_PLATFORMS" \
        --file "Dockerfile/dockerfile.$image" --tag "leafok/lbbs-$image:combo"
done

# Pass 2: build for the local run-time platform and load the images
for image in $IMAGES; do
    docker buildx build . --platform="$RUN_PLATFORM" \
        --file "Dockerfile/dockerfile.$image" --tag "leafok/lbbs-$image:combo" --load
done
