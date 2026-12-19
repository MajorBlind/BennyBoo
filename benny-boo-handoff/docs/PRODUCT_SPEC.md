# Product spec (v1, locked)

Interactive wireframes in light and dark: https://claude.ai/artifact/8SGwhdD2TDEZDeknm3X8Xd
Wireframe values in `[brackets]` are placeholders for real data. Example numbers in the calculator are illustrations, not dosing advice.

## Goal

One place to answer: what does Benny's tank need, and what are its reference numbers (size, water change amount, conditioner drops for a volume).

## Platforms

Ubuntu (primary dev machine) and macOS first. Mobile later, so keep layout code responsive and avoid desktop-only assumptions in the data and logic layers.

## v1 features

| Area | Included |
|---|---|
| Account and sync | Email + password sign-in, local-first sync, sync status indicator, "use without an account" mode |
| Home | Benny card, tank card, water change status card, quick tools |
| Benny | Profile form: name, type, sex, date acquired, diet, notes, photo |
| Tank | Nominal size, actual water volume, usual water change %, water source, conditioner product and label dose, equipment list |
| Calculator | Conditioner dose calculator, water change calculator, saved conditioner profiles |
| Water changes | Log form, history list with edit and soft delete, last and next-due status |
| Settings | Theme, units, dose rounding, default conditioner, water change interval, account, export, import |

## Still v2 (greyed placeholders only)

Health log, photo timeline, feeding schedule and log, reminders with notifications, water test log with charts and alert ranges.

## Screens

### Shell
- Left sidebar (232 px): Home, Benny, Tank, Calculator, Water changes. A "Coming in v2" group with Health log, Feeding, Reminders (disabled, "v2" chip). At the bottom: Settings, sync pill, theme toggle.
- Theme toggle is also in Settings (Light, Dark, System). The choice persists.

### Home
- Benny summary card (name, type, with-you-since, diet) linking to Benny.
- Tank summary card (size, actual volume, conditioner) linking to Tank.
- **Water change status card**: Last water change, Next due, buttons "Log water change" and "Set interval".
- Quick tools: Conditioner dose, Water change (both open Calculator).
- v2 placeholder cards: Health log, Feeding, Reminders.

### Benny
Form with Save and Cancel. Photo slot with "Add photo". v2 stubs: Health log, Photo timeline.

### Tank
- Size and water: nominal gallons, actual water volume, usual water change %, water source.
- Conditioner: product name and label dose (drops, per volume, unit).
- Equipment list with "Add equipment".
- Buttons: Save changes, Open calculator, Water change history.
- v2 stub: Water tests.

### Calculator
**Conditioner dose**
1. Pick a saved conditioner profile (or "New profile").
2. Enter the label dose: drops, per volume, unit (gal, L, mL, fl oz).
3. Enter the volume of water being added and its unit.
4. Result: whole drops (rounded per setting), plus the exact value, plus the formula.

$$\text{drops} = \frac{d_{\text{label}}}{V_{\text{label}}} \times V_{\text{new}}$$

Convert both volumes to mL first, then divide. mL per unit: gal = 3785.41, L = 1000, mL = 1, fl oz = 29.5735 (US).

Rules:
- Valid when label drops >= 0, label volume > 0, water to add >= 0. Otherwise show "Enter the label dose and the water volume to see drops."
- Round up with a tiny tolerance (`ceil(x - 1e-9)`) so 4.0000000001 does not become 5.
- Show a reminder to check the result against the bottle.
- "Save to conditioner profile" stores the label dose entered in step 2.

**Water change**
- Inputs: water in tank (gal), change percent.
- Result: gallons to replace, and liters.

$$\text{gallons} = V_{\text{tank}} \times \frac{p}{100}$$

- Valid when tank > 0 and 0 <= p <= 100.
- Buttons: "Use this volume in the dose calculator" (fills step 3), "Log this water change" (opens the log form prefilled).

### Water changes
- Status card (same data as Home).
- **Log form**: date and time (default now), gallons removed, water in tank (default from Tank, actual volume if set), percent changed (read-only, computed), conditioner (profile), drops dosed, notes. Buttons: Save, Cancel. "Calculate drops" opens Calculator.
- **History** table: date, removed, percent, drops, notes, Edit. "Export CSV". Delete is a soft delete and syncs.

### Settings
- Preferences: Theme (Light, Dark, System), default units (gal or L), dose rounding (Round up or Nearest), default conditioner.
- Water change schedule: interval in days. **Empty by default.** Shows a suggestion box: "Every 7 days" (one tap) and "Every 4 days (twice weekly)". Care guides for a heated, filtered 3-gallon tank commonly suggest roughly 25 to 30 percent weekly, or smaller changes twice a week. These are hobbyist sources, so present as a starting point, not a rule.
- Account and sync: signed-in email, status, Sync now, Sign out, link to all sync states.
- Backup and restore: Export everything (JSON), Export water changes (CSV), Import backup.

### Sign-in
Tabs: Sign in, Create account. Email + password only. "Use without an account" keeps everything on this device. Sign in later to start syncing.

### Sync status (sidebar pill and Settings)
Each state differs by icon and text, not only color.

| State | Text | Meaning |
|---|---|---|
| Synced | Synced - [time] | Up to date |
| Syncing | Syncing... | Push and pull in progress. Runs on launch, after saves, and on an interval while open |
| Offline | Offline - [n] pending | No connection. Changes are saved locally and queued |
| Can't reach server | Can't reach server | Online but the server does not respond (for example a paused free Supabase project). Actions: Try again, Export a backup, How to resume the project |

## Water change status logic

- **Last water change**: newest non-deleted entry by `changed_at`. None -> "None logged yet" with "Log your first one to start tracking".
- **Next due** = last change + interval days, in the local calendar. Interval empty -> "Not set" with "Choose an interval in Settings".
- If today is after the due date -> "Overdue by N days". If today is the due date -> "Due today".
- These are visible statuses only. No notifications in v1.

## Export and import

- **Export JSON**: one file with `format_version`, `exported_at`, and every table's non-deleted rows (deleted rows are included with their `deleted_at` so deletions survive a restore). Format in @DATA_MODEL.md.
- **Export CSV**: water changes only, one row per entry, local time and UTC columns.
- **Import**: adds records whose ids are missing. If an id already exists, ask before replacing (show which side is newer). Importing the same file twice must not duplicate anything.
- Supabase's free tier can pause idle projects, so a working backup path is a real safety net, not a nicety.

## Accessibility and polish

- Minimum 44 px tap targets. Visible focus ring on every interactive element.
- Never rely on color alone (sync states, overdue status).
- Text contrast AA in both themes (palettes in @DESIGN_TOKENS.md were chosen for this).
- Empty states for every list and status.

## Open questions

1. **Photos and sync.** Photos are local-only in v1 unless we sync them through Supabase Storage. Decide in step 8.
2. **Multiple tanks or fish.** The data model supports it (tank_id on fish and water changes), but v1 UI assumes one tank and one fish.
