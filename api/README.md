# FitQuest Prototype 2 API

Local Express API for FitQuest. The browser client should call this API; the service-role key stays server-side.

## Requirements
- Node.js
- Existing Supabase FitQuest project with Prototype 2 schema + seed data
- `api/.env`

## Environment
Create `api/.env` (never commit it):

```env
SUPABASE_URL=https://YOUR_PROJECT.supabase.co
SUPABASE_SERVICE_ROLE_KEY=YOUR_SECRET_KEY
SUPABASE_ANON_KEY=YOUR_PUBLISHABLE_KEY
PORT=3000
```

## Install and run
```bash
cd api
npm install
npm start
```

API base URL: `http://localhost:3000`

## Routes
- `GET /` - health check
- `GET /api/store` - available store catalog
- `GET /api/workouts` - public workout plans
- `GET /api/dashboard/:userId` - profile, recent schedule, achievements
- `GET /api/wallet/:userId` - current balances and recent currency transactions
- `POST /api/notifications` - create a notification (Prototype 2 write)

Seeded test user:
`550e8400-e29b-41d4-a716-446655440001`

## Smoke test
From the repository root:
```bash
chmod +x tests/smoke.sh
BASE_URL=http://localhost:3000 bash tests/smoke.sh
```
The API server must be running in another terminal.
