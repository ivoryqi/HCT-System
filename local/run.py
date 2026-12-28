#!/usr/bin/env python3
"""Apply the migrations to a real Postgres and run the SQL tests.

This exists because a policy you have not tried to break is a policy you
do not know. It runs outside Supabase, with local/0000_shim.sql standing
in for the auth schema, the roles and auth.uid().

    python3 local/run.py

Exits non-zero on the first failure. Nothing here is needed in
production; it is how the schema is proven before it is pushed.
"""
import subprocess
import sys
from pathlib import Path

import pgserver
from pgserver._commands import POSTGRES_BIN_PATH

ROOT = Path(__file__).resolve().parent.parent
PGDATA = "/tmp/hct-pgdata"
DB = "hct"


def psql(db: str, sql: str, stop: bool = True) -> subprocess.CompletedProcess:
    return subprocess.run(
        [str(POSTGRES_BIN_PATH / "psql"),
         "-h", PGDATA, "-U", "postgres", "-d", db, "-X", "-q",
         "-v", "ON_ERROR_STOP=" + ("1" if stop else "0")],
        input=sql.encode(),
        capture_output=True,
    )


def run_file(db: str, path: Path) -> None:
    res = psql(db, path.read_text())
    if res.returncode != 0:
        sys.stderr.write(f"\nFAILED: {path.name}\n")
        sys.stderr.write(res.stdout.decode()[-4000:])
        sys.stderr.write(res.stderr.decode()[-4000:])
        sys.exit(1)
    print(f"  ok  {path.relative_to(ROOT)}")


def main() -> None:
    pgserver.get_server(PGDATA)          # starts the cluster if it is down

    psql("postgres", f'drop database if exists "{DB}";')
    psql("postgres", f'create database "{DB}";')

    print("schema")
    run_file(DB, ROOT / "local" / "0000_shim.sql")
    for migration in sorted((ROOT / "supabase" / "migrations").glob("*.sql")):
        run_file(DB, migration)
    run_file(DB, ROOT / "local" / "0010_fixtures.sql")

    print("tests")
    for test in sorted((ROOT / "supabase" / "tests").glob("*.sql")):
        run_file(DB, test)

    print("\nall migrations applied, all tests passed")


if __name__ == "__main__":
    main()
