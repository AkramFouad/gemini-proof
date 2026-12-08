# gemini-proof

**Evidence-first execution and verification system for Gemini models.**
*Crafted and maintained by **[AKRAM-FOUAD](https://github.com/AkramFouad)** | v1.0 | MIT License*

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
[![Version](https://img.shields.io/badge/Version-1.0-111827.svg)](#)
[![Built For](https://img.shields.io/badge/Built%20For-Gemini%20%7C%20Antigravity%20%7C%20Gemini%20CLI-2563EB.svg)](#quick-start)

> **"Done" means observed proof, never "this should work."**

`gemini-proof` turns Gemini (in the **Gemini App**, **Antigravity**, and **Gemini CLI**) from a conversational assistant into a disciplined, evidence-driven engineering agent. Instead of dumping a bloated 4,500-word prompt into every message, it uses a **lean ~1,200-word core** paired with **6 on-demand reference playbooks** loaded only when your task actually needs them.

---

## Why `gemini-proof`?

Most AI coding workflows fail in predictable ways: claiming success without running tests, weakening assertions to fake a green build, getting stuck in retry loops, or polluting your context window with irrelevant rules.

`gemini-proof` fixes this with five lightweight mechanisms:

1. **Progressive Disclosure Architecture:** Keeps the always-loaded core small and sharp, while loading specialized playbooks (Engineering, Analysis, Craft Standards, Toolbox/GitHub-First, 3D/Blender, Failure Catalog) only on demand.
2. **Risk-Scaled Modes (`Lite` / `Standard` / `Deep`):** Zero bureaucracy for small reversible edits; full planning, checkpoints, and self-review gates for multi-file or production work.
3. **The 6-Stage Loop:** `Understand -> Explore -> Decide -> Split -> Test -> Fix`, paired with a **Two-Strike Rule** that stops blind trial-and-error loops.
4. **Evidence Ledger (`.proof/EVIDENCE.md`):** Every success criterion requires a real command/action and its observed output. No fabricated passes, no swallowed errors.
5. **Strict Trigger Hygiene:** Scoped cleanly to engineering, debugging, UI/API/DB work, automation, code-backed analysis, audits, and executable plans so it never hijacks casual chats or everyday writing.

---

## Architecture

```text
gemini-proof/
├── README.md                              # Documentation & setup
├── LICENSE                                # MIT License (AKRAM-FOUAD)
├── install.ps1                            # 1-command global Windows installer (Antigravity / Gemini CLI)
├── install.sh                             # 1-command global macOS/Linux installer
├── gemini/
│   └── gemini-proof/                      # Ready-to-install Gemini App Skill
│       ├── SKILL.md                       # Lean execution core (~1,200 words)
│       ├── README-INSTALL.txt             # Step-by-step Arabic install guide for Gemini App
│       └── references/
│           ├── playbooks-engineering.md   # 11 engineering playbooks (UI, API, DB, Security, Perf...)
│           ├── playbooks-analysis.md      # Data analysis, technical research, docs, planning
│           ├── craft-standards.md         # Code craft, project structure & RTL Arabic UI tokens
│           ├── toolbox-and-github.md      # Tool catalog & qualitative GitHub-First protocol
│           ├── blender-3d.md              # Headless Blender (bpy), glTF/GLB & BlenderMCP pipeline
│           └── failure-catalog.md         # 14 common AI agent failure modes & countermeasures
└── antigravity/
    ├── README-INSTALL.txt                 # Arabic install guide for Antigravity / Gemini CLI
    ├── global/                            # Global install source (~/.gemini/GEMINI.md)
    │   ├── GEMINI.md
    │   └── gemini-proof-references/
    └── project/                           # Drop-in per-repository setup (AGENTS.md)
        ├── AGENTS.md
        └── references/
```

---

## Quick Start

### Option 1: Antigravity & Gemini CLI (Global - All Projects)

**Windows (PowerShell):**
```powershell
git clone https://github.com/AkramFouad/gemini-proof.git
cd gemini-proof
powershell -ExecutionPolicy Bypass -File .\install.ps1
```
*(Automatically backs up your existing `GEMINI.md`, installs into `%USERPROFILE%\.gemini\`, resolves exact absolute paths for your machine, and verifies all 7 files.)*

**macOS / Linux:**
```bash
git clone https://github.com/AkramFouad/gemini-proof.git
cd gemini-proof
chmod +x install.sh && ./install.sh
```

### Option 2: Single Repository (Project-Level `AGENTS.md`)
Copy `antigravity/project/AGENTS.md` and `antigravity/project/references/` into the root of your repository.

### Option 3: Gemini App (Web & Mobile Skill)
1. Open a new chat in the Gemini App.
2. Upload `gemini/gemini-proof/SKILL.md` together with all 6 files inside `gemini/gemini-proof/references/` (do **not** upload `README-INSTALL.txt`).
3. Ask Gemini:
   > Create a new skill named `gemini-proof` using the attached files verbatim: set `SKILL.md` as the main file and keep the 6 other files inside `references/` with their exact filenames.
4. Click **Allow / Save** on the confirmation card.

---

## Usage Examples

- **Explicit invoke:** `Use gemini-proof to audit this Express API for auth and input validation bugs, then write passing tests.`
- **UI + Arabic RTL:** `Use gemini-proof (Standard mode) to build a responsive RTL Arabic dashboard with design tokens and verify empty/error states.`
- **Debugging with proof:** `Use proof to reproduce this race condition with a failing test first, fix the root cause, and show the Evidence Ledger.`

---

## نبذة سريعة بالعربية

**`gemini-proof`** هو نظام تنفيذ وتحقق هندسي مصمّم خصيصاً لنماذج **Gemini** (في تطبيق Gemini، و**Antigravity**، و**Gemini CLI**)، من إعداد **AKRAM-FOUAD**.

فكرته الأساسية بسيطة وحاسمة: **لا تُغلق أي مهمة بعبارة «يفترض أن يعمل» — بل بدليل مُقاس ومُختبر.**

- **نواة رشيقة مع تحميل مرن للمراجع:** يحافظ على كفاءة السياق ويستدعي أدلة التنفيذ (البرمجة، الواجهات العربية RTL، الأمان، الأداء، قواعد البيانات، تحليل البيانات، أو Blender) عند الحاجة فقط.
- **حماية من أخطاء الوكلاء الشائعة:** يمنع تزييف الاختبارات (`Fake green`)، ويطبّق قاعدة المحاولتين (`Two-strike rule`) لكسر حلقات الخطأ المكرر، ويفرض دفتر أدلة (`Evidence Ledger`).
- **تثبيت سريع بضغطة زر:** شغّل `install.ps1` على ويندوز (أو `install.sh` على ماك/لينكس) لتفعيله تلقائياً على جميع مشاريعك في Antigravity وGemini CLI مع حفظ نسخة احتياطية من ملفك القديم.

---

## License

Released under the [MIT License](LICENSE) - Copyright (c) 2026 **AKRAM-FOUAD**. Free to use, fork, and adapt.
