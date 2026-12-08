#!/bin/bash
set -euo pipefail
cd /home/formflow/Capstone_Project_Formflow
git pull origin main
export IMAGE_TAG="$(git rev-parse --short HEAD)"
docker compose up -d --build 
