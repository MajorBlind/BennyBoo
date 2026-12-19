# Learning plan

Ten steps. Each step follows the loop in CLAUDE.md: concept, behind the scenes, small code, check yourself, stop. Steps 1 to 6 work fully offline on one device. Sync is deliberately last, but the tables are built sync-ready from step 3.

## Step 0: Environment (before any code)

- Claude Code installed and signed in (Ubuntu 20.04+, 4 GB+ RAM).
- Flutter SDK installed. `flutter doctor` is clean for Linux desktop. Reading its output is the first lesson: it lists exactly what Flutter needs from the OS.
- A Git repo with this handoff folder committed.
- Output style set to Explanatory (`/config`, then Output style), then `/context` run to confirm CLAUDE.md is loaded.
- No Supabase account yet. That comes in step 7.

## Step 1: Project, app shell, themes

**Build:** `flutter create`, folder structure, Riverpod setup, the sidebar shell with placeholder pages, light and dark themes from @DESIGN_TOKENS.md, theme toggle.
**Behind the scenes:** how Flutter draws its own pixels on Linux, the widget tree, why widgets are cheap and immutable, how a rebuild is diffed, how `ThemeData` cascades, what a provider is.
**Done when:** the window opens, navigation works, the toggle flips every screen at once.
**Check yourself:** Why does changing one theme value restyle every widget? What happens to the tree when a provider's value changes?

## Step 2: Calculator logic and screen

**Build:** unit conversion, dose and water change functions as pure Dart, unit tests, then the Calculator screen.
**Behind the scenes:** pure functions and why they test easily, floating point error, why we convert to mL first, why rounding uses a tolerance, text input and validation.
**Done when:** the test cases in @PRODUCT_SPEC.md pass and the screen matches the wireframe.
**Check yourself:** Write a test where the exact answer is 4.0000000001. What should the round-up return, and why?

## Step 3: Local database and repositories

**Build:** Drift tables from @DATA_MODEL.md, code generation, DAOs, repositories, providers that expose streams.
**Behind the scenes:** how SQLite stores a table in a single file, what code generation produces and why, why the UI never talks to the database, how a query becomes a stream.
**Done when:** a test inserts, updates, soft-deletes, and reads rows through a repository.
**Check yourself:** Why UUID ids instead of 1, 2, 3? What would break if we hard-deleted a row?

## Step 4: Benny and Tank screens on real data

**Build:** forms, validation, save and cancel, equipment list, conditioner profiles.
**Behind the scenes:** form state, controllers, how a saved change flows database -> stream -> provider -> widget.
**Done when:** data survives closing and reopening the app.
**Check yourself:** Where does "actual water volume" get used later, and what happens if it is empty?

## Step 5: Water changes and Home status

**Build:** log form with computed percent, history list, last and next-due status, empty states, calculator hand-offs.
**Behind the scenes:** dates, UTC versus local time, calendar-day math, derived state (computed, never stored), why we snapshot the tank volume on each entry.
**Done when:** logging a change updates Home immediately, including the overdue state when the interval is set.
**Check yourself:** A change was logged at 11:30 pm. What does "1 day ago" mean at 12:30 am?

## Step 6: Settings

**Build:** theme mode (including System), units, rounding, default conditioner, interval with the one-tap suggestions.
**Behind the scenes:** where preferences live, how a settings change reaches every screen, why the interval is nullable.
**Done when:** every setting changes behavior and persists.

## Step 7: Auth and Supabase tables

**Build:** Supabase project, tables, RLS policies, the sign-in screen, session persistence.
**Behind the scenes:** what the anon key is and why it is safe only with RLS, how sign-in tokens are stored and refreshed, how to test that a second account cannot read the first account's rows.
**Done when:** you can sign in on two devices, and the isolation test passes.

## Step 8: Sync engine

**Build:** outbox, push, pull with the server cursor, conflict rule, status indicator states, sync on launch.
**Behind the scenes:** why a queue makes offline and paused-project cases safe, why the cursor is server-stamped, what last-write-wins can lose.
**Done when:** edits on Ubuntu show up on the MacBook, and an edit made offline syncs when back online.
**Decide here:** whether photos sync through Supabase Storage.

## Step 9: Export and import

**Build:** JSON and CSV export, import with merge-by-id, idempotency tests.
**Behind the scenes:** serialization, why importing twice must not duplicate, version fields.
**Done when:** export, wipe, import restores everything, and a second import changes nothing.

## Step 10: Packaging

**Build:** release builds for Ubuntu and macOS, app icon, and a written list of what changes for mobile.
**Behind the scenes:** what a release build does differently from debug, signing, what mobile adds (permissions, layout, background limits).
