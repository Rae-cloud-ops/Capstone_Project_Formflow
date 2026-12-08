# FormFlow

A containerized 3-tier SaaS user registration web application orchestrated with Docker Compose and deployed to an Ubuntu Linux VM on Microsoft Azure via GitHub Actions.

## Architecture
- **Frontend (`formflow-frontend`)**: `nginx:alpine` serving static UI and reverse-proxying `/api/*` requests on port 80.
- **Backend (`formflow-backend`)**: `node:20-alpine` Express REST API (`GET /api/health`, `POST /api/users`) with `crypto.scrypt` password hashing on internal port 5000.
- **Database (`formflow-db`)**: `postgres:15-alpine` storing user accounts on persistent named volume `pgdata` over private network `formflow-net`.

## Setup
1. Copy `.env.example` to `.env` on the target host and populate `POSTGRES_USER`, `POSTGRES_PASSWORD`, and `POSTGRES_DB`.
2. Build and start the stack:
   ```bash
   export IMAGE_TAG=$(git rev-parse --short HEAD)
   docker compose up -d --build
   ```
