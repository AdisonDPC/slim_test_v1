# slim_test_v1
Slim_Test_V1

## 🔑 `Shell` script variables (users and password)

The `Shell/Unix` scripts no longer have the password or the users (`USER_ROOT`, `USER_SSH`, `USER_FTP`) written in them: each machine keeps them in `~/.adpc/shell.env`, which never goes to git. Model: `Shell/Unix/shell.env.example`. Guide: `docs/AI/guides/ADPC_Shell_Env_Guide_EN_V1.0.0.md`.

| Where | What to do |
|---|---|
| New Mac or server (once) | `bash Shell/Unix/Init.Shell-Env.sh`: creates `~/.adpc/shell.env` (mode 600), asks for the users and for the password without showing it |
| Change the users or the password, or check | `bash Shell/Unix/Init.Shell-Env.sh --users` / `--password` / `--check` |
| Docker | Nothing: `Init.Docker.sh` uses the defaults (`GROUP` = `www-data`) |
| `Init`, `Clean`, `Backup_SQL` | They need the users; without them they stop with a clear error (`--users` adds them) |
| A value for one run only | `USER_SSH=other bash Shell/Unix/Init.Remote.sh` |

## 🔧 Maintenance & Dependencies

> Last update: 2026-12-01

- **Reinstall from scratch (inside Docker):** `bash Shell/Unix/Update.sh` — backs up `composer.json` / `composer.lock` and reinstalls every package with `:^N` of its current major (`-W`), then runs `composer audit` (report only).
- **Docker start-up:** on every container start, `Shell/Unix/Init.Docker.sh` runs `composer install` (`vendor` in sync with `composer.lock`) and `composer run-script env-dev` (this project does not use npm).
- **Docker container:** `adpc_nginx_php_48` in `Docker_NGiNX_PHP_V1/Run/Run_Custom_01.sh` (`site.30.docker.com`, since 2026-12-01): HTTP `8328`, HTTPS `4473` (this project does not use Vite). In `.env` / `.env.dev`, `APP_URL=http://site-slim-test-01.localhost`.
- **Development server:** `composer serve` starts PHP's built-in server on `0.0.0.0:8000` (docroot `public/`) with 4 workers (`PHP_CLI_SERVER_WORKERS=4`), `memory_limit=256M` and `max_execution_time=60`. It is meant for development only; production uses NGiNX + PHP-FPM.
- **Credentials (GitHub repository):** the tracked `.env*` files only hold the local test database credentials, and the `Shell/Unix` scripts have no user names or password written in them (`~/.adpc/shell.env`, see "`Shell` script variables"). Never commit real credentials here.
- **Errors:** HTTP errors (404, 405…) answer with their real status code and the app error pages, also in development with Whoops (`app/Middleware/kernel.php`, `app/Exception/Handler/HTML_Error_Handler.php`); any other exception still goes to Whoops / the 500 page.
- **Database routes:** the `db` service uses `App\Provider\DB\DB_Provider` and `Phrases_Controller` only reads the phrases file with the `txt` driver; `/phrases/*`, `/pokemon/*` and `/user/*` work with the `mysql`, `json` and `txt` drivers (each answers "Not … driver" when it does not apply). After updating `composer.lock`, run `composer install` inside Docker.
- **License:** MIT (`LICENSE`), now also declared in `composer.json` (`"license": "MIT"`), so `composer validate` no longer warns about it.
- **Change log:** see `docs/AI/history/ADPC_Conversational_Log_{EN,ES}_V1.4.0.md`.
