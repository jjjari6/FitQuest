# FitQuest

FitQuest is a gamified calisthenics fitness application. It turns bodyweight workouts into a game-like progression system: users complete Burst and Endurance workouts, earn XP and levels, collect two separate currencies (Burst Points and Endurance Points), unlock achievements, and spend currency in a prize store to customize an avatar.

## Live Application

- Frontend: https://fitquest.amplify.app
- API: https://4uh8rk2yxj.execute-api.us-east-2.amazonaws.com

## Architecture

```text
React/Vite frontend
  → AWS Amplify Hosting (static site)
  → AWS API Gateway (HTTP API)
  → AWS Lambda running Express via serverless-http
  → Supabase PostgreSQL
```

- The frontend is a React + Vite single-page app in `client/`, hosted publicly on AWS Amplify.
- The backend is an Express app in `api/` packaged for AWS Lambda with Serverless Framework (`serverless-http` adapts Express to Lambda).
- The database is Supabase PostgreSQL. The frontend **never** talks to Supabase directly; all data access goes through the API.
- `SUPABASE_URL` and `SUPABASE_SERVICE_ROLE_KEY` are used only by the backend (locally via `api/.env`, in production via Lambda environment variables). They are never shipped to the frontend.

## Major Features

- Account creation / login screen with a simulated **Demo Login** flow
- Fitness baseline questionnaire and avatar-creation onboarding (prototype/simulated)
- Dashboard with live profile, XP/level, wallet balances, upcoming schedule, recent history, and achievements
- Daily Workout page with live Burst and Endurance workout plans
- Burst and Endurance workout screens showing live plan exercise details
- XP, levels, and progression
- Separate Burst Points and Endurance Points currencies with auditable transactions
- Prize Store with Burst Rewards and Endurance Rewards filtered from live store items
- Progress / Achievements screen
- Settings, Personal Info, Avatar Manager, and Display Themes screens
- Logout and logged-out navigation restrictions
- Minimum-level gating for workouts and store items, plus balance checks for purchases

### Live-data areas

These three areas render real Supabase data through the deployed API:

1. **Dashboard** — profile, XP/level, wallet, schedule, history, achievements
2. **Daily Workout** — live workout plans split by Burst/Endurance
3. **Prize Store / Burst Rewards / Endurance Rewards** — live store items with currency, price, level, and availability

## API

Base URL: https://4uh8rk2yxj.execute-api.us-east-2.amazonaws.com

Endpoints:

- `GET /` — health check
- `GET /api/store` — available store items
- `GET /api/workouts` — public workout plans including exercise details
- `GET /api/dashboard/:userId` — profile, scheduled workouts (joined to plans), and achievements (joined to definitions)
- `GET /api/wallet/:userId` — Burst/Endurance balances and recent currency transactions
- `POST /api/notifications` — create a notification (write test endpoint)

User-specific endpoints currently accept a user UUID without authentication; this is acceptable for the demo prototype but should be replaced with real auth for production.

## Local Development

Prerequisites: Node.js `^20.19.0 || >=22.12.0` (Vite 8 requirement) and npm.

### Frontend

```bash
cd client
npm install
npm run dev
```

Runs on http://localhost:5173 by default. Without `VITE_API_URL`, it falls back to `http://localhost:3000`.

### Backend

```bash
cd api
npm install
npm start
```

Runs on http://localhost:3000 by default. Create `api/.env` locally with the variable names below (never commit real values):

- `SUPABASE_URL`
- `SUPABASE_SERVICE_ROLE_KEY`
- `PORT` (optional, defaults to 3000)
- `ALLOWED_ORIGINS` (optional, comma-separated CORS origins; empty allows all)

### Frontend environment variable

- `VITE_API_URL` — public API base URL. Example file: `client/.env.example`.

## Demo Instructions

1. Open https://fitquest.amplify.app
2. Click **Demo Login** to enter the seeded demo user (`AlexFit`).
3. On the **Dashboard**, verify live profile, XP/level, wallet balances, schedule, history, and achievements.
4. Open **Workout** to see live Burst and Endurance plans from Supabase.
5. Open **Store** → **Burst Rewards** / **Endurance Rewards** to see live store items, prices, level requirements, and balances.
6. Explore **Progress** and **Profile**.
7. Use **Logout** in the nav to return to the login screen.

Simulated onboarding path: **Account Creation / Login → Fitness Goal Questionnaire → Avatar Creation → Dashboard** (via **Start Game**).

## Database

SQL scripts in `db/` (already applied to the Supabase project):

- `db/01_schema.sql` — tables, constraints, indexes, and triggers for users, profiles, assessments, goals, exercises, workout plans/sessions/results, XP/currency ledgers, achievements, store/inventory, avatars, notifications, and settings.
- `db/02_seed.sql` — demo users (e.g., `AlexFit`), workout plans/exercises, schedules, sessions, XP/currency transactions, achievements, store items, inventory, avatars, notifications, and settings.
- `db/03_policies.sql` — Supabase Row Level Security policies.

Key business rules represented in the schema: separate Burst/Endurance currencies, auditable XP and currency transactions, rest vs. missed workout statuses, configurable progression/reward rules, and inventory kept separate from avatar appearance/equipment.

## Testing

`tests/smoke.sh` checks health, store, workouts, dashboard, wallet, and a notification write.

Against the deployed API:

```bash
BASE_URL=https://4uh8rk2yxj.execute-api.us-east-2.amazonaws.com bash tests/smoke.sh
```

Against a local API:

```bash
BASE_URL=http://localhost:3000 bash tests/smoke.sh
```

## Deployment

- **Frontend:** AWS Amplify Hosting, connected to `jjjari6/FitQuest` `main`, app root `client/`, build output `client/dist`, env var `VITE_API_URL` set to the public API URL.
- **Backend:** AWS Lambda + API Gateway (HTTP API) via Serverless Framework v3, stage `prod`, region `us-east-2`.
- **Database:** Supabase PostgreSQL.

## Known Issues / Prototype Limitations

- Authentication is simulated via **Demo Login**; there is no real sign-up/login or session security.
- User-specific API endpoints are unauthenticated (any user UUID can be queried).
- The questionnaire, avatar creation, profile/personal-info forms, settings, and avatar manager are prototype/local behavior and do not fully persist.
- Avatar rendering is a 2D placeholder, not a complete 3D avatar system.
- Completing a workout is simulated: it does not persist workout sessions, XP, or currency transactions to the database.
- Purchases in the Prize Store are simulated and do not write inventory/currency transactions.
- Progress / Achievements and some secondary screens still use prototype/mock data where live endpoints do not exist.
- CORS on the API is currently open (`*`); `ALLOWED_ORIGINS` can be set to restrict it to the Amplify domain.

## License

University software development project.
