# STEP 8 — UXY FINAL UX REVIEW (RE-RUN): Women's Psychology App

**Reviewer:** UXy, UX Designer (Manish's harness, Step 8 re-review)
**Date:** 2026-12-19
**Build reviewed:** fixed v2 export — `~/workspace/your_files/women-s-psychology-with-evidence/women-s-psychology-with-evidence.html` (2,141 lines, 201,132 bytes), read in full from source
**Scope of this re-review:** ONLY the 14 defects from the first Step 8 UXy review (`STEP8-UXY.md`, verdict FAIL). No new defect hunt.
**Brief applied:** `UXY-DESIGN-BRIEF.md` (§2.3, §4, §6.1–6.6, §7) and `PLAN-v2.md`
**Method note:** source-level review of the exported HTML, as in the first review. Rendered 360px fold/contrast/device checks belong to Testy and are not asserted here.

## VERDICT: FAIL

11 of the 14 defects are genuinely fixed in the source. Three are not: the per-module sources footer still lacks its Report-an-error link (Defect 7), most modules are still single-concept pages against the 3–6 concept-block template (Defect 8), and the table "fix" is a horizontal-scroll wrapper — the exact behaviour §7 forbids — not the specified stacked degradation (Defect 14). Under the brief §10.2, template failures are FAIL conditions. This remains a fix-and-re-review, not a redesign: all three remaining defects are mechanical.

---

## Per-defect verdicts

### 1. "In one line" summary missing in modules — **PASS**
The string "In one line" now occurs **20 times** — exactly once in each of the 20 modules (L1–L5, T1–T8, S1–S3, C1–C4). Each is a labelled `<p class="oneline">` immediately after the module `<h1>`, e.g. L1: *"In one line: Around puberty, several group patterns — including the depression gap — first appear…"* (§2.3 step 2 satisfied.)

### 2. Module headers missing weakest-label note + reading time — **PASS**
"This module includes" occurs **20 times**, once per module, in a `.modmeta` line that also carries reading time in every case, e.g. *"Reading time: about 5 minutes · This module includes: Moderate or mixed evidence · Teaching model — not a scientific classification"* (T6). Labels are given in full text, not short form — at or above the §4.2 requirement.

### 3. Naked percentages (S2 table/prose, S1 waffle table, S3, T7) — **PASS**
Every originally flagged site is remedied:
- **S2 prose:** the "78–92% overlap" and running-text "d = 0.35 ≈ 86%" strings are **gone** (0 occurrences in the file); d = 0.35 / 86% now appears only inside a labelled Teaching-model % card.
- **S2 table:** the five overlap figures (≈78 / 64 / 92 / 77 / 79%) remain as table cells, but the table is now captioned as the data-table equivalent, the caption prints each row's source and population scope in full, and each figure also has a full % card on the same screen (S2 now carries 5 `.pcard`s) — the remedy the first review specified ("the table must be the card's table equivalent, labelled as such").
- **S1 waffle table:** caption now reads *"Data table for the waffle chart — full scope: Hyde (2005), 46 meta-analyses, 124 classifiable effect sizes, predominantly Western literature. The full A1 % card is on this screen, below."* The waffle figcaption likewise defers to the card on the same screen.
- **S3 Myth 1:** 38.3% / 14.9% / 1.6% are no longer prose with a pointer to another module — the full Romans et al. (2012) % card, with label, scope, N and limit on its face, is rendered inside the reveal on the same screen; the PMDD figures sit inside their own % card.
- **T7:** "96% of participants… 68% from the US alone" is now the figure line of a full % card; the "about 12% of the world's population" figure sits inside that same card.
- The overlap visual's `ovVal` % is HTML text beside the component with its named-finding note — that is the §6.4 component's own sanctioned rendering, not a naked number.

### 4. Together conversation cards (4) + T6 Gottman claims missing evidence labels — **PASS**
All four Together conversation cards now carry a full-text `.label` on their evidence line (Repair attempt — Moderate or mixed; Bids — Moderate or mixed; Load list — Cultural / observational insight; Soft start-up — Moderate or mixed). In T6, each of the four Gottman pattern/antidote cards now opens with a "Moderate or mixed evidence" label, and the ~5:1 ratio is a full % card with scope, source and limit (8 labels in the module in total).

### 5. Overlap visual (scope in title, generic series, no pattern, no d-ruler) — **PASS**
All four sub-defects fixed:
- (a) The component's title line directly above the visual now reads **"Mental rotation — Voyer, Voyer & Bryden (1995), predominantly Western samples"** — population scope is in the title line.
- (b) Series are labelled in the SVG in words: **"Women — average (solid teal)"** / **"Men — average (hatched amber)"** — "Group A / Group B" is gone from this component.
- (c) A real `<pattern id="hatch">` (rotated diagonal hatch) fills the men's-average curve; the women's-average curve is solid — pattern + colour differentiation, and the SVG `<desc>` states it.
- (d) A fixed `.druler` sits under the visual with ticks (0 = identical averages · ~0.2 small · ~0.5 moderate · ~0.8+ large), a text version of the ruler, and a marker (`#dMarker`) that tracks the current d; a note under the visual distinguishes the named finding (d = 0.56) from the slider's teaching view when the user drags it.

### 6. Myth strips off-spec + missing outside S3 — **PASS**
- S3: all three myth cards now carry the full-text label **"Popular claim — not established"** (3 occurrences), each has its own SVG visual, and each has a **"Why this myth spreads"** line (3 occurrences).
- In-module strips now exist outside S3, in the modules the first review named: **T1** (mood/cycle myth) and **T2** (maths myth), plus **L4** (menopause/depression myth) — 6 "Popular claim — not established" and 6 "Why this myth spreads" in the file in total. Each in-module strip follows the §6.3 layout: full-text label → myth heading → visual → "Why this myth spreads" → evidence (in T1 the full Romans card is on the same screen, above the strip — a same-screen reference, not the cross-module pointer faulted in Defect 3).

### 7. Per-module sources footer missing — **FAIL (partial fix)**
Two of the three required elements are now present in all 20 modules: every module ends with a `<footer class="srcfoot">` carrying primary citations in full text (authors, year, journal/publisher, article/record number) and the date field **"Last evidence check: 19 December 2026"** (20 occurrences of each).
**What is still missing:** the **Report-an-error link**. It appears in **0 of the 20** sources footers — and on no module screen at all. The only "Report an error" links in the build sit in the site footers of the Home and Help views, which are separate SPA views a module reader never sees. §2.3 step 8 specifies all three elements in the module sources footer. One-line fix per module; as built, the step is unmet.

### 8. Most modules ~1 concept (spec 3–6); L3/T1/T6/T8/C3 zero visuals — **FAIL (partial fix)**
The zero-visual sub-defect is fixed: L3 (1 figure), T1 (2), T6 (2), T8 (1) and C3 (1, the WHO waffle) now each carry at least one visual, and no module is visual-free.
**The concept-block requirement is not met.** §2.3 step 3 requires **3–6 concept blocks per module, each with its own visual**. The fix added a single visual to thin modules but did not expand them: L1, L2, L5, T3, C2 and C4 are still single-concept pages of ~2,500–3,000 characters with **one** figure, two-to-three short paragraphs, one "What this does NOT mean" box and no second concept heading; S1 and C3 are similar (one figure each). A module with one concept and one visual does not satisfy a 3–6-block template, and §2.1 is explicit: the template is the design, not an aspiration. This is the largest remaining gap and the only one needing new content work rather than a mechanical edit.

### 9. Evidence label font .86rem (13.76px) below 14px minimum — **PASS**
`.label` is now `font-size:.95rem` = **15.2px** at the default 16px root — above the §4.2 / §7 floor of 14px / 0.875rem.

### 10. Journal: 1-tap delete, no Export, privacy wording off-spec — **PASS**
All three sub-defects remedied:
- **Delete now has a confirmation step:** the `journalDelete` handler arms on first tap and rewrites the button to *"Tap again to confirm — this cannot be undone"*; entries are cleared only on the second tap. Deletion is therefore 2 taps from the journal screen — inside the panel's own "Delete everything in 3 taps" promise and the §7.8 ≤3-tap rule. (Implementation note, not a fail: it is an inline arm/confirm rather than the brief's ⋯-menu path; the safety property the spec exists for — no single-tap irreversible delete — is met.)
- **Export exists:** an Export button opens a panel with the entries as copyable text plus a "Download as a text file" link.
- **Privacy panel wording is now the specified text, verbatim:** *"Stored only on this device. No account. No analytics on this screen. Delete everything in 3 taps."* — both previously missing sentences ("No analytics on this screen", the 3-tap delete promise) are present.

