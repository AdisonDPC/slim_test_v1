# slim_test_v1
Slim_Test_V1

## 🔧 Maintenance & Dependencies

> Last update: 2026-11-20

- **Reinstall from scratch (inside Docker):** `bash Shell/Unix/Update.sh` — backs up `composer.json` / `composer.lock` and reinstalls every package with `:^N` of its current major (`-W`), then runs `composer audit` (report only).
- **Development server:** `composer serve` starts PHP's built-in server on `0.0.0.0:8000` (docroot `public/`) with 4 workers (`PHP_CLI_SERVER_WORKERS=4`), `memory_limit=256M` and `max_execution_time=60`. It is meant for development only; production uses NGiNX + PHP-FPM.
- **Credentials (GitHub repository):** the tracked `.env*` files only hold the local test database credentials, and `Shell/Unix/Update.sh` has no user/password variables (unlike the private V2 scripts). Never commit real credentials here.
- **Errors:** HTTP errors (404, 405…) answer with their real status code and the app error pages, also in development with Whoops (`app/Middleware/kernel.php`, `app/Exception/Handler/HTML_Error_Handler.php`); any other exception still goes to Whoops / the 500 page.
- **Database routes:** the `db` service uses `App\Provider\DB\DB_Provider` and `Phrases_Controller` only reads the phrases file with the `txt` driver; `/phrases/*`, `/pokemon/*` and `/user/*` work with the `mysql`, `json` and `txt` drivers (each answers "Not … driver" when it does not apply). After updating `composer.lock`, run `composer install` inside Docker.
- **License:** MIT (`LICENSE`), now also declared in `composer.json` (`"license": "MIT"`), so `composer validate` no longer warns about it.
- **Change log:** see `docs/AI/history/ADPC_Conversational_Log_{EN,ES}_V1.2.0.md`.
