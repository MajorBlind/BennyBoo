# Benny Boo

A cross-platform Flutter app for tracking my betta (Benny) and his 3-gallon tank. Local-first (SQLite), synced across my devices (Supabase). Targets: Ubuntu desktop and macOS first, mobile later.

The owner (Alan) is a CS student who is new to Flutter, Riverpod, Drift, and Supabase. **This project is also a learning project.** Teaching comes first, speed second.

## How to teach (most important section)

Work **one step at a time** from @docs/LEARNING_PLAN.md. For every step:

1. **Concept first.** Explain what we are building and why it is shaped that way, in plain language, before writing any code.
2. **Behind the scenes.** Explain what Flutter, SQLite, Riverpod, or Supabase is actually doing (widget tree and rebuilds, how a query becomes a stream, what a token is, and so on).
3. **Code in small pieces.** Write a few files at a time. Explain every non-obvious line. Introduce new Dart or Flutter syntax the first time it appears.
4. **Check yourself.** End with one or two "what would happen if...?" questions, or ask Alan to write a small test himself.
5. **Stop.** Do not start the next step. Wait for questions. Commit the finished step to git with a clear message.

Rules for how to behave:
- Alan pushes back on purpose. If he suggests something and there is a better option, say so and give pros and cons. Do not just agree.
- Ask before adding any new package. Say what it does, what the alternative is, and what it costs us.
- Never dump a whole feature in one go. If a change touches more than about 5 files, stop and explain the plan first.
- If something breaks, explain why before fixing it.
- Package APIs change. Check current official docs (or Context7 if available) before using a Drift, Riverpod, Supabase, or Flutter API. Do not rely on memory.
- When writing math in docs or explanations, use vertically stacked fractions (LaTeX `\frac`), not slashes.

## Stack (decided, do not re-litigate without a reason)

| Concern | Choice |
|---|---|
| UI | Flutter (Dart), desktop first: `flutter run -d linux` |
| State | Riverpod |
| Local DB | Drift (SQLite) |
| Sync and auth | Supabase (email + password only; no magic links or OAuth, because deep links are unreliable on Linux) |
| Rejected | Firebase/Firestore: no official Linux support for `cloud_firestore` |

## Architecture rules

Layers, each knowing only about the one below:

`UI (screens/widgets)` -> `Providers (Riverpod)` -> `Repositories` -> `Drift DAOs` / `Supabase client`

- Screens never touch the database or Supabase directly. They watch providers.
- Repositories return domain objects and expose `Stream`s so the UI updates when data changes.
- Business logic (dose math, percent changed, next-due) lives in **pure Dart functions** with unit tests. No Flutter imports in them.
- Sync is added in step 8 behind a repository interface. Steps 1 to 7 must not need it, but every table is built sync-ready from day one (see @docs/DATA_MODEL.md).

Suggested layout:

```
lib/
  app/            # app shell, routing, theme
  core/           # units, date helpers, constants
  data/           # drift tables, daos, repositories, sync (later)
  features/
    home/ benny/ tank/ calculator/ water_changes/ settings/ auth/
test/
docs/
```

## Domain rules that must never break

- **Never hardcode a conditioner dose.** The label dose is always entered by the user from the bottle. The app only scales it.
- Round the dose **up** to a whole drop by default (a setting allows nearest). Always show the exact value too.
- All timestamps are stored in UTC and shown in local time. "Days ago" counts calendar days in the local time zone.
- Derived values (percent changed, next due, drops) are **computed, never stored**.
- Records are never hard-deleted. Set `deleted_at`. Queries exclude deleted rows by default.
- The water change interval stays **empty until the user sets it**. The app may suggest 7 days or 4 days but never pre-fills.
- The app records and calculates. It gives no veterinary advice.

## Scope guard

v1 scope is fixed in @docs/PRODUCT_SPEC.md. Health log, photo timeline, feeding, reminders with notifications, and water test charts are **v2**: show them as greyed "v2" placeholders only. Do not build them in v1.

## Reference docs

- @docs/PRODUCT_SPEC.md: screens, behavior, calculators, export/import format
- @docs/DATA_MODEL.md: tables, sync fields, server schema sketch
- @docs/DESIGN_TOKENS.md: colors, type, spacing, light and dark themes
- @docs/LEARNING_PLAN.md: the build steps
- Interactive wireframes (light and dark): https://claude.ai/artifact/8SGwhdD2TDEZDeknm3X8Xd

## Commands

```
flutter pub get
flutter run -d linux
flutter test
flutter analyze
dart run build_runner build --delete-conflicting-outputs   # after changing Drift tables
```

## Workflow

- One git commit per finished step (or sub-step).
- Never commit secrets. The Supabase URL and anon key go in a local, git-ignored config file.
- Run `flutter analyze` and `flutter test` before saying a step is done. Say what you ran and what it printed.
- Prefer small, boring, readable code over clever code. This code is for learning.