### 11. Reflect scenarios A/B/C missing abuse-distinction line + on-screen resources — **PASS**
All three Reflect scenarios (A — cancelled plan, B — tears in a meeting, C — "I'm fine") now carry the abuse-distinction line in full — *"Communication skills are for ordinary conflict. They are not a remedy for coercion or abuse, and never a victim's responsibility."* — **and** an on-screen Resources line (988 Suicide & Crisis Lifeline; National Domestic Violence Hotline 1-800-799-SAFE (7233), text "START" to 88788, thehotline.org), in addition to the retained "ask, don't infer" line on each card. No longer T6-only.

### 12. Home stack order differs from spec §6.1 — **PASS**
The home view now runs in the specified order: hero (headline + averages sub-line + "For adults 18+" pill inside the hero) → **"Choose your path" with the three path cards** → "Or explore freely" (life-stage timeline visual + Life Stages / Topics tiles) → Start Here strip → featured honest-finding visual → Help & Safety / Report-an-error footer. The large Start Here tile that previously sat between the hero and the path cards is gone from that position; Start Here now appears after Explore, as a strip, per §6.1. (Whether the disclaimer + 18+ line clears the 360px fold is a rendered check for Testy, as in the first review.)

### 13. SPA view change does not move focus — **PASS**
`show()` now moves focus on every view change: it finds the new view's `<h1>`, sets `tabindex="-1"` if absent, and calls `hd.focus({preventScroll:true})` before scrolling to top. A keyboard/screen-reader user now lands on the new view's heading instead of having focus dropped to `<body>` (§7 focus requirement met).

