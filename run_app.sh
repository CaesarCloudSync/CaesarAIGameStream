#!/bin/bash

artifact_repo="caesaraiapis"
image="caesaraigamestream"

newv=$(head -c 32 /dev/urandom | sha256sum | cut -d' ' -f1)



export FULL_IMAGE="$artifact_repo/$image:$newv"
export IMAGE=$image
export NEWV=$newv

# Push Docker
docker compose build


internal_gcp_image="$artifact_repo/$image:$newv"
export TF_VAR_image=$FULL_IMAGE

docker compose up














