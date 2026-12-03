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

This local-only credential belongs to the disposable lab container. Never point
`LAB_DATABASE_URL` at a class project or shared database. Keep the same shell
open, or activate the environment and export the variable again in a new shell.
After the lab, stop this repo's service with `docker compose down`.


```bash
python -m pytest -q
dbt build --profiles-dir .
```

`dbt build` loads the checked-in seed CSV into the disposable PostgreSQL database,
creates `stg_rain`, and runs its tests. The synthetic `rain_mm` field is required
and zero is a real measurement. Do not bypass a check or change the seed. A bad
model is deliberate. Inspect the first failing step, trace it to the model, and
rerun both commands with the same inputs. See the course assignment for evidence.
