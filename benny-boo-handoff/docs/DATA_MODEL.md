# Data model

Local database: SQLite through Drift. Server: Supabase Postgres. Every synced table is shaped to work in both.

## Rules for every synced table

| Column | Type | Purpose |
|---|---|---|
| `id` | UUID (text locally, `uuid` on the server) | Generated on the device. Never auto-increment: two devices would collide |
| `created_at` | UTC datetime | When the record was created |
| `updated_at` | UTC datetime | Set by the app on every edit. Used to pick a winner in a conflict |
| `deleted_at` | UTC datetime, nullable | Soft delete. A deleted row is hidden, not removed, so the deletion can sync |

Server-only extra columns:
- `user_id uuid` default `auth.uid()`: who owns the row. Row-level security (RLS) limits every query to the signed-in user.
- `server_updated_at timestamptz` default `now()`, refreshed by a trigger on every write. This is the **pull cursor** (see Sync design).

All timestamps are UTC. Convert to local time only when displaying.

## Tables

### tanks
| Column | Type | Notes |
|---|---|---|
| name | text | e.g. "Benny's tank" |
| nominal_gallons | real | Label size, e.g. 3 |
| actual_gallons | real, nullable | Measured water volume after substrate and decor |
| water_source | text | e.g. "Tap water, conditioned" |
| notes | text, nullable | |

### fish
| Column | Type | Notes |
|---|---|---|
| tank_id | UUID | -> tanks.id |
| name | text | |
| fish_type | text | e.g. "Double tail betta" |
| sex | text, nullable | |
| acquired_on | date, nullable | Date only, no time zone |
| diet | text, nullable | |
| notes | text, nullable | |
| photo_path | text, nullable | Local file path in v1 |

### equipment
| Column | Type | Notes |
|---|---|---|
| tank_id | UUID | -> tanks.id |
| name | text | e.g. "Heater and thermometer" |
| sort_order | integer | |

### conditioners (saved label doses)
| Column | Type | Notes |
|---|---|---|
| name | text | e.g. product name |
| label_drops | real | Drops printed on the bottle |
| label_volume | real | The volume that dose treats |
| label_unit | text | `gal`, `L`, `mL`, or `floz` |

The app ships with **no** preset doses. The user enters them from the bottle.

### water_changes
| Column | Type | Notes |
|---|---|---|
| tank_id | UUID | -> tanks.id |
| changed_at | UTC datetime | When the change happened |
| gallons_removed | real | |
| tank_gallons_at_change | real | **Snapshot** of the water volume at that time, so an old entry's percent stays correct if the tank volume is edited later |
| conditioner_id | UUID, nullable | -> conditioners.id |
| conditioner_name | text, nullable | Snapshot of the name, so history reads correctly if the profile is renamed or deleted |
| drops_dosed | integer, nullable | |
| notes | text, nullable | |

Percent changed is **derived**: gallons_removed / tank_gallons_at_change x 100. Not stored.

### app_settings (one row per user)
| Column | Type | Notes |
|---|---|---|
| theme_mode | text | `light`, `dark`, `system` |
| default_units | text | `gal` or `L` |
| dose_rounding | text | `up` or `nearest` |
| default_conditioner_id | UUID, nullable | |
| water_change_interval_days | integer, nullable | **Null until the user sets it** |

Decision to revisit: theme and units are really per-device preferences. If they should differ between laptop and phone, move those two to local-only storage and sync the rest. Default for v1: sync all.

### sync_outbox (local only, never uploaded)
| Column | Type | Notes |
|---|---|---|
| id | integer, auto | Local ordering is fine here |
| table_name | text | |
| record_id | UUID | |
| operation | text | `upsert` (a soft delete is also an upsert with `deleted_at` set) |
| queued_at | UTC datetime | |
| attempts | integer | For backoff |

### sync_state (local only)
| Column | Type | Notes |
|---|---|---|
| table_name | text | |
| last_pulled_server_updated_at | UTC datetime, nullable | Pull cursor per table |

## Derived values (computed in pure Dart, never stored)

- Percent changed = `gallons_removed / tank_gallons_at_change * 100`
- Days since last change = local calendar days between today and the newest non-deleted `changed_at`
- Next due = last change date + `water_change_interval_days`
- Drops = dose formula in @PRODUCT_SPEC.md

## Sync design (built in step 8)

**Local-first.** The UI reads and writes only the local database. A background sync moves data to and from Supabase.

**Push.** Every local write also inserts a row in `sync_outbox`. The sync loop sends queued rows to Supabase as upserts, in order, and removes each outbox row after the server confirms. If offline or the server is unreachable, rows stay queued. This is also what makes a paused Supabase project survivable.

**Pull.** For each table, ask the server for rows where `server_updated_at` > the saved cursor, apply them locally, then advance the cursor.

**Why a server-side cursor.** If the cursor used the device's own `updated_at`, a device with a slow clock could push a row that sorts *before* another device's cursor, and that device would never see it. `server_updated_at` is stamped by the server, so it always moves forward.

**Conflicts.** Same row edited on two devices: last write wins, comparing the app-set `updated_at`. For single-user data that is acceptable. Known weakness: a badly wrong device clock can win unfairly. Revisit if it ever causes a problem.

**Deletes.** A delete is an edit that sets `deleted_at`, so it syncs like any other change. Nothing is ever hard-deleted in v1.

**Sync triggers.** App launch (this also counts as activity that helps keep a free Supabase project from pausing), after a local save, and on a timer while the app is open.

**Signed out.** Everything still works locally. On first sign-in, local rows are pushed up.

## Server schema sketch (Supabase)

This is a sketch for step 7. Verify the syntax against current Supabase docs before running it.

```sql
create table public.water_changes (
  id uuid primary key,
  user_id uuid not null default auth.uid() references auth.users(id),
  tank_id uuid not null,
  changed_at timestamptz not null,
  gallons_removed numeric not null,
  tank_gallons_at_change numeric not null,
  conditioner_id uuid,
  conditioner_name text,
  drops_dosed integer,
  notes text,
  created_at timestamptz not null,
  updated_at timestamptz not null,
  deleted_at timestamptz,
  server_updated_at timestamptz not null default now()
);

alter table public.water_changes enable row level security;

create policy "owner reads and writes own rows"
  on public.water_changes
  for all
  using (user_id = auth.uid())
  with check (user_id = auth.uid());

-- plus: a trigger that sets server_updated_at = now() on every insert/update,
-- and an index on (user_id, server_updated_at).
```

Repeat the same pattern for every synced table. The Supabase anon key is safe to ship in the app **only because** RLS is on for every table. Verify this with a test using a second account.

## Export file format (JSON)

```json
{
  "format_version": 1,
  "exported_at": "2026-12-18T12:00:00Z",
  "tables": {
    "tanks": [ { "id": "...", "name": "...", "updated_at": "...", "deleted_at": null } ],
    "fish": [],
    "equipment": [],
    "conditioners": [],
    "water_changes": [],
    "app_settings": []
  }
}
```

Import rules: unknown `format_version` -> refuse with a clear message. Insert rows whose id is missing locally. If the id exists, compare `updated_at` and ask before replacing. Never import `sync_outbox` or `sync_state`.