### 14. No 360px table degradation CSS — **FAIL**
There is still **no stacked-definition-list degradation** for tables at small screens, and no small-screen media query touching `table.data` at all (the stylesheet's only media queries are `prefers-color-scheme`, `prefers-reduced-motion`, and `min-width:640px/680px` layout grids). What the fix added instead is a JS wrapper that encloses every `table.data` in `.tablewrap{max-width:100%;overflow-x:auto;-webkit-overflow-scrolling:touch}` — i.e. **horizontal scrolling**, which §7 explicitly forbids as the 360px behaviour ("tables degrade to stacked definition lists on small screens", no horizontal scrolling at 360px). A scrollable 4-column S2 table is the non-conformance the first review flagged, with a wrapper around it. The specified fix — a `max-width` media query restacking table rows/cells into a definition-list layout (or an equivalent no-scroll stacked rendering) — is still required. Whether the current table overflows or crushes at 360px remains for Testy's rendered check, but the code-level non-conformance stands on its own.

---

## Score

| # | Defect | Verdict |
|---|---|---|
| 1 | "In one line" summary | PASS |
| 2 | Weakest-label note + reading time | PASS |
| 3 | Naked percentages | PASS |
| 4 | Together + T6 Gottman labels | PASS |
| 5 | Overlap visual spec | PASS |
| 6 | Myth strip format + in-module strips | PASS |
| 7 | Per-module sources footer | **FAIL** — citations + date present in all 20; Report-an-error link absent from every module footer/screen |
| 8 | Concept blocks 3–6 per module | **FAIL** — zero-visual modules fixed; most modules still ~1 concept / 1 visual |
| 9 | Label font ≥14px | PASS |
| 10 | Journal confirm + Export + privacy wording | PASS |
| 11 | Scenario abuse line + resources | PASS |
| 12 | Home stack order §6.1 | PASS |
| 13 | Focus on view change | PASS |
| 14 | 360px table degradation | **FAIL** — overflow-x scroll wrapper added; no stacked degradation, contrary to §7 |

**11 PASS · 3 FAIL**

## Required for the next re-review

1. **Defect 7:** add a Report-an-error link (to the Report view) inside every module's `.srcfoot` — all 20 modules.
2. **Defect 8:** expand the thin modules (at minimum L1, L2, L5, T3, C2, C4, S1, C3) to the §2.3 template: 3–6 concept blocks each, every concept block with its own inline visual and claim card(s). This is content work, not a CSS edit.
3. **Defect 14:** replace the `.tablewrap` overflow-scroll approach with the §7 stacked degradation at small widths (definition-list-style restack under a `max-width` media query), so no table requires horizontal scrolling at 360px.

Then UXy re-reviews the rebuilt file against Defects 7, 8 and 14 only. A fix list reported as done is not a PASS.

*— UXy, Step 8 re-review of the fixed build. Verdict: FAIL.*
