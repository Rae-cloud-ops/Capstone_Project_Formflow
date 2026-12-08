#!/usr/bin/env bash
set -euo pipefail

cd /home/Capstone-formflow/Capstone_Project_Formflow
git fetch origin main
git checkout main
git pull origin main

export IMAGE_TAG="${IMAGE_TAG:-$(git rev-parse --short HEAD)}"
echo "Deploying IMAGE_TAG=${IMAGE_TAG}"

docker compose pull backend frontend
docker compose up -d --no-build
docker compose ps
curl -fsS http://localhost/api/health
