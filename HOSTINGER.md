# Cal.diy on Hostinger (MySQL / MariaDB variant)

This fork runs Cal.diy on Hostinger **Web / Cloud hosting** (e.g. *Cloud Startup*), which offers
Node.js apps and MySQL/MariaDB databases but no PostgreSQL. Everything lives on the
`hostinger-mysql` branch.

## What changed compared to upstream

| Area | Upstream | This fork |
| --- | --- | --- |
| Database | PostgreSQL | MySQL 8 / MariaDB 10.6+ (`provider = "mysql"`) |
| Prisma driver adapter | `@prisma/adapter-pg` | `@prisma/adapter-mariadb` (pure JS, no native engine) |
| Kysely dialect | `PostgresDialect` (`pg`) | `MysqlDialect` (`mysql2`) |
| Migrations | 596 incremental Postgres migrations | 1 MySQL schema migration + 1 default-data migration |
| List columns (`String[]`, enum lists) | native arrays | JSON arrays (`App.categories`, `Webhook.eventTriggers`, `AccessCode.scopes`, `Booking.scheduledJobs`) |
| Case-insensitive search | `mode: "insensitive"` | MySQL `utf8mb4_unicode_ci` collation (case-insensitive by default) |
| Raw SQL | Postgres syntax (`::casts`, `ANY()`, `ILIKE`, JSON helpers) | Rewritten as Prisma queries or portable SQL |
| Insights views/trigger tables | `BookingTimeStatus*`, `BookingDenormalized` | Removed (not used by Cal.diy) |

Conversion helpers are kept in `scripts/hostinger/` so the changes can be re-applied when merging upstream:

- `convert-schema-to-mysql.js` – converts `packages/prisma/schema.prisma`
- `packages/prisma/json-array-filters.ts` – replacements for Postgres list filters / JSON paths

## How deployment works

Building Cal.diy needs ~6–7 GB of RAM, more than a shared-hosting build server offers. So:

1. **GitHub Actions** (`.github/workflows/hostinger-build.yml`) builds the app on every push to
   `hostinger-mysql` (or manually) and force-pushes a ready-to-run bundle to the **`hostinger-dist`** branch.
2. **Hostinger** deploys `hostinger-dist` as a Node.js app. Its `start.js`:
   - applies database migrations with a small pure-JS migrator (`migrate.js`, compatible with
     Prisma's `_prisma_migrations` table),
   - seeds the app store table,
   - starts the Next.js standalone server on `PORT`.

## One-time setup

1. **GitHub**
   - In this fork: *Settings → Actions → General* → allow actions.
   - *Settings → Secrets and variables → Actions → Variables* → add
     `NEXT_PUBLIC_WEBAPP_URL` = `https://cal.rhinonova.com`.
   - Run the **Build Hostinger bundle** workflow (Actions tab → *Run workflow*).
2. **Hostinger hPanel**
   - Create the website / subdomain `cal.rhinonova.com` as a **Node.js app**.
   - Create a MySQL database + user (*Databases → Management*).
   - Connect GitHub (*Websites → Git / Deployments*) and deploy repository `rjazz0/cal.diy`,
     branch **`hostinger-dist`**, framework **Other / Express**, entry file **`start.js`**,
     Node **22**, build script `build`.
   - Environment variables of the Node.js app:

     | Variable | Value |
     | --- | --- |
     | `DATABASE_URL` | `mysql://DB_USER:DB_PASSWORD@127.0.0.1:3306/DB_NAME` (use `127.0.0.1`, URL-encode special characters in the password) |
     | `NEXT_PUBLIC_WEBAPP_URL` | `https://cal.rhinonova.com` |
     | `NEXTAUTH_URL` | `https://cal.rhinonova.com/api/auth` |
     | `NEXTAUTH_SECRET` | output of `openssl rand -base64 32` |
     | `CALENDSO_ENCRYPTION_KEY` | output of `openssl rand -base64 24` (keep it forever: it encrypts credentials) |
     | `NEXT_PUBLIC_LICENSE_CONSENT` | `agree` |
     | `CALCOM_TELEMETRY_DISABLED` | `1` |
     | `DATABASE_CONNECTION_LIMIT` | `5` (optional) |
     | `EMAIL_FROM`, `EMAIL_SERVER_HOST`, `EMAIL_SERVER_PORT`, `EMAIL_SERVER_USER`, `EMAIL_SERVER_PASSWORD` | SMTP settings, e.g. a Hostinger mailbox (`smtp.hostinger.com`, port `465`) |

3. Open `https://cal.rhinonova.com` and follow the setup wizard to create the admin user.

## Cron jobs

Some features (reminders, calendar cache, …) rely on `/api/cron/*` routes. Add Hostinger cron
jobs (*Advanced → Cron Jobs*) that call them, e.g. every 15 minutes:

```sh
curl -s -H "Authorization: $CRON_API_KEY" https://cal.rhinonova.com/api/cron/bookingReminder
```

and set `CRON_API_KEY` in the app's environment variables.

## Local development

```sh
yarn workspace @calcom/prisma db-up      # MariaDB 11 in Docker on port 3307
cp .env.example .env                     # DATABASE_URL already points at it
yarn workspace @calcom/prisma db-deploy  # apply migrations
yarn dev
```

## Known limitations

- Upstream's CI workflows still assume PostgreSQL; only `hostinger-build.yml` is maintained here.
- Upstream PostgreSQL databases are not migrated automatically; this targets fresh installs.
- `apps/api/v2` (the separate NestJS platform API) is not ported; Cal.diy's web app does not need it.
- Indexed text columns are limited to 191 characters (MySQL index limits) except the few known
  long ones (tokens, URLs, calendar ids), which are sized explicitly in `convert-schema-to-mysql.js`.
