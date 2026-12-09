<div align="center">

![HandleVault No. 5 Education & Teaching Dial](assets/shiny-robot.svg)

# HandleVault · No. 5 Education & Teaching Dial (`edudial`)

**A tactile, local-first double-wheel pacing dial built for educators, instructors, and academic coordinators.**

[![Open Live View](https://img.shields.io/badge/Open_Live_View-handlevault--official.github.io%2Fshiny--robot-166534?style=for-the-badge&logo=githubpages&logoColor=white)](https://handlevault-official.github.io/shiny-robot/)
[![License: MIT](https://img.shields.io/badge/License-MIT-0f766e?style=for-the-badge)](LICENSE)
[![Local-First](https://img.shields.io/badge/Storage-localStorage_Only-4338ca?style=for-the-badge)](#local-first-architecture)

**[🚀 Open Live View → https://handlevault-official.github.io/shiny-robot/](https://handlevault-official.github.io/shiny-robot/)**

</div>

---

## Visual Overview

![edudial Hero Showcase](assets/edudial-hero-banner.jpg)

`edudial` (`shiny-robot`) turns backward-planned teaching schedules into a single tactile rotary interface. Spin the **outer stage dial** to lock your target class, exam, grading release, or term milestone date, and rotate the **inner checkpoint ring** (or slide the buffer bar) to shift prep and grading windows by `-7d` to `+14d` in real time.

---

## Four Teaching & Academic Pacing Modes

![edudial Modes Preview](assets/edudial-modes-preview.jpg)

| Mode | Profiles | Default Anchor | Computed Checkpoints |
| :--- | :--- | :--- | :--- |
| **01 Lesson Prep** | `Weekly Lesson`, `Full Module` | `+5d` from today | Lesson/Module Prep, Worksheets & Rubric Ready, Class/Module Session, Grading & Feedback Window |
| **02 Class & Exam** | `Quiz / Project`, `Term Exam` | `+7d` from today | Lesson Prep & Study Guide, Class Review & Q&A, Class/Assessment Date, Grading & Feedback Due |
| **03 Grading Window** | `Fast Turnaround`, `Detailed Critique` | `+6d` from today | Submission Cutoff & Prep, Grading & Feedback Window, Feedback & Score Release, Term Milestone Check |
| **04 Term Milestone** | `Midterm Gate`, `End of Term` | `+21d` from today | Lesson & Module Prep Gate, Class/Assessment Window, Grading & Feedback Buffer, Term Milestone Date |

---

## Key Features

- **Double-Wheel Rotary Controls**:
  - **Outer Dial**: Drag via pointer/touch, tap the center `+1` hub, use `-1 Day` / `+1 Day` buttons, pick a date directly, or use keyboard arrow keys (`ArrowLeft`/`ArrowRight`/`ArrowUp`/`ArrowDown`).
  - **Inner Ring & Buffer Slider**: Independently drag the inner checkpoint ring or scrub the `-7d` to `+14d` slider to shift grading, feedback, and prep lead times.
- **Four Surface Tone Themes**: Switch seamlessly between **Forest Field**, **Slate Teal**, **Amber Ledger**, and **Indigo Studio**.
- **Soft Tick Audio Feedback**: Lightweight Web Audio API triangle-wave ticks on every dial notch (toggleable via **Soft Tick / Muted**).
- **Syllabus & Term Brief Exporter**: Automatically formats your current mode, anchor date, buffer offset, and all four checkpoint dates for one-click copying (**Copy Brief**).
- **Local-First Architecture**: Zero backend required for usage; preferences, active mode, anchor dates, and buffer offsets persist in `localStorage` (`handlevault_edudial_no5_v1`).

---

## Quick Start

### 1. Instant Browser / Live View

Open the hosted GitHub Pages deployment directly:

- **Live View**: [https://handlevault-official.github.io/shiny-robot/](https://handlevault-official.github.io/shiny-robot/)

Or open `index.html` directly in any modern browser.

### 2. Run Locally with Node.js (Port `3000`)

```bash
# Using the helper bash script
chmod +x scripts/*.sh
./scripts/dev.sh
```

Or with standard `npm` commands:

```bash
npm install
npm run dev
```

Then open [http://localhost:3000](http://localhost:3000).

### 3. Available Bash Scripts

| Script | Purpose |
| :--- | :--- |
| `./scripts/dev.sh` | Verifies Node.js/npm, installs dependencies if missing, and starts the Express static server on `0.0.0.0:3000`. |
| `./scripts/build.sh` | Checks `server.js` syntax and verifies `index.html` and `assets/` integrity. |
| `./scripts/clean.sh` | Removes `node_modules`, temporary logs, and OS metadata caches. |

---

## Repository Structure

```text
shiny-robot/
├── .github/
│   ├── workflows/
│   │   └── pages.yml             # GitHub Pages static deployment workflow
│   └── FUNDING.yml               # Ko-fi funding metadata
├── assets/
│   ├── shiny-robot.svg           # Vector emblem & header graphic
│   ├── edudial-hero-banner.jpg   # Hero dial UI showcase image
│   └── edudial-modes-preview.jpg # Four pacing modes visual guide
├── scripts/
│   ├── build.sh                  # Verification & static build check script
│   ├── clean.sh                  # Workspace cleanup script
│   └── dev.sh                    # Local development bootstrap script
├── .editorconfig                 # Consistent editor formatting rules
├── .gitattributes                # Cross-platform LF line-ending rules
├── .gitignore                    # Node, env, OS, and editor ignores
├── index.html                    # Self-contained edudial application
├── LICENSE                       # MIT License
├── package.json                  # Node.js metadata & npm scripts
├── README.md                     # Project documentation
└── server.js                     # Express static server (0.0.0.0:3000)
```

---

## License & Support

- **License**: Released under the [MIT License](LICENSE).
- **Support HandleVault**: [☕ Support on Ko-fi](https://ko-fi.com/handlevault)
