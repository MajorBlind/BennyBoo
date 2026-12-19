# Design tokens

Taken from the approved wireframes: https://claude.ai/artifact/8SGwhdD2TDEZDeknm3X8Xd
Two themes: **Clean aquatic** (light) and **Deep navy** (dark). Widgets must never hardcode colors. They ask the current theme.

## Colors

| Token | Light | Dark | Used for |
|---|---|---|---|
| bg | `#F1F8F9` | `#0A1822` | App background, input fill |
| surface | `#FFFFFF` | `#10263A` | Cards, buttons |
| surface2 | `#E3F1F4` | `#173350` | Hover, tiles |
| side | `#FFFFFF` | `#0D2032` | Sidebar background |
| border | `#C3DCE2` | `#2A4D6B` | Card and input borders, dividers |
| text | `#0F2A33` | `#E7F3F6` | Primary text |
| muted | `#466671` | `#A3BAC4` | Secondary text, labels |
| accent | `#0B7A85` | `#4FD1C5` | Links, primary buttons, icons, selected state |
| onAccent | `#FFFFFF` | `#062229` | Text on accent |
| accentSoft | `#D4EEF1` | `#15414A` | Selected nav, result boxes, avatar backgrounds |
| warn | `#8A4B00` | `#FFC98A` | Warning text and icon |
| warnSoft | `#FCEBD3` | `#4A3315` | Warning background ("Can't reach server") |

Flutter mapping: standard slots go in `ColorScheme`. Tokens that `ColorScheme` has no slot for (surface2, accentSoft, warn, warnSoft) go in a `ThemeExtension`. Step 1 teaches how.

## Typography

Font: **Manrope** (weights 500, 600, 700, 800). Bundle it in the app. Do not fetch it at runtime.

| Role | Size | Weight |
|---|---|---|
| Page title | 34 | 800 |
| Card heading (e.g. "Benny") | 22 | 800 |
| Big result number | 44 (36 for secondary result) | 800 |
| Status value | 26 | 800 |
| Body and inputs | 15 | 600 |
| Nav, buttons, small body | 14 | 600 to 700 |
| Helper text | 13 | 500 to 600 |
| Label (all caps) | 12 | 700, letter spacing 0.06 em, uppercase, muted |
| Chip | 11 | 700 |

## Spacing, shape, layout

- Spacing steps: 4, 6, 8, 10, 12, 16, 18, 20, 24, 32, 40.
- Radius: card 16, result box 14, button 12, input 10, nav item 10, chip and pill fully round.
- Sidebar width 232. Main content padding 32 vertical, 40 horizontal. Gap between cards 24.
- Card padding 24. Cards have a 1 px `border` and a `surface` fill, no shadows.
- Mobile later: collapse the sidebar into a bottom bar or drawer below roughly 700 px width.

## Components

- **Nav item**: min height 44, icon 20 + label, padding 12. Active: `accentSoft` fill and weight 800. v2 items: muted text with a "v2" chip, not tappable.
- **Button**: min height 44, radius 12, border `border`, fill `surface`. Primary: fill `accent`, text `onAccent`. Small variant: min height 36.
- **Input**: min height 44, radius 10, 1 px `border`, fill `bg`. Focus: 2 px `accent` outline with 1 px offset. Label above in 13 px muted bold.
- **Card**: see above. **Stub card** (v2): transparent, 1.5 px dashed `border`, "v2" chip.
- **Result box**: `accentSoft` fill, radius 14, padding 20 and 24. Label, then big number, then muted explanation.
- **Segmented control**: joined buttons in a bordered, rounded container. Selected: `accent` fill, `onAccent` text.
- **Formula**: numerator over denominator as a stacked fraction, 2 px rule between, 18 px bold. In Flutter, build it with a small `Column` widget rather than a slash.
- **Sync pill**: 8 px dot or state icon + short text, 12 px bold, bordered, radius 10. Warning state uses `warn` and `warnSoft`.
- **Icons**: simple 2 px stroke line icons, `accent` color (muted when disabled).

## Accessibility

- Contrast: text and `muted` text on `bg`, `surface`, and `accentSoft` meet WCAG AA in both themes. Re-check if any value changes.
- 44 px minimum tap target for anything interactive.
- Never use color alone: sync states and overdue status also change icon and wording.
- Add semantic labels for icon-only controls and for the status pill.
- Respect "System" theme mode by following the OS brightness setting.
