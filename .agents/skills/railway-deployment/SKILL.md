---
name: railway-deployment
description: Configure, verify, and troubleshoot Railway deployments of this Laravel Rust starter, including the Docker image, private service references, migrations, secrets, and worker settings.
---

# Railway deployment

Read [the template setup](../../../docs/railway-template.md) and `Dockerfile` before changing deploy settings. The Railway template owns the service graph; the Dockerfile owns the build and web command.

- Use the same source revision for web and worker. Web binds to Railway's `PORT` and gets the HTTPS domain and `/up` health check. Worker runs `./laravel-app queue:work` without an HTTP endpoint.
- Run `./laravel-app migrate --force --no-interaction` in the web pre-deploy step. Use additive migrations first when an old release or queued job could still depend on the old schema.
- Reference private `DATABASE_URL` and `REDIS_URL`. Generate the app key once per installation and reference it from the worker. Never print real connection URLs or keys in logs or commit them.
- Identify which stage failed: build, pre-deploy, web health check, or worker. For a blank page, inspect the Vite manifest and asset requests. For a healthy web endpoint with broken jobs, check worker logs and compare its Redis connection and queue name with the web service.
