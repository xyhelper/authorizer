#!/bin/bash
set -e
# 定义镜像名称
IMAGE_NAME="ghcr.io/xyhelper/authorizer"
now=$(date +"%Y%m%d%H%M%S")
# 以当前时间为版本号
docker tag $IMAGE_NAME:dev $IMAGE_NAME:latest
docker push $IMAGE_NAME:latest
docker rmi $IMAGE_NAME:dev
docker tag $IMAGE_NAME:latest $IMAGE_NAME:$now
docker push $IMAGE_NAME:$now
echo "release success" $now