# brukt-mote.no - MVP

Brukt Mote is a lightweight social marketplace where people in Norway can sell, trade, or give away pre-loved clothes without a checkout flow. Deals are finalised in person, and both parties are encouraged to rate each other afterwards. A built-in chat keeps the conversation inside the platform, while Supabase exposes the same database via PostgREST for external integrations.

## Feature Highlights

- Listings with type (`sale`, `trade`, `giveaway`), location, and status tracking.
- One-on-one conversations per listing, with live-updating chat powered by Turbo Streams.
- Deal completion flow that lets a seller pick the recipient and prompts both parties for ratings.
- Ratings dashboard on the home page highlighting outstanding feedback.
- Seed data with demo users (`password123`) so you can explore immediately.
- Docker Compose stack bundling the Rails app, Supabase Postgres, PostgREST API, and Redis.

## Architecture

| Layer             | Notes                                                                                  |
|-------------------|----------------------------------------------------------------------------------------|
| Rails 8.1 / Ruby 3.2 | Server-rendered Hotwire UI, models for `User`, `Listing`, `Conversation`, `Message`, `Deal`, `Rating`. |
| Turbo Streams     | Real-time chat updates without Action Cable infrastructure in development.            |
| Supabase Postgres | Primary database, started locally via `supabase/postgres` image.                      |
| PostgREST         | Supabase PostgREST container (`supabase-api`) exposes authenticated REST access.      |
| Redis             | Placeholder for background jobs / Turbo broadcasting (optional but provisioned).      |

## Getting Started

### Prerequisites

- Docker Desktop 24+
- Make sure ports `3000`, `54322`, `6379`, and `8000` are available.

### 1. Boot the stack

```bash
docker compose up --build
```

The Rails server is available on http://localhost:3000. Supabase PostgREST lives at http://localhost:8000 (anon/service keys are mocked for local use).
This invokes `bin/dev`, which runs both the Rails server and the Tailwind watcher inside the container so new styles compile automatically.

### 2. Prepare the database

```bash
docker compose run --rm web bin/rails db:prepare
docker compose run --rm web bin/rails db:seed
```

### 3. Sign in

Visit `/session/new` and pick one of the seeded users (password `password123`). From there you can browse listings, start conversations, finish a deal, and leave ratings.

## Working Locally

Common commands:

```bash
# Run migrations
docker compose run --rm web bin/rails db:migrate

# Open a Rails console
docker compose run --rm web bin/rails console

# Rebuild Tailwind output manually (normally handled by bin/dev)
docker compose run --rm web bin/rails tailwindcss:build
```

Hotwire/Turbo Streams work out of the box when accessed via http://localhost:3000 because the dev server keeps Action Cable in-process.

## Supabase Integration

- The `supabase-db` service runs Postgres with the extensions expected by the platform.
- The `supabase-api` service runs PostgREST, making the same tables available via REST (`/rest/v1/...`).
- You can point a Supabase project or external client to `http://localhost:8000` using the provided anon/service keys for prototyping.

Future work (see `ROADMAP.md`) includes syncing chat transcripts to Supabase storage and wiring Supabase Auth for password-less login.

## Testing

No automated tests are bundled yet. Focus has been on the MVP experience; see the roadmap for suggested test coverage.

## License

MIT - adapt freely for your project or product experiments.
