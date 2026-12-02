# Railway template setup

Create a Railway project with the four services below, then choose **Generate Template from Project** in project settings. Its deploy URL provisions the services together. The Dockerfile builds the application; Railway stores the service graph and runtime variables.

## Services

| Name | Source | Settings |
| --- | --- | --- |
| `Postgres` | Railway PostgreSQL service | Keep its data volume and private `DATABASE_URL`. Remove the public TCP proxy if provisioned. |
| `Redis` | Railway Redis service | Keep its data volume and private `REDIS_URL`. Remove the public TCP proxy if provisioned. |
| `Web` | This repository, default branch | Build using the root Dockerfile. Use its default start command, generate a public HTTP domain, and set the health-check path to `/up`. |
| `Worker` | Same repository and branch | Build using the same Dockerfile. Set the start command to `./laravel-app queue:work`. Keep this service private, with no HTTP health check. |

Add PostgreSQL and Redis using Railway's database menu. In the generated template, review every variable and replace copied credentials with template secret functions or references before sharing it.

Set the `Web` pre-deploy command to:

```sh
./laravel-app migrate --force --no-interaction
```

Only `Web` runs migrations. For a live update, old and new web and worker versions may overlap, so use migrations and queued payloads that remain compatible across that window.

## Variables

Set these variables on both application services. Railway service references are case sensitive.

```dotenv
APP_ENV=production
APP_DEBUG=false
DB_CONNECTION=postgres
DATABASE_URL=${{Postgres.DATABASE_URL}}
REDIS_URL=${{Redis.REDIS_URL}}
REDIS_DB=0
REDIS_CACHE_DB=1
SESSION_DRIVER=redis
CACHE_STORE=redis
QUEUE_CONNECTION=redis
INERTIA_SSR=false
LOG_CHANNEL=stderr
```

`REDIS_URL` must be a private URL without a numeric database path. Laravel uses database 0 for sessions and jobs and database 1 for cache. Leave `PORT` to Railway; the image's web command uses it to bind to the right port.

Set `APP_URL` on `Web` to `https://${{RAILWAY_PUBLIC_DOMAIN}}` and on `Worker` to `https://${{Web.RAILWAY_PUBLIC_DOMAIN}}`.

Set `APP_KEY` on `Web` in the **template composer**:

```text
base64:${{secret(42, "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/")}}${{secret(1, "AEIMQUYcgkosw048")}}=
```

The restricted last character gives the 32-byte key canonical Base64 padding. On `Worker`, set `APP_KEY` to `${{Web.APP_KEY}}`. Each new template installation should generate a new key; keep that key stable when redeploying an existing project. If configuring a live project before generating the template, use `cargo run --locked -- key:generate --show` to generate its initial key privately.

## Verify the template before sharing

Deploy the draft template into a fresh test project:

1. Confirm the pre-deploy migration succeeds and the generated HTTPS domain serves `/up`, `/`, and the URLs listed in the page's Vite asset tags.
2. Confirm PostgreSQL has the starter's tables. Write a disposable test row there, redeploy `Web`, and confirm the row is still present.
3. Confirm an Inertia request gets the page payload, a normal request gets HTML, and Redis sees the session in database 0. Open a shell in `Web`, run `./laravel-app queue:smoke fresh-deploy`, and check `Worker` logs for `Queue smoke job processed` with marker `fresh-deploy`.
4. Confirm the public domain is only enabled on `Web`. Copy the deploy URL from the Railway template page and use it for the [Deploy on Railway button](https://docs.railway.com/templates/publish-and-share#deploy-on-railway-button).
