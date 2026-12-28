# HCT

The app: a Flutter front end for the office console and the field
phones, the data layer under it, and the database schema from Phase 0
and 1.

The interface is built to the approved v6 prototype: the tab bar with
the arch indicator, the flat dissolve between tabs, blocks that pop in
as they arrive, light and dark from one token file.

The database is deliberately out of scope for now. The screens render
demo fixtures; the repositories that talk to the project are written
and analysed but not wired.

Built from the HCT build spec (Phases 0 and 1). Where this code and the
spec disagree, the section at the bottom says which and why.


## Phase 1: what is here

The app runs on Windows first and reflows down to a phone. Above 900px it is
a rail of destinations and a wide body; below it, the tab bar and the phone
layout.

Built and working in the app: a sign-in gate, the dashboard (headline,
alerts, the two entry actions, the period figures, the activity feed), the
workers and clients tables with a search and a read-only record sheet, the
change log with its filters, the alerts screen with its needs-action and
resolved split and a local dismiss, the entry hub, and the five forms (new
client, new worker, assign, swap, payment) with their validation.

**Not built, on purpose.** There is no database and no server. The forms
validate and then say, in words, that nothing was recorded. The session is a
local flag and the sign-in screen says so. The rail lists the destinations
that do not exist yet and tags them قريباً rather than accepting a tap that
goes nowhere.

`docs/prototype.html` is a single file that opens from disk with no server
and mirrors what the app does, desktop first with the phone as a second
mode. It is the thing to click through when a Windows build is not to hand.

## Layout

```
supabase/
  migrations/       0001 to 0008, applied in order
  functions/        admin-users: the only place the secret key lives
  tests/            010 to 015, plain SQL, run with ON_ERROR_STOP
local/
  0000_shim.sql     auth schema, roles, auth.uid() for running outside Supabase
  0010_fixtures.sql two accounts for the tests
  run.py            apply everything to a real Postgres and run the tests
app/
  assets/fonts/     IBM Plex Sans Arabic, four weights, bundled
  lib/app/          tokens, theme, motion, strings, format, session
  lib/core/         Failure, Result, the error mapper
  lib/features/     shell, home, workers, clients, more, plus users,
                    audit, settings and auth: domain and data
  lib/widgets/      card, action card, stat tile, person row, chip
  lib/data/demo.dart fixtures for review, replaced when the project lands
  test/             unit tests, and golden renders of four screens
tool/check_rules.sh three rules enforced by grep: colour, duration, Arabic text
```

## Push it

```sh
sh tool/push.sh
```

It pushes `master` to the repo's `main` branch. The token is not in this
repository: the vault copies it into the sandbox as a private file and the
script reads it through a throwaway helper it deletes on exit. Point
`HCT_REPO` or `HCT_TOKEN_FILE` elsewhere to push somewhere else.

## Verify the database

```
pip install pgserver          # a bundled Postgres, no server to manage
python3 local/run.py
```

It creates a fresh database, applies the shim, the eight migrations and
the fixtures, then runs the six test files. It exits non-zero on the
first failure. Output on a clean run:

```
schema
  ok  local/0000_shim.sql
  ok  supabase/migrations/0001_init.sql
  ... 0002 to 0008 ...
tests
  ok  supabase/tests/010_employee_cannot_read_money.sql
  ... 011 to 015 ...
all migrations applied, all tests passed
```

The tests assert, they do not print. Each one raises on failure, so a
green run means the refusal happened, not that a query returned
something.

## Verify the app

```
cd app
flutter pub get
flutter analyze            # clean on Flutter 3.47.9
flutter test               # unit tests plus four golden renders
sh ../tool/check_rules.sh  # colour, duration and Arabic-text rules
```

The goldens are real renders at 390x844 with the real font, written to
`test/goldens/`: home light, home dark, workers, more. Regenerate with
`flutter test --update-goldens` after a deliberate visual change.

Then, with a project and an account:

```
flutter run -d windows \
  --dart-define=SUPABASE_URL=https://<ref>.supabase.co \
  --dart-define=SUPABASE_PUBLISHABLE_KEY=<publishable key>
```

The check page signs in, then reads the users list, the settings row
and the audit page, and prints what came back or which failure it hit.
Delete it when the shell lands.

## What was verified, and how

- All eight migrations apply to a real PostgreSQL 16 with no error.
- All six SQL test files pass, and they bite: replacing the audit
  policy with `using (true)` makes 010 fail with "employee saw 4 audit
  rows".
- `flutter analyze` is clean on Flutter 3.47.9 and Dart 3.13.7, the
  version the plan pins.
- Nine Dart unit tests pass, covering the error mapper, the audit
  filter parameters and the page type.
- The interface renders correctly at phone size, checked by eye in the
  goldens: Arabic right to left, Latin digits, the arch on the active
  tab, the hero card, the stat row and the dark palette.
- `admin-users` typechecks with `tsc --strict` against the real
  `@supabase/supabase-js` types (`npx tsc -p tools-tsconfig.json`).

## What is not verified

- The Windows build. There is no Windows machine here, so the app has
  never been compiled for it, only analyzed.
- Anything that needs a real Supabase project: GoTrue, PostgREST, the
  token hook registration and the Edge Function runtime. The schema
  runs on plain Postgres; the HTTP layer around it has not run at all.
- The signed-in flows end to end, for the same reason.

## Decisions taken while building

### The brand mark is neutral, never crimson

The mark he saw in red was the prototype's desktop logo. He has since said
it sits too close to the danger reds and fights the blue, so the mark is
neutral ink from here: the same colour as body text, on the tint when it
needs a tile. Red is reserved for something that needs acting on, and blue
for something that can be pressed. No screen in the mobile build carries a
mark yet; this is the rule for the first one that does.

### Trend figures carry one colour or none

A percentage up and a count up were green and grey in the prototype. When
the tiles grow trend lines they take the one success colour, and every
change that is good reads the same way, or the lines stay plain. The
current tiles have no trend text, so nothing is inconsistent today.

- `gen_random_uuid()` is used from core Postgres, so the migrations do
  not depend on the pgcrypto extension being installed.
- `list_users()` and `audit_page()` are new since the spec. PostgREST
  cannot read `auth.users`, and the audit count has to come from the
  same query as the page, so both became functions rather than client
  queries.
- `audit_row()` derives the entity id from `id` or `user_id`. The spec
  version read only `id`, which is null for `user_roles`, and the insert
  would have failed on a not-null column. Caught by running it.
- Dart models are plain immutable classes with `fromJson` instead of
  freezed, because code generation needs the SDK and the generated files
  cannot be produced without it. Swapping to freezed later is mechanical.
- `publishableKey` is used instead of `anonKey`, which the SDK has
  deprecated.
- Deactivating an account cannot revoke that user's existing token: the
  admin API can only sign out the caller. The window is closed by a
  short JWT expiry (900s, set per project), and the function returns
  `claimWindowSeconds` so the UI can say so.
- The design tokens and the motion file are not here yet. They belong to
  the UI slice, and `tool/check_rules.sh` already enforces their rules
  for the day they land.
