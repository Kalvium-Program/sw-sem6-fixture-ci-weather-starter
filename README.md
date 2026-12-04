# Check a rain pipeline change in GitHub Actions

Python 3.12, Git, and Docker Compose v2 for local checks. The supplied workflow
runs on pull requests and can also run on demand. It needs no private secrets.

From the repository root on macOS/Linux or in WSL2 Ubuntu (Windows; enable Docker Desktop's WSL integration):

```bash
python3.12 -m venv .venv
source .venv/bin/activate
python -m pip install -r requirements.txt
docker compose up -d --wait
# dbt uses the local lab settings in profiles.yml
```

Run `docker compose ps` to confirm this repo's `db` service is healthy.
`profiles.yml` defaults to the disposable lab at `127.0.0.1:5546`.
Do not override `LAB_DB_*` settings to use a shared database. If port 5546
is already used by another lab, stop that lab from its own directory first.
After this lab, run `docker compose down` from this repo.

```bash
python -m pytest -q
dbt build --profiles-dir .
```

`dbt build` loads the checked-in seed CSV into the disposable PostgreSQL database,
creates `stg_rain`, and runs its tests. The synthetic `rain_mm` field is required
and zero is a real measurement. Do not bypass a check or change the seed. A bad
model is deliberate. Inspect the first failing step, trace it to the model, and
rerun both commands with the same inputs. See the course assignment for evidence.

Expected on the untouched starter: Pytest `2 passed`; dbt `PASS=4 ERROR=2`
with two failed data tests. After a model-only fix: Pytest `2 passed`;
dbt `PASS=6 ERROR=0`. `tests/assert_stg_rain_matches_seed.sql` compares
expected and actual rows in both directions, including duplicate counts.
It applies because this small exercise requires staging to preserve these
seed rows exactly. This is not a generic rule for all staging models.
