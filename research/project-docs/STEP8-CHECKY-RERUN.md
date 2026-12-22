# CHECKY STEP 8 RE-REVIEW — Women's Psychology App (FIXED build)

**Auditor:** Checky (audit reviewer, Manish's harness)
**Gate:** Plan v2 Step 8 — re-review of the 5 findings from the first Step 8 audit (`STEP8-CHECKY.md`, 2026-12-19, verdict FAIL: 4 defects + 1 minor), plus a quarantine sweep and re-confirmation of the items that passed before.
**Build audited:** `~/workspace/your_files/women-s-psychology-with-evidence/women-s-psychology-with-evidence.html` — the fixed v2 export (2,141 lines, 201,132 bytes, file dated 20 Dec 2026). Line numbers below are from this file.
**Approved source:** research dossier Appendix A records A1–A28 + corrected landmark table + typology verdict (`~/workspace/research_notes/womens-psychology-app-research-20261201-2015/report.md`). Dossier body prose is NOT a source.
**Date:** 2026-12-19
**Method:** each of the 5 original findings re-checked at its exact location in the fixed file; pattern search for every quarantined string/value across the whole file; all 37 `pcard` components parsed for the mandatory elements; every `%` occurrence in the file listed and classified (inside a card / same-screen scoped restatement / CSS or JS code / explicit "no figure exists" denial).

---

## OVERALL VERDICT: PASS

All 4 defects and the 1 minor finding from the first audit are **fully fixed** in this build. The quarantine sweep is clean, and the items that passed the first audit (A17 version stamp, % card completeness, landmark list) still pass. No new quarantined or untraced content was found on the touched screens.

This PASS is for the Step 8 content audit of the personal-use build only. It does **not** authorise public launch or distribution — the separate launch gates (clinician sign-off and the rest of the §6 gate set) remain in force, exactly as the in-app flag states.

---

## The 5 original findings — re-audit

### 1. T6 untraced "at least about 20 minutes" break figure — PASS (fixed)
- Search for "20 minutes" / "twenty minutes" across the whole file: **no hits**.
- The Stonewalling card (line 970) now reads, number-free: *"agree a real break — take a break until both of you feel calm, then come back to the conversation — and agree a time to return."*
- No duration figure, and no prescriptive advice built on one. The remaining T6 numbers are the A24 ratios only, as before.

### 2. Perimenopause "4–8 years" (×4) and L4 "12 months after the final period" — PASS (fixed)
- Search for "4–8" / "4-8" / "4 to 8": **no hits anywhere** (all four original locations — timeline SVG description, figcaption, L4 tile, L4 body — are cleaned).
- The timeline now describes the transition without a number: line 409, *"…a bracket marks the perimenopause transition as a span whose length varies a lot from woman to woman, not a single point"*; line 428 figcaption: *"drawn as a bracket with no duration number on it — length varies a lot from woman to woman"*; line 433 L4 tile: *"A transition whose length varies a lot from woman to woman…"*.
- The "12 months after the final period" definition is **gone**. L4 body (line 571) now reads: *"Menopause is the point when periods have stopped for good. Perimenopause is the transition leading up to it… its length varies a lot from woman to woman — which is why the timeline draws it as a bracket with no duration number, not a point."*
- The only "12 months" left in the file (line 538) is the A21 perinatal-depression scope ("pregnancy or in the 12 months after birth," US clinical guidance) inside that record's own card — a traced A-record figure, not the removed L4 definition.
- L4 mood wording is unchanged and still matches A22 (no-prior-history subgroup; symptoms vs diagnosis kept separate; OR 1.78 NS in the Sources block, line 1818).

### 3. Percentages outside the mandatory full % card — S3 and C1 — PASS (fixed)
- **S3 · Myths vs Facts (section `v-s3`, from line 1284):** the myth reveal now contains the full % cards on the same screen, inside the reveal itself:
  - A14 card (lines 1307 ff.): label "Strong evidence" + figure (38.3% / 14.9%) + what it measures (47 prospective daily-rating studies) + Studied in (non-help-seeking samples, prospective daily ratings ≥1 cycle, predominantly Western) + Sample N (47 studies; 18 / 7 split) + Primary source (Romans et al. 2012, *Gender Medicine*) + Limit line. **Complete — all 7 elements.**
  - A15 card (lines 1319 ff.): label "Moderate or mixed evidence" + figure (1.6% community-confirmed headline, with 3.2% pooled confirmed, CI 1.7–5.9, and 7.7% provisional in the measure text) + Studied in (meta-analysis across 6 continents, I² = 99%) + Sample N (50,659 across 44 studies) + Primary source (Reilly et al. 2024, *Journal of Affective Disorders*) + Limit line. **Complete — all 7 elements.**
  - The old naked-prose lines and the "full card in Body & Hormones" cross-reference substitute are gone; no % on this screen sits outside a card.
- **C1 · Research Bias (section `v-c1`, from line 1391):** the naked prose sentence is gone. The prose now only points forward (*"the research-base card below (record A16) prints the audited figures with their full scope"*), and the full A16 % card follows on the same screen (lines 1415 ff.): label "Strong evidence" + figure (96% Western industrialised / 68% US alone, ~12% of world population in the measure text) + what it measures + Studied in (top journals, six psychology subfields, data years 2003–2007) + Sample N element (stated as an audit of published studies across the six subfields — counted in studies and participants, not a single survey N; A16's record carries no single survey N, so this is the honest form of the element, not an invented N) + Primary source (Arnett 2008, as reported in Henrich, Heine & Norenzayan 2010) + Limit line. **Complete.**
- Whole-file % sweep: every remaining % outside a `pcard` is one of (a) CSS/JS code, (b) a same-screen restatement whose full card and scope are on that same screen (S1 data table + figcaption beside the A1 card; T8 chart + figcaption restating the A17 card, line 1112; C3 waffle figcaption restating the A23 card, line 1488; S2 data table printing source and, where the A-record has one, N, beside the S2 cards), or (c) an explicit denial that a figure exists ("XX%", "no honest %…"). These match the lesser instances the first audit noted as non-failing. No new naked % was introduced.

### 4. Sources A7 block — Lippa / Su attribution — PASS (fixed)
- A7 block (lines 1765–1766) now reprints its A-record faithfully: *"agreeableness d≈0.40 and neuroticism d≈0.34 (women higher), and people–things interest d≈1.18 as Lippa's summary of interest meta-analyses (not his own 53-nation study). Source: Lippa (2010)… Level: Moderate or mixed evidence. Limit: underlying samples largely Western."* — exactly the A7 record's structure and scope.
- The garbled "attributed in A8's tradition" sentence is gone.
- A8 stays separate and correct (lines 1767–1768): Su, Rounds & Armstrong (2009), people–things d=0.93, N=503,188 across 47 inventories, predominantly US. The A7 block itself also states the separation explicitly ("A8 stays separate: … d=0.93, N=503,188").

### 5. Minor — high-risk flag wording — PASS (fixed)
- All five high-risk flags now read **exactly** "NO clinician sign-off — personal use only, NOT launch-ready": lines 507 (L3), 570 (L4), 687 (T1/PMDD content), 1077 (T8), 1472 (C3).
- The Help-screen restatement (line 1860) quotes the same prescribed wording.
- The old wording ("Personal-use build — no clinician sign-off yet") appears **nowhere** in the file. Total exact-flag occurrences: 6 (5 flags + 1 quoted restatement).

---

## Quarantine sweep — CLEAN

Pattern-searched across the whole fixed file; all **absent**:
- Any total book count — the "How many books?" page (from line 1637) still prints "no reliable total exists" and shows no number.
- Any archetype/type percentage — only the broken "XX%" placeholders (lines 1364, 1679), each inside an UNVERIFIED card stating no figure exists.
- Any women-specific global attachment percentage — expressly denied (line 930: "No women-specific, worldwide attachment percentage exists"; also lines 1836, 2092).
- Gottman "94%" — absent.
- Feingold tender-mindedness d — "Feingold" and "tender" do not occur.
- Carothers & Reis — do not occur.
- Dossier §9 app claims — Woebot / Youper / Wysa / Soula all absent.
- Corrected-away error values — PMDD "1.3%" absent; mental rotation "0.66" absent (0.56 used, A10); WEIRD "~70%" absent (68% used, A16); overlap "~90%" / "90%" absent (86% used for d=0.35); Hazan & Shaver "~60/20/20" / "60% secure" absent (56/25/19 used, A5).

## Items that passed before — re-confirmed

- **A17 version stamp — PASS.** Both A17 cards (T8, line 1082/1087; Sources, line 1795/1797) print 6.9% women / 4.6% men / ~1.5× with "WHO Depressive Disorder fact sheet, 2025 version, GBD 2021 data," plus the >10% perinatal note; the T8 figcaption (line 1112) restates the same stamp. No version mixing; no GBD 2023 figures anywhere.
- **% card completeness — PASS.** All 37 `pcard` components were parsed. Every population-% card carries all 7 elements (label in full words, figure, what it measures, Studied in, Sample N — or, where the A-record has no N, an explicit statement of that fact rather than an invented N: A16 audit, A17 modelled estimates, A20 attributed WHO statement, A23 modelled estimates), primary source, and Limit line; every figure matches its A-record. Note, for the record: four cards are effect-size (d) cards, not population-% cards — mental rotation d=0.56 (×2), physical aggression by method, and the d=0.35 teaching example. Their only % is the derived overlap, computed by the disclosed formula; their A-records (A10, A12) carry no N and the teaching card states "No population," so they carry label + figure + measure + Studied in + source + limit, with no N element to print. This is the same state the first audit passed (P3/P4) and no N has been invented for them — correct under the content law.
- **Landmark list — PASS.** List (from line 1611) still matches the corrected table: Hyde *Half the Human Experience* first edition **1976** (7th ed. 2007); APA Handbook (Travis & White, 2017/2018) with **ISBN 9781433827921**; Bolen *Goddesses in Everywoman* (1984) labelled Jungian/clinical, "not experimental evidence"; Division 35 1973 / *Psychology of Women Quarterly* fall 1976 (A26); no book count, no Maccoby & Jacklin study count, no "1985" Hyde error.

---

## Disposition

Step 8 content audit on the fixed build: **PASS — all 5 findings fixed, quarantine clean, prior passes intact.** The build may be called done **for the Step 8 content gate, personal use only**. Nothing in this verdict lifts the high-risk flag or any public-launch gate.

*— Checky, Step 8 re-review. PASS.*
