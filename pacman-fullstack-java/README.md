# pacman-fullstack-java

Live app: https://pacman-fullstack-java-beta.vercel.app

GitHub repo: https://github.com/ncanta/pacman-fullstack-suite/tree/main/pacman-fullstack-java/backend

Project name: pacman-fullstack-java

Pacman game project with a JavaScript client and a Java backend for leaderboard APIs.

The game runs locally and can be deployed with:
- Vercel for the game client

The frontend works on Vercel with a browser-local leaderboard fallback when no backend is configured.

## Project Structure

- frontend: vanilla JavaScript Pacman game (Parcel)
- backend: Java HTTP server API for health + score leaderboard
- vercel.json: Vercel static deploy config for the frontend build output
- scripts: helper scripts for prereq checks, local run, and deploy

## Backend API

- GET /api/health
- GET /api/scores
- POST /api/scores

Example POST body:

```json
{
  "name": "PLAYER",
  "score": 1230
}
```

## Local Run

### Prerequisites

- Node.js + npm
- Java 21+ (or Java 17+ should also work)

### 1) Start backend

```bash
cd backend
sh run-local.sh
```

Backend runs at http://localhost:8080

### 2) Start frontend

In a new terminal:

```bash
cd frontend
cp .env.example .env
sh run-local.sh
```

Frontend runs with Parcel dev server (typically http://localhost:1234).

### Optional one-command local start

From project root:

```bash
sh scripts/check-prereqs.sh
sh scripts/run-local.sh
```

## Deploy Frontend to Vercel

1. Push this folder to a GitHub repository.
2. In Vercel, import the repo.
3. Vercel reads vercel.json and builds frontend.
4. Add environment variable in Vercel project settings:

- PARCEL_API_BASE = your backend URL (optional)

5. Redeploy after setting env var.

No backend path:
1. Skip PARCEL_API_BASE.
2. Deploy only frontend to Vercel.
3. Leaderboard uses localStorage in each browser.

Or deploy with CLI from project root:

```bash
sh scripts/deploy-vercel.sh
```

## Environment Variables

Frontend:
- PARCEL_API_BASE: backend base URL, defaults to http://localhost:8080

Backend:
- PORT: listen port, defaults to 8080

## Current Machine Status

Node, npm, Java, and Vercel CLI are installed.
