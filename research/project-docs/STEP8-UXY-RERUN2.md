# STEP 8 — UXY FINAL UX REVIEW (RE-RUN 2, ROUND 3): Women's Psychology App

**Reviewer:** UXy, UX Designer (Manish's harness, Step 8 re-review, round 3)
**Date:** 2026-12-19
**Build reviewed:** fixed v3 export — `~/workspace/your_files/women-s-psychology-with-evidence/women-s-psychology-with-evidence.html` (2,490 lines, 226,063 bytes), read and machine-checked from source
**Scope of this re-review:** ONLY Defects 7, 8 and 14 from the round-2 review (`STEP8-UXY-RERUN.md`, verdict FAIL, 11/14 PASS). No new defect hunt; the 11 round-2 PASSes were not re-opened.
**Brief applied:** `UXY-DESIGN-BRIEF.md` (§2.3 step 8, §2.3 step 3 / §2.1, §7 responsive) and `PLAN-v2.md`
**Method note:** source-level review of the exported HTML, as in both previous rounds. Rendered 360px device checks belong to Testy and are not asserted here.

## VERDICT: PASS

All three remaining defects are genuinely fixed in the source. Details and evidence per defect below.

---

## Per-defect verdicts

### 7. Per-module sources footer missing Report-an-error link — **PASS**

All three §2.3 step-8 elements are now present in **every one of the 20 modules** (L1–L5, T1–T8, S1–S3, C1–C4), verified module by module:

- `<footer class="srcfoot">` count: **20** — one per module.
- **"Report an error" link inside the sources footer: 20 of 20 modules.** Each is a real link of the form `<a href="#" data-go="report">Report an error</a>`, sitting in the footer alongside the citations and the date field.
- The link is **working, with an in-app destination**: the app's `data-go` click handler routes it via `go("report")` to the existing in-app Report view (`#v-report`, "Report an Error" — note field + copy button), the same destination the Home/Help footer links already used. It is not a dead anchor or an external/mailto route.
- Full primary citations remain in every footer (authors, year, journal/publisher, article/record identifiers as before), and **"Last evidence check: 19 December 2026"** occurs exactly **20 times**, once per module footer.

The round-2 fault — Report-an-error links existing only in the Home and Help site footers — is gone; the count of "Report an error" in the file is now 23 (20 module footers + Home/Help/Report-view instances).

### 8. Thin modules still single-concept (L1, L2, L5, T3, C2, C4, S1, C3) — **PASS**

Each of the eight named modules now follows the §2.3 step-3 template — **3 concept blocks** (inside the specified 3–6 range), each block a headed `.concept` section with its **own `<figure>` containing an inline SVG/CSS visual**:

| Module | Concept blocks | Figures / visuals | Blocks |
|---|---|---|---|
| L1 Puberty & Adolescence | 3 | 3 SVG figures | When group patterns first appear · Biopsychosocial, never hormones alone · A scale check: self-esteem |
| L2 Adulthood | 3 | 3 SVG figures | Roles pile up · Social role theory · The leap that is not evidence |
| L5 Ageing & Later Life | 3 | 3 SVG figures | Similarities finding spans the lifespan · Self-esteem across all ages · Change and continuity at once |
| T3 Emotion & Stress | 3 | 3 SVG figures | Small averages, large shared variation · Context trains expression · Stress usually has an address |
| C2 Load, Care & Work | 3 | 3 SVG figures | The second shift · The invisible third job · Make the load a list |
| C4 Bias in Everyday Life | 3 | 3 SVG figures | Prescriptive stereotypes · Role-congruity prejudice · Check your reading |
| S1 Mostly Similar | 3 | 3 figures (waffle + SVG bar + SVG tiles) | Gender similarities hypothesis · Same shape as table and card · Where the similarities show up |
| C3 Safety & Violence | 3 | 3 figures (waffle + 2 SVG) | The worldwide figure with full scope · The hard line: skills stop where coercion begins · Help, on this screen |

No module in the eight is single-concept or single-visual any longer, and no module anywhere in the build is visual-free (the round-2 zero-visual sub-defect stays fixed).

**Content-law check on the new blocks (required by this re-review's brief) — clean, with one trace documented:**
- **No new sources.** Every source named in the new blocks is the module's own footer source, and every footer source traces to the dossier: L1/L5 — Hyde (2005) A1 and Kling et al. (1999) A11; L2 — Eagly (1987), social role theory (the module's footer source); T3 — Chaplin & Aldao (2013) and Hyde (2005) A1; C2 — the "second shift", labelled Cultural / observational insight, no numeric source; C4 — Eagly & Karau (2002), the module's footer source; S1 — Hyde (2005) A1; C3 — WHO (2023 estimates) A23. Nothing outside dossier Appendix A records A1–A28 or the modules' own already-cited sources was introduced.
- **No naked percentages.** Six of the eight modules (L1, L2, L5, T3, C2, C4) contain **no % figures at all**. S1's percentages (30% / 48% / 78% / 22%) appear only inside its full-scope data table and its full A1 % card on the same screen — the sanctioned full-scope elements. C3's 31.6% appears only inside its full A23 % card / waffle caption with scope on its face. No % was introduced into prose, headings, or any new visual as a bare number.
- **Visuals restate, they do not add.** The new figures are qualitative restatements of their own screen's text — interlocking Body/Mind/World circles (L1, restating the module's "biopsychosocial" one-line), stacked role layers (L2), unnumbered effect-size bands explicitly captioned "No figures are added" (L5), context arrows (T3), an explicitly "teaching picture, not a measurement" stacked bar (C2), expectation boxes (C4), a bar redrawn in the waffle's exact proportions (S1), and a help-routes diagram naming only the resources printed in full in the help box on the same screen (C3).
- **One figure to record transparently:** the self-esteem effect size **d = 0.21** appears in L1 Concept 3 and L5 Concept 2, in each case printed in the block's text, restated by its visual ("labelled with the figure already on this screen — d = 0.21"), and cited to Kling et al. (1999) in that module's own sources footer. This is dossier record **A11** (Kling self-esteem, d = 0.21, largest in late adolescence — the blocks' wording matches the record, and neither block uses the A11 d = 0.33 sub-figure), and the same figure already stands elsewhere in the app (S2, Sources). It is not a new number, claim, or source under the content law (Appendix A only); it is an existing verified record newly *placed* in these two modules, with its source on the same screen. Recorded here so the gate can see the trace rather than take it on trust.

### 14. Tables use .tablewrap horizontal scrolling at 360px — **PASS**

The forbidden behaviour is removed and the specified §7 degradation is implemented:

- **No horizontal-scroll handling remains.** `overflow-x` occurs **0 times** in the file; there is no `overflow:auto` or `overflow:scroll` anywhere (the only overflow values in the build are `visible` on `.tablewrap` at small widths, plus unrelated topbar text truncation). The `.tablewrap` base rule is now only `{max-width:100%; margin:0 0 16px}` with the inner table's margin zeroed — a plain wrapper, not a scroll container.
- **Stacked label–value restack at ≤480px.** A new `@media (max-width:480px)` block implements exactly the specified degradation: `table.data`, its `tbody` and each `tr` become block-level; each row renders as a bordered, rounded block card; the header row is tagged `.thead-row` by script and hidden in this layout; every `th`/`td` becomes a full-width block with borders removed; and each cell's column label is printed above its value via `td::before{content:attr(data-label); …}` in bold small type. The caption remains visible as a block above the restacked rows.
- **The labels actually arrive.** The wrapper script no longer only wraps: it reads the first (header) row's cell texts and copies each onto the corresponding body cells as a `data-label` attribute, which is what the `::before` rule renders. Both data tables in the build (S1 waffle data table; S2 worked-examples table) use a plain first `<tr>` of `<th>` cells with `<td>` body cells and no `<thead>`/`<tbody>` split, so the script's header-row logic applies to both as written.
- **Desktop rendering unchanged.** Outside the media query, the base `table.data` rules (border-collapse, full width, bordered cells, shaded header) are untouched, and no other media query touches `table.data`. The restack is confined to ≤480px, so at 360px no table requires horizontal scrolling and every value sits under its printed label; at desktop widths the tables render as before.
- As in previous rounds, the *rendered* 360px check (no crushed or clipped cell text on a real device) is Testy's rendered pass, not asserted from source here — but the code-level non-conformance that this defect named no longer exists.

---

## Score

| # | Defect | Round 2 | Round 3 |
|---|---|---|---|
| 7 | Per-module sources footer — Report-an-error link | FAIL | **PASS** — link in all 20 module footers, routed to the in-app Report view, alongside full citations + "Last evidence check: 19 December 2026" (20× each) |
| 8 | Concept blocks 3–6 per module, each with a visual | FAIL | **PASS** — L1, L2, L5, T3, C2, C4, S1, C3 each at 3 concept blocks × 3 visuals; no new sources, no naked %, visuals restate on-screen figures (d = 0.21 trace = A11, documented above) |
| 14 | 360px table degradation — no horizontal scrolling | FAIL | **PASS** — `overflow-x` gone (0 occurrences); ≤480px stacked label–value restack with JS-supplied `data-label`s; desktop table CSS unchanged |

**3 PASS · 0 FAIL** (on the three defects in scope)

## Overall verdict: **PASS**

Defects 7, 8 and 14 are fixed in the v3 source as specified. Combined with the round-2 result (11/14 PASS, not re-opened in this round), all 14 defects from the first Step 8 UXy review now stand at PASS at source level. Rendered-device verification (360px fold, table restack on a real viewport, contrast) remains Testy's gate, as in every round.

*— UXy, Step 8 re-review round 3 of the fixed v3 build. Verdict: PASS.*
