#!/bin/bash
# 本地持续集成脚本：测试 -> 构建镜像（等价于 DaoCloud 的 test / build 两阶段）
set -e
cd "$(dirname "$0")"
echo "========== [1/2] Test stage =========="
sudo docker run --rm -v "$PWD":/app -w /app node:6.11-alpine node test.js
sudo docker run --rm -v "$PWD":/app -w /app node:6.11-alpine node --check app.js && echo "app.js syntax OK"
echo "========== [2/2] Build stage =========="
sudo docker build -t nodejs-sample:latest -t nodejs-sample:ci-$(git rev-parse --short HEAD) .
echo "========== CI PASSED =========="
sudo docker images nodejs-sample --format '{{.Repository}}:{{.Tag}}  {{.ID}}  {{.Size}}'