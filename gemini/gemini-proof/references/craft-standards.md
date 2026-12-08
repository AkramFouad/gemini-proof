# Craft Standards

> Part of **gemini-proof v1.0** by AKRAM-FOUAD

Working is the baseline; deliverables should also look deliberate and production-ready. In an existing project, match its established conventions and design system first. Use these standards for new projects or where no system exists.

## Code Craft

- **Organize by responsibility:** Keep entry points thin. Place core logic in small, pure, testable functions; push side effects (network, storage, DOM, filesystem) to the edges.
- **Domain naming:** Name symbols after domain concepts (`invoiceTotal`, `reservedSeats`), never `data`, `tmp`, `res2`, or `handleClick2`.
- **No magic values:** Centralize constants and config at the top of the file or in a dedicated config module, commenting non-obvious constraints.
- **Flat, short functions:** Aim for ~30 lines or fewer; prefer early returns over deep nesting.
- **Validate at boundaries:** Check inputs where they enter. Return user-friendly error messages paired with developer diagnostics; never swallow errors.
- **Intentful comments:** Start files with a one-line purpose comment; explain *why*, not *what*.
- **Consistent formatting:** Use the project's linter/formatter, or establish one clean style across a new project.

## New Project Structure

- **Conventional layout:** `README.md`, `src/` (or framework standard), `tests/`, separated config, `.env.example` (if secrets exist), and `.gitignore`.
- **README answers 4 questions:** What it is, how to run it, how to test it, and where key files live.
- **Single-command ergonomics:** One command to run, one to test, both verified from a clean start.
- **Real sample data:** First run displays meaningful domain content, never an empty shell or lorem ipsum.

## Interface & Visual Design

- **Design tokens first** (CSS variables / theme tokens before building screens):
  - **Color:** One neutral scale (background, surface, border, text, muted text), one accent, plus semantic states (success, warning, danger), 5-8 total colors. Body text contrast >= 4.5:1.
  - **Typography:** One heading font and one body font on a fixed scale (e.g., 12 / 14 / 16 / 20 / 28 / 40 px), body line-height ~1.5. For Arabic, use a dedicated Arabic typeface (e.g., IBM Plex Sans Arabic, Cairo, Tajawal) and set `dir="rtl"`.
  - **Spacing & elevation:** 4/8 px spacing grid, one border-radius family, at most 2 shadow levels.
- **Instant visual hierarchy:** One visually dominant primary action per screen. Group related controls, align to a grid, use generous whitespace, and cap readable line length.
- **Complete states:** Design empty (with helpful next step), loading, error (placed next to its cause), and success states.
- **Interactive polish:** Style hover, focus, active, and disabled states. Keep keyboard focus visible. Touch targets >= 44 px.
- **Purposeful motion:** 150-250 ms `ease-out` for feedback and transitions; honor `prefers-reduced-motion`.
- **Responsive check:** Inspect at 375 px, 768 px, and 1280 px with zero horizontal overflow or overlapping elements.
- **Avoid raw defaults:** No unstyled browser controls, default blue links, filler copy, or emojis used as UI icons (use one consistent inline SVG icon set).
- **Finish test:** Review desktop and mobile screenshots and verify it looks like a shipped product before reporting done.
